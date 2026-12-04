-- Migration v5 : consultations et examens (dossier médical, médecin seul).
-- Les colonnes sont dans patient_medical, donc déjà protégées par la RLS "médecin uniquement".
alter table public.patient_medical add column if not exists consultations jsonb not null default '[]'::jsonb;
alter table public.patient_medical add column if not exists examens jsonb not null default '[]'::jsonb;
