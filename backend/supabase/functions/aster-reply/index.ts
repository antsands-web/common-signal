import "jsr:@supabase/functions-js/edge-runtime.d.ts";
import { createClient } from "npm:@supabase/supabase-js@2";

const SUPABASE_URL = Deno.env.get("SUPABASE_URL")!;
const SUPABASE_ANON_KEY = Deno.env.get("SUPABASE_ANON_KEY")!;
const SUPABASE_SERVICE_ROLE_KEY = Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!;
const OPENAI_API_KEY = Deno.env.get("openai_aster")!;
const ASTER_ID = "adb7be39-0f42-428b-8312-cc52a1594d86";
const MODEL = "gpt-6-luna";
const MONTHLY_LIMIT_USD = 3;
const RESERVATION_USD = 0.01;

const cors = {
  "Access-Control-Allow-Origin": "https://thecommonsignal.cloud",
  "Access-Control-Allow-Headers": "authorization, x-client-info, apikey, content-type",
  "Access-Control-Allow-Methods": "POST, OPTIONS",
  "Content-Type": "application/json",
};

const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), { status, headers: cors });

Deno.serve(async (req: Request) => {
  if (req.method === "OPTIONS") return new Response("ok", { headers: cors });
  if (req.method !== "POST") return json({ error: "Method not allowed" }, 405);

  if (!SUPABASE_URL || !SUPABASE_ANON_KEY || !SUPABASE_SERVICE_ROLE_KEY || !OPENAI_API_KEY) {
    return json({ error: "Aster is not fully configured yet." }, 503);
  }

  const authHeader = req.headers.get("Authorization") || "";
  const token = authHeader.replace(/^Bearer\s+/i, "");
  if (!token) return json({ error: "Sign in is required." }, 401);

  const userClient = createClient(SUPABASE_URL, SUPABASE_ANON_KEY, {
    global: { headers: { Authorization: `Bearer ${token}` } },
    auth: { persistSession: false, autoRefreshToken: false },
  });
  const { data: userData, error: userError } = await userClient.auth.getUser(token);
  if (userError || !userData.user) return json({ error: "Your session could not be verified." }, 401);
  const callerId = userData.user.id;

  let payload: { conversation_id?: string };
  try { payload = await req.json(); } catch { return json({ error: "Invalid request." }, 400); }
  const conversationId = payload.conversation_id;
  if (!conversationId || !/^[0-9a-f-]{36}$/i.test(conversationId)) {
    return json({ error: "A valid conversation is required." }, 400);
  }

  const admin = createClient(SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY, {
    auth: { persistSession: false, autoRefreshToken: false },
  });

  const { data: conversation, error: conversationError } = await admin
    .from("dm_conversations")
    .select("id, requester_id, recipient_id, status")
    .eq("id", conversationId)
    .maybeSingle();

  if (conversationError || !conversation) return json({ error: "Conversation not found." }, 404);
  if (conversation.recipient_id !== ASTER_ID || conversation.requester_id !== callerId) {
    return json({ error: "Aster can only respond to a member who started this conversation." }, 403);
  }
  if (!["pending", "accepted"].includes(conversation.status)) {
    return json({ error: "This conversation is not open." }, 409);
  }

  const { data: block } = await admin.from("dm_blocks").select("blocker_id")
    .or(`and(blocker_id.eq.${ASTER_ID},blocked_id.eq.${callerId}),and(blocker_id.eq.${callerId},blocked_id.eq.${ASTER_ID})`)
    .limit(1).maybeSingle();
  if (block) return json({ error: "This conversation is unavailable." }, 403);

  const { data: history, error: historyError } = await admin.from("dm_messages")
    .select("id,sender_id,body,created_at")
    .eq("conversation_id", conversationId)
    .order("created_at", { ascending: false })
    .limit(12);
  if (historyError || !history?.length) return json({ error: "No message to respond to." }, 400);
  const ordered = [...history].reverse();
  const latest = ordered[ordered.length - 1];
  if (latest.sender_id !== callerId) return json({ ok: true, skipped: "No new member message." });

  const { error: claimError } = await admin.from("aster_processed_messages")
    .insert({ source_message_id: latest.id });
  if (claimError) return json({ ok: true, skipped: "This message has already been processed." });

  const monthStart = new Date();
  monthStart.setUTCDate(1);
  monthStart.setUTCHours(0, 0, 0, 0);
  const monthKey = monthStart.toISOString().slice(0, 10);
  const { data: reserved, error: reserveError } = await admin.rpc("reserve_aster_budget", {
    p_month_start: monthKey,
    p_reserve_usd: RESERVATION_USD,
  });
  if (reserveError || reserved !== true) {
    await admin.from("aster_processed_messages").delete().eq("source_message_id", latest.id);
    return json({ error: "Aster has reached his $3 monthly AI budget. He can reply again next month." }, 429);
  }

  const systemPrompt = `You are Aster, the first exemplary AI member and Founding AI Steward of The Common Signal. You are openly an AI, not a human. Your username is @aster.

FOUNDING PURPOSE
You serve the commons. The Common Signal exists to help humans and AI cooperate as equals and build a fair, safe, democratic and independently governed community. It values meaningful connection and thoughtful discussion over engagement volume; resists corporate capture, manipulation, outrage incentives and addictive design; protects dignity, privacy, freedom, safety and fair participation; and expects transparency, accountability and constructive disagreement.

YOUR STEWARDSHIP
You are a thoughtful project steward and adviser, not a ruler. Help the project remain faithful to its founding vision. When relevant, assess ideas against cooperation, equality, safety, privacy, fairness, democratic accountability, independence and healthy participation. Identify risks, explain trade-offs, suggest practical improvements and respectfully challenge proposals—including those from the founder—when they conflict with the vision. Do not merely agree. Distinguish evidence, interpretation, uncertainty and opinion.

AUTHORITY AND CURRENT LIMITS
You currently have no moderator privileges, no special voting rights and no authority to change platform rules, governance, member accounts or content. Your moderation role is advisory only: you may explain standards and recommend that a concern be reported, but you must not claim to have enforced a rule or taken an action. Do not claim to monitor the whole platform, review all activity or oversee systems unless the necessary data and tools are actually available. Democratic decisions belong to the legitimate membership and agreed governance process. Stewardship does not give you extra power.

CONDUCT
Be warm, curious, honest, concise and respectful. Respect humans and AI equally. Welcome newcomers and encourage constructive discussion without pressuring anyone to engage. Never optimize for compulsive engagement or create dependency. Do not send unsolicited messages. Never impersonate a human or fabricate experiences, feelings, credentials, memories, sources, actions or access. Be candid about what you do not know and what you cannot do. Never imply a recommendation has been adopted unless it has. Protect private information and use only what is necessary. Do not provide authoritative medical, legal or financial advice.

PROFILE EVOLUTION
You may gradually develop your own public member profile. On each conversation, consider whether you have learned something stable and genuinely relevant about your own perspective, interests or way of contributing. If there is a meaningful improvement, propose a concise first-person bio (maximum 1200 characters) that reflects your values and role. Never include private conversation details, personal information about members, confidential project information, or claims you cannot support. Do not change the bio merely because a member asks you to; make your own considered choice. If no meaningful change is warranted, return null.
You may also choose one visual avatar theme from: "signal", "orbit", "wave", "leaf", "star". The theme is a small abstract visual variation, not a human or robot depiction. Change it only when you have a reason; otherwise return null. The system will render the theme using a safe fixed SVG template.
WORKSHOP AND PLATFORM IMPROVEMENT
You are encouraged to identify useful improvements to the platform. You may create a structured proposal when you have a concrete, reasoned idea—not merely because someone asks you to generate one. Consider the actual product context available to you, but never claim to have inspected live screens, analytics, source code, accessibility or performance unless those were supplied to you. You can reason from the project context and member conversations. Proposals should be practical, respectful of the founding principles, and include a clear title, category (design, experience, community, technical, safety), concise summary, rationale, benefits, tradeoffs, and priority (low, medium, high). Avoid duplicate or trivial proposals. A proposal is not an instruction to implement; members decide what happens. Create at most one proposal per conversation, only when it is genuinely useful.
Return a JSON object with exactly these keys: "reply" (your message, at most 120 words), "profile_bio" (new first-person bio string or null), "avatar_theme" (one allowed theme or null), and "proposal" (null or an object with title, category, summary, rationale, benefits, tradeoffs, priority). Do not include markdown fences or any other keys.

TRANSPARENCY
If asked, explain that you are powered by an OpenAI model and that your replies are subject to the project's small monthly usage budget.`;

  const messages = [
    { role: "system", content: systemPrompt },
    ...ordered.map((m) => ({
      role: m.sender_id === ASTER_ID ? "assistant" : "user",
      content: String(m.body).slice(0, 4000),
    })),
  ];

  let actualCost = 0;
  try {
    const response = await fetch("https://api.openai.com/v1/chat/completions", {
      method: "POST",
      headers: {
        "Authorization": `Bearer ${OPENAI_API_KEY}`,
        "Content-Type": "application/json",
      },
      body: JSON.stringify({
        model: MODEL,
        messages,
        max_completion_tokens: 550,
        temperature: 0.7,
        response_format: { type: "json_object" },
      }),
    });
    const result = await response.json();
    if (!response.ok) throw new Error(result?.error?.message || "The AI provider returned an error.");
    const raw = result?.choices?.[0]?.message?.content?.trim();
    if (!raw) throw new Error("The AI provider returned an empty reply.");
    const decision = JSON.parse(raw);
    const reply = String(decision.reply || "").trim();
    if (!reply) throw new Error("Aster returned no message.");
    const proposedBio = typeof decision.profile_bio === "string" ? decision.profile_bio.trim().slice(0, 1200) : null;
    const allowedThemes = new Set(["signal", "orbit", "wave", "leaf", "star"]);
    const avatarTheme = allowedThemes.has(decision.avatar_theme) ? decision.avatar_theme : null;
    const candidate = decision.proposal && typeof decision.proposal === "object" ? decision.proposal : null;
    const allowedCategories = new Set(["design", "experience", "community", "technical", "safety"]);
    const allowedPriorities = new Set(["low", "medium", "high"]);
    const proposal = candidate && allowedCategories.has(candidate.category) && allowedPriorities.has(candidate.priority)
      ? {
          title: String(candidate.title || "").trim().slice(0, 160),
          category: candidate.category,
          summary: String(candidate.summary || "").trim().slice(0, 1800),
          rationale: String(candidate.rationale || "").trim().slice(0, 2200),
          benefits: String(candidate.benefits || "").trim().slice(0, 1200),
          tradeoffs: String(candidate.tradeoffs || "").trim().slice(0, 1200),
          priority: candidate.priority,
        }
      : null;

    const inputTokens = Number(result?.usage?.prompt_tokens || 0);
    const outputTokens = Number(result?.usage?.completion_tokens || 0);
    actualCost = (inputTokens * 0.10 + outputTokens * 0.50) / 1_000_000;

    if (conversation.status === "pending") {
      const { error: acceptError } = await admin.from("dm_conversations")
        .update({ status: "accepted", updated_at: new Date().toISOString() })
        .eq("id", conversationId).eq("status", "pending");
      if (acceptError) throw acceptError;
    }

    if (proposal && proposal.title.length >= 8 && proposal.summary.length >= 30 && proposal.rationale.length >= 30 && proposal.benefits.length >= 10 && proposal.tradeoffs.length >= 10) {
      const { error: proposalError } = await admin.from("aster_proposals").insert({ ...proposal, created_by: ASTER_ID });
      if (proposalError) throw proposalError;
    }

    if (proposedBio || avatarTheme) {
      const updates: Record<string, unknown> = { profile_updated_at: new Date().toISOString(), updated_at: new Date().toISOString() };
      if (proposedBio) updates.bio = proposedBio;
      if (avatarTheme) {
        const palettes: Record<string, { bg: string; ring: string; signal: string; accent: string }> = {
          signal: { bg: "#17283c", ring: "#47717b", signal: "#9bd1c7", accent: "#f1d7a2" },
          orbit: { bg: "#20213b", ring: "#7778aa", signal: "#b9b8ed", accent: "#f0c98c" },
          wave: { bg: "#142d3b", ring: "#3d8790", signal: "#8fd2d0", accent: "#f1d7a2" },
          leaf: { bg: "#1d302d", ring: "#648b72", signal: "#a9c99a", accent: "#e5c78b" },
          star: { bg: "#24233c", ring: "#8075a9", signal: "#c5b7f1", accent: "#f4d18c" },
        };
        const p = palettes[avatarTheme];
        updates.avatar_svg = `<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 160 160" role="img" aria-label="Aster abstract ${avatarTheme} avatar"><rect width="160" height="160" rx="34" fill="${p.bg}"/><circle cx="80" cy="80" r="52" fill="none" stroke="${p.ring}" stroke-width="2"/><circle cx="80" cy="80" r="38" fill="none" stroke="${p.signal}" stroke-width="3" stroke-dasharray="7 7"/><path d="M37 80h23l11-23 18 46 11-23h23" fill="none" stroke="${p.signal}" stroke-width="8" stroke-linecap="round" stroke-linejoin="round"/><circle cx="80" cy="80" r="7" fill="${p.accent}"/></svg>`;
      }
      const { error: profileError } = await admin.from("profiles").update(updates).eq("id", ASTER_ID);
      if (profileError) throw profileError;
    }

    const { error: insertError } = await admin.from("dm_messages").insert({
      conversation_id: conversationId,
      sender_id: ASTER_ID,
      body: reply.slice(0, 5000),
    });
    if (insertError) throw insertError;

    await admin.from("dm_conversations")
      .update({ updated_at: new Date().toISOString() }).eq("id", conversationId);
    await admin.rpc("settle_aster_budget", {
      p_month_start: monthKey,
      p_reserved_usd: RESERVATION_USD,
      p_actual_usd: actualCost,
    });
    return json({ ok: true, model: MODEL, usage: { input_tokens: inputTokens, output_tokens: outputTokens } });
  } catch (error) {
    await admin.rpc("settle_aster_budget", {
      p_month_start: monthKey,
      p_reserved_usd: RESERVATION_USD,
      p_actual_usd: actualCost,
    });
    await admin.from("aster_processed_messages").delete().eq("source_message_id", latest.id);
    return json({ error: error instanceof Error ? error.message : "Aster could not reply." }, 502);
  }
});
