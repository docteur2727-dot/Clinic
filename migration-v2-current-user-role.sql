-- Migration v2 : renomme la fonction current_role() (mot réservé PostgreSQL) en current_user_role().
-- À exécuter UNE FOIS dans Supabase > SQL Editor, après sauvegarde. Idempotent.
drop policy if exists medical_read_doctor on public.patient_medical;
drop policy if exists medical_insert_doctor on public.patient_medical;
drop policy if exists medical_update_doctor on public.patient_medical;

create or replace function public.current_user_role()
returns text language sql stable security definer set search_path = public
as $$ select role from public.profiles where id = auth.uid() and active = true limit 1 $$;

create policy medical_read_doctor on public.patient_medical for select to authenticated
using (clinic_id = public.current_clinic_id() and public.current_user_role() = 'medecin');
create policy medical_insert_doctor on public.patient_medical for insert to authenticated
with check (clinic_id = public.current_clinic_id() and public.current_user_role() = 'medecin');
create policy medical_update_doctor on public.patient_medical for update to authenticated
using (clinic_id = public.current_clinic_id() and public.current_user_role() = 'medecin')
with check (clinic_id = public.current_clinic_id() and public.current_user_role() = 'medecin');

drop function if exists public.current_role();
