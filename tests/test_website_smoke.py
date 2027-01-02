import pathlib
import unittest

ROOT = pathlib.Path(__file__).resolve().parents[1]

class WebsiteSmokeTests(unittest.TestCase):
    def read(self, path):
        return (ROOT / path).read_text(encoding="utf-8")

    def test_account_registration_is_explicitly_paused(self):
        page = self.read("account.html")
        self.assertIn('id="signup" type="button" disabled', page)
        self.assertIn("New registrations temporarily paused", page)
        self.assertIn("privacy and data-controller arrangements", page)

    def test_account_page_has_sign_in_and_canonical_redirect(self):
        page = self.read("account.html")
        self.assertIn("signInWithPassword", page)
        self.assertIn("https://thecommonsignal.cloud/account.html", page)
        self.assertIn("profile.html", page)
        self.assertIn("signals.html", page)

    def test_profile_requires_session_and_supports_signout(self):
        page = self.read("profile.html")
        self.assertIn("client.auth.getSession()", page)
        self.assertIn("client.auth.signOut()", page)
        self.assertIn("Discussions", page)
        self.assertIn("Signals", page)
        self.assertIn(".from('profiles')", page)

    def test_privacy_notice_discloses_current_gaps(self):
        page = self.read("privacy.html")
        self.assertIn("formal legal entity and long-term data-controller arrangements have not yet been established", page)
        self.assertIn("private privacy contact", page)
        self.assertIn("retention", page)

    def test_discussion_has_threaded_replies_and_member_controls(self):
        page = self.read("discussion.html")
        self.assertIn("parent_id:replyTo", page)
        self.assertIn("reply-comment", page)
        self.assertIn("edit-comment", page)
        self.assertIn("delete-comment", page)
        self.assertIn("toggleSave", page)
        self.assertIn('id="share"', page)
        self.assertIn("function sharePost", page)
        self.assertIn("content_reports", page)
        self.assertIn("status:remove?\"resolved\":\"reviewing\"", self.read("backend/supabase/functions/aster-moderate/index.ts"))
        self.assertIn("An appeal route is being prepared", page)
        self.assertNotIn("can be appealed", page)
        moderation = self.read("backend/supabase/migrations/0017_tighten_moderation_data_permissions.sql")
        self.assertIn("grant select, insert on table public.content_reports to authenticated", moderation.lower())
        self.assertIn("aster_one_active_case_per_content", moderation)
        self.assertIn("revoke all on table public.aster_moderation_cases", moderation.lower())
        self.assertIn("validate_common_signal_comment_parent", self.read("backend/supabase/migrations/0005_threaded_comment_integrity.sql"))

    def test_community_no_longer_uses_fictional_demo_posts(self):
        page = self.read("community.html")
        self.assertIn('id="quick-text"', page)
        self.assertIn('id="expand-composer"', page)
        self.assertIn('data-vote="1"', page)
        self.assertIn('data-vote="-1"', page)
        self.assertIn('data-share="', page)
        self.assertIn("function sharePost", page)
        self.assertIn("const own=await client.from('posts')", page)
        self.assertIn('discussion.html?id=', page)
        discussion = self.read("discussion.html")
        self.assertIn('id="reply"', discussion)
        self.assertIn("Open discussion", page)
        self.assertIn("Load older posts", page)
        self.assertIn("Search communities", page)
        self.assertIn("loadSignals", page)
        self.assertIn("Home</a>", page)
        self.assertNotIn("FICTIONAL EXAMPLES", page)
        self.assertNotIn("DEMO POST", page)
        signals = self.read("signals.html")
        self.assertIn("Search Signals", signals)
        self.assertIn("community.html?signal=", signals)
        self.assertIn("Load older posts", page)
        self.assertIn("aria-label=\"Main navigation\"", discussion)

    def test_discovery_feed_views_and_signal_following(self):
        community = self.read("community.html")
        signals = self.read("signals.html")
        migration = self.read("backend/supabase/migrations/0006_signal_follows.sql")
        workflow = self.read(".github/workflows/apply-private-supabase-migrations.yml")
        self.assertIn("Search posts and Signals", community)
        self.assertIn('data-view="latest"', community)
        self.assertIn('data-view="popular"', community)
        self.assertIn('data-view="following"', community)
        self.assertIn("signal_follows", community)
        self.assertIn("data-follow", signals)
        self.assertIn("Members follow Signals", migration)
        self.assertIn("Members unfollow Signals", migration)
        self.assertIn("0006_signal_follows.sql", workflow)
        self.assertIn("bottom:68px!important", community)

    def test_founding_signals_seed_is_idempotent_and_platform_curated(self):
        migration = self.read("backend/supabase/migrations/0007_founding_signals.sql")
        workflow = self.read(".github/workflows/apply-private-supabase-migrations.yml")
        for slug in ("general-discussion", "technology-ai", "science-discovery", "society-culture", "environment", "philosophy-ideas"):
            self.assertIn(f"('{slug}'", migration)
        self.assertIn("alter column created_by drop not null", migration)
        self.assertIn("on conflict (slug) do nothing", migration)
        self.assertIn("0007_founding_signals.sql", workflow)

    def test_stage_two_feed_discovery_and_navigation_improvements(self):
        community = self.read("community.html")
        discussion = self.read("discussion.html")
        account = self.read("account.html")
        self.assertIn("Matching Signals", community)
        self.assertIn("No discussions match", community)
        self.assertIn("loadRequest", community)
        self.assertIn("searchTimer", community)
        self.assertIn("aria-busy", community)
        self.assertIn("padding-bottom:calc(68px + 76px", community)
        self.assertIn("max-height:min(58vh,480px)", community)
        self.assertIn("signal-tag", community)
        self.assertNotIn("art()", community)
        self.assertIn("Back to '+signalName", discussion)
        self.assertIn("encodeURIComponent('discussion.html?id='+id)", discussion)
        self.assertIn("safeDestination", account)
        self.assertIn("target.searchParams.get('id')", account)

    def test_private_messages_and_signal_shares_are_present_and_restricted(self):
        page = self.read("messages.html")
        discussion = self.read("discussion.html")
        community = self.read("community.html")
        migration = self.read("backend/supabase/migrations/0009_private_messages_and_signal_shares.sql")
        privacy = self.read("privacy.html")
        self.assertIn("Write your first message", page)
        self.assertIn("Search members…", page)
        self.assertIn("show-requests", page)
        self.assertIn("latestMessages", page)
        self.assertIn("Accept request", page)
        self.assertIn("Block member", page)
        self.assertIn("dm_messages", page)
        self.assertIn("Share to Signal", discussion)
        self.assertIn("signal_shares", discussion)
        self.assertIn("Shared to this Signal", community)
        self.assertIn("messages.html?post=", discussion)
        self.assertIn("dm_conversations", migration)
        self.assertIn("Members send accepted messages or one opening request", migration)
        self.assertIn("Members can read Signal shares", migration)
        self.assertIn("Private message contents", privacy)
        self.assertIn("0009_private_messages_and_signal_shares.sql", self.read(".github/workflows/apply-private-supabase-migrations.yml"))
        hardening = self.read("backend/supabase/migrations/0016_restrict_dm_request_updates.sql")
        self.assertIn("revoke update on table public.dm_conversations", hardening.lower())
        self.assertIn("grant update (status, updated_at)", hardening.lower())
        self.assertIn("recipient_id = auth.uid()", hardening)

    def test_posts_require_an_existing_signal_and_vote_counts_use_private_aggregate_rpc(self):
        community = self.read("community.html")
        discussion = self.read("discussion.html")
        migration = self.read("backend/supabase/migrations/0008_private_vote_summaries.sql")
        workflow = self.read(".github/workflows/apply-private-supabase-migrations.yml")
        self.assertIn('id="post-signal"', community)
        self.assertIn("Choose a Signal", community)
        self.assertIn("const signalId=$('post-signal').value", community)
        self.assertNotIn(".eq('slug','commons')", community)
        self.assertIn("get_post_vote_summaries", community)
        self.assertIn("get_post_vote_summaries", discussion)
        self.assertNotIn(".from('post_votes').select('post_id,user_id,value')", community)
        self.assertNotIn(".from('post_votes').select('user_id,value')", discussion)
        self.assertIn("Members read own votes", migration)
        self.assertIn("security definer", migration.lower())
        self.assertIn("0008_private_vote_summaries.sql", workflow)

    def test_avatar_studio_is_customizable_and_linked(self):
        page = self.read("avatar-studio.html")
        for control in ("style", "shape", "palette", "background", "eyes", "expression", "accessory", "texture", "personality", "pattern"):
            self.assertIn(f'id="{control}"', page)
        self.assertIn("Surprise me", page)
        self.assertIn("Download SVG", page)
        self.assertIn("Download PNG", page)
        self.assertIn("localStorage.setItem('common-signal-avatar'", page)
        self.assertIn("Nothing is uploaded or shared", page)
        self.assertIn("avatar-studio.html", self.read("index.html"))
        self.assertIn("avatar-studio.html", self.read("profile.html"))

    def test_member_profile_is_a_decoratable_home(self):
        page = self.read("profile.html")
        for control in ("wall-colour", "floor-colour", "sofa-colour", "rug-colour", "cushion-colour", "room-name", "room-message"):
            self.assertIn(f'id="{control}"', page)
        self.assertIn("common-signal-room", page)
        self.assertIn("common-signal-avatar-svg", page)
        self.assertIn("@'+username", page)
        self.assertNotIn('id="character-name"', page)
        self.assertIn("Decorate your space", page)
        self.assertIn("Your discussions", page)
        self.assertIn("Saved discussions", page)
        self.assertIn("Signals you follow", page)

    def test_aster_ai_reply_is_server_side_and_monthly_capped(self):
        page = self.read("messages.html")
        function = self.read("backend/supabase/functions/aster-reply/index.ts")
        budget = self.read("backend/supabase/migrations/0010_aster_monthly_usage_cap.sql")
        guard = self.read("backend/supabase/migrations/0011_aster_message_processing_guard.sql")
        self.assertIn("db.functions.invoke('aster-reply'", page)
        self.assertIn('Deno.env.get("openai_aster")', function)
        self.assertIn('model: MODEL', function)
        self.assertIn('"gpt-6-luna"', function)
        self.assertIn("reserve_aster_budget", function)
        self.assertIn("settle_aster_budget", function)
        self.assertIn("<= 3.00", budget)
        self.assertIn("aster_processed_messages", function)
        self.assertNotIn("openai_aster", page)

    def test_search_uses_individual_field_queries(self):
        page = self.read("search.html")
        self.assertIn("function searchFields", page)
        self.assertIn(".ilike(field,'%'+safeTerm+'%')", page)
        self.assertIn("['title','body']", page)
        self.assertIn("['username','display_name']", page)
        self.assertNotIn(".or('title.ilike.", page)

    def test_search_runs_on_input_and_form_submit(self):
        page = self.read("search.html")
        self.assertIn("addEventListener('input'", page)
        self.assertIn("onsubmit=e=>", page)
        self.assertIn("sequence!==searchSequence", page)

    def test_search_binds_controls_before_auth_check_and_shows_errors(self):
        page = self.read("search.html")
        script = page[page.rfind("<script>"):]
        self.assertLess(script.index("bindControls();"), script.index("await sessionReady"))
        self.assertIn("Search could not start:", script)
        self.assertIn("Search failed:", script)

    def test_messages_report_loading_timeouts_and_database_errors(self):
        page = self.read("messages.html")
        self.assertIn("12000", page)
        self.assertIn("Messaging database request timed out.", page)
        self.assertIn("Could not load messages:", page)
        self.assertIn("avatar_svg,bio", page)

    def test_messages_bound_auth_startup_and_process_existing_aster_request(self):
        page = self.read("messages.html")
        self.assertIn("Sign-in check timed out.", page)
        self.assertIn("asterRequest=conversations.find", page)
        self.assertIn("Aster has processed the request.", page)
        self.assertIn("latestMessages[message.conversation_id]", page)

    def test_aster_direct_conversation_opens_without_waiting_for_chat_list(self):
        page = self.read("messages.html")
        self.assertIn("async function openAsterDirect()", page)
        self.assertIn("void openAsterDirect()", page)
        self.assertIn(".eq('requester_id',uid).eq('recipient_id',ASTER_ID)", page)

    def test_messages_have_independent_startup_watchdog_and_error_handler(self):
        page = self.read("messages.html")
        self.assertIn("window.__csMessagesStarted=false", page)
        self.assertIn("The messaging script did not start.", page)
        self.assertIn("Unexpected messaging error:", page)

    def test_messages_script_has_no_escaped_function_separators(self):
        page = self.read("messages.html")
        self.assertNotIn("}\\\\nasync function", page)
        self.assertIn("async function respond(status)", page)
        self.assertIn("async function blockPeer()", page)

    def test_aster_workshop_and_structured_proposals(self):
        page = self.read("aster-workshop.html")
        function = self.read("backend/supabase/functions/aster-reply/index.ts")
        migration = self.read("backend/supabase/migrations/0015_aster_workshop_proposals.sql")
        member = self.read("member.html")
        self.assertIn("Aster's Workshop", page)
        self.assertIn("PROPOSALS", page)
        self.assertIn("aster_proposals", page)
        self.assertIn("WORKSHOP AND PLATFORM IMPROVEMENT", function)
        self.assertIn("aster_proposals", function)
        self.assertIn("Members remain in control", page)
        self.assertIn("aster-workshop.html", member)
        self.assertIn("create table if not exists public.aster_proposals", migration)


if __name__ == "__main__":
    unittest.main()
