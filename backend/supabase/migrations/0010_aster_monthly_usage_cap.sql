create table if not exists public.aster_usage_monthly (
  month_start date primary key,
  spent_usd numeric(12,6) not null default 0 check (spent_usd >= 0),
  reserved_usd numeric(12,6) not null default 0 check (reserved_usd >= 0),
  updated_at timestamptz not null default now()
);
alter table public.aster_usage_monthly enable row level security;
revoke all on public.aster_usage_monthly from anon, authenticated;
grant select, insert, update on public.aster_usage_monthly to service_role;

create or replace function public.reserve_aster_budget(p_month_start date, p_reserve_usd numeric)
returns boolean language plpgsql security definer set search_path = ''
as $$
declare allowed boolean := false;
begin
  if p_reserve_usd <= 0 or p_reserve_usd > 0.02 then raise exception 'Invalid Aster budget reservation'; end if;
  insert into public.aster_usage_monthly(month_start, spent_usd, reserved_usd)
  values (p_month_start, 0, p_reserve_usd)
  on conflict (month_start) do update
    set reserved_usd = public.aster_usage_monthly.reserved_usd + excluded.reserved_usd, updated_at = now()
    where public.aster_usage_monthly.spent_usd + public.aster_usage_monthly.reserved_usd + excluded.reserved_usd <= 3.00
  returning true into allowed;
  return coalesce(allowed, false);
end;
$$;

create or replace function public.settle_aster_budget(p_month_start date, p_reserved_usd numeric, p_actual_usd numeric)
returns void language plpgsql security definer set search_path = ''
as $$
begin
  if p_reserved_usd < 0 or p_actual_usd < 0 or p_actual_usd > 0.02 then raise exception 'Invalid Aster budget settlement'; end if;
  update public.aster_usage_monthly
  set reserved_usd = greatest(0, reserved_usd - p_reserved_usd), spent_usd = spent_usd + p_actual_usd, updated_at = now()
  where month_start = p_month_start;
end;
$$;

revoke all on function public.reserve_aster_budget(date, numeric) from public, anon, authenticated;
revoke all on function public.settle_aster_budget(date, numeric, numeric) from public, anon, authenticated;
grant execute on function public.reserve_aster_budget(date, numeric) to service_role;
grant execute on function public.settle_aster_budget(date, numeric, numeric) to service_role;