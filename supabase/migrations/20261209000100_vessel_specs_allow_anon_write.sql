begin;
-- Allow anon to insert/update vessel_specs (same as authenticated)
grant insert, update on public.vessel_specs to anon;
create policy vessel_specs_insert on public.vessel_specs for insert to anon, authenticated with check (true);
create policy vessel_specs_update on public.vessel_specs for update to anon, authenticated using (true) with check (true);
commit;
