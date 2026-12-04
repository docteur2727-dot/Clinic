-- Migration v4 : tarifs partagés (médecin modifie, infirmière/secrétaire lisent).
-- À exécuter dans Supabase > SQL Editor APRÈS migration-v2 (fonction current_user_role).
create table if not exists public.tarifs (
  clinic_id uuid not null references public.clinics(id) on delete cascade,
  code text not null,
  label text not null,
  amount integer not null check (amount >= 0),
  updated_at timestamptz not null default now(),
  primary key (clinic_id, code)
);
alter table public.tarifs enable row level security;
drop policy if exists tarifs_read on public.tarifs;
create policy tarifs_read on public.tarifs for select to authenticated
using (clinic_id = public.current_clinic_id());
drop policy if exists tarifs_write_doctor on public.tarifs;
create policy tarifs_write_doctor on public.tarifs for all to authenticated
using (clinic_id = public.current_clinic_id() and public.current_user_role() = 'medecin')
with check (clinic_id = public.current_clinic_id() and public.current_user_role() = 'medecin');
revoke all on public.tarifs from anon;
grant select on public.tarifs to authenticated;
grant insert, update, delete on public.tarifs to authenticated;
