-- Initialiser / rattacher les deux comptes Auth existants au même cabinet.
-- Projet Supabase : rpnrbxiulhhajdhgjv2onu
-- UUID médecin : 8d6219e1-6fae-41ec-8164-58f77887fe30
-- UUID infirmière : 9892cc9c-1204-4f3a-984d-6c34187b9939
-- Exécuter après schema.sql. Les deux UUID doivent déjà exister dans Authentication > Users.
DO $$
DECLARE v_clinic uuid;
BEGIN
  SELECT clinic_id INTO v_clinic FROM public.profiles WHERE id = '8d6219e1-6fae-41ec-8164-58f77887fe30';
  IF v_clinic IS NULL THEN
    SELECT clinic_id INTO v_clinic FROM public.profiles WHERE id = '9892cc9c-1204-4f3a-984d-6c34187b9939';
  END IF;
  IF v_clinic IS NULL THEN
    INSERT INTO public.clinics(name) VALUES ('Cabinet Dr Bendriss') RETURNING id INTO v_clinic;
  END IF;
  INSERT INTO public.profiles(id, clinic_id, full_name, role, active)
  VALUES ('8d6219e1-6fae-41ec-8164-58f77887fe30', v_clinic, 'Dr Bendriss Mohammed', 'medecin', true)
  ON CONFLICT (id) DO UPDATE SET clinic_id=EXCLUDED.clinic_id, full_name=EXCLUDED.full_name, role='medecin', active=true;
  INSERT INTO public.profiles(id, clinic_id, full_name, role, active)
  VALUES ('9892cc9c-1204-4f3a-984d-6c34187b9939', v_clinic, 'Infirmière', 'infirmier', true)
  ON CONFLICT (id) DO UPDATE SET clinic_id=EXCLUDED.clinic_id, full_name=EXCLUDED.full_name, role='infirmier', active=true;
END $$;
