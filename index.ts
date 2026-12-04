// Supabase Edge Function: création d'un compte infirmier par le médecin connecté.
// Secrets requis côté Supabase : SUPABASE_URL et SUPABASE_SERVICE_ROLE_KEY.
import { createClient } from 'https://esm.sh/@supabase/supabase-js@2';

const cors = {
  'Access-Control-Allow-Origin': '*',
  'Access-Control-Allow-Headers': 'authorization, x-client-info, apikey, content-type',
  'Access-Control-Allow-Methods': 'POST, OPTIONS',
};
Deno.serve(async (req) => {
  if (req.method === 'OPTIONS') return new Response('ok', { headers: cors });
  if (req.method !== 'POST') return new Response('Method not allowed', { status: 405, headers: cors });
  try {
    const url = Deno.env.get('SUPABASE_URL')!;
    const serviceKey = Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!;
    const authHeader = req.headers.get('Authorization') || '';
    const admin = createClient(url, serviceKey);
    const token = authHeader.replace(/^Bearer\s+/i, '');
    const { data: authData, error: authError } = await admin.auth.getUser(token);
    if (authError || !authData.user) return new Response(JSON.stringify({ error: 'Session invalide' }), { status: 401, headers: { ...cors, 'Content-Type': 'application/json' } });
    const doctorId = authData.user.id;
    const { data: doctor, error: profileError } = await admin.from('profiles').select('clinic_id, role, active').eq('id', doctorId).single();
    if (profileError || doctor?.role !== 'medecin' || !doctor.active) return new Response(JSON.stringify({ error: 'Accès réservé au médecin actif' }), { status: 403, headers: { ...cors, 'Content-Type': 'application/json' } });
    const body = await req.json();
    const email = String(body.email || '').trim().toLowerCase();
    const password = String(body.password || '');
    const full_name = String(body.full_name || '').trim();
    const role = body.role === 'secretaire' ? 'secretaire' : 'infirmier';
    if (!email || !email.includes('@') || password.length < 12 || !full_name) throw new Error('Nom, email valide et mot de passe de 12 caractères minimum requis.');
    const { data: created, error: createError } = await admin.auth.admin.createUser({ email, password, email_confirm: true, user_metadata: { full_name } });
    if (createError || !created.user) throw createError || new Error('Création du compte impossible');
    const { error: insertError } = await admin.from('profiles').insert({ id: created.user.id, clinic_id: doctor.clinic_id, full_name, role, active: true });
    if (insertError) {
      await admin.auth.admin.deleteUser(created.user.id);
      throw insertError;
    }
    return new Response(JSON.stringify({ ok: true, user_id: created.user.id, email }), { headers: { ...cors, 'Content-Type': 'application/json' } });
  } catch (e) {
    return new Response(JSON.stringify({ error: e instanceof Error ? e.message : 'Erreur serveur' }), { status: 400, headers: { ...cors, 'Content-Type': 'application/json' } });
  }
});
