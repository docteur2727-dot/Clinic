-- Migration v3 : ajoute le rôle secrétaire. À exécuter une fois dans Supabase > SQL Editor.
alter table public.profiles drop constraint if exists profiles_role_check;
alter table public.profiles add constraint profiles_role_check check (role in ('medecin','infirmier','secretaire'));
