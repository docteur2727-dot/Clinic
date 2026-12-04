CLINIC DR BENDRISS — VERSION AVEC AUTHENTIFICATION ET SYNCHRONISATION

Projet Supabase : https://rpnrbxiulhhajdhgjv2onu.supabase.co
UUID Auth médecin : 8d6219e1-6fae-41ec-8164-58f77887fe30
UUID Auth infirmière : 9892cc9c-1204-4f3a-984d-6c34187b9939

CONTENU
- clinic-dr-bendriss-synchronise.html : application HTML raccordée à Supabase Auth et synchronisation.
- supabase-config.js : URL + clé anon publique.
- schema.sql : tables + RLS (inclut maintenant les ordonnances dans la table médicale).
- initialiser-comptes.sql : rattache les deux comptes Auth au même cabinet et fixe les rôles.
- supabase/functions/create-nurse/index.ts : fonction serveur pour créer ultérieurement un autre compte infirmier.

INSTALLATION
1. Dans le projet rpnrbxiulhhajdhgjv2onu, vérifier que les deux UUID existent dans Authentication > Users.
2. SQL Editor : exécuter schema.sql (si déjà exécuté, le complément prescriptions est à appliquer : ALTER TABLE public.patient_medical ADD COLUMN IF NOT EXISTS prescriptions jsonb NOT NULL DEFAULT '[]'::jsonb;).
3. Exécuter initialiser-comptes.sql.
4. Placer clinic-dr-bendriss-synchronise.html et supabase-config.js dans le même dossier / même paquet APK.
5. Ouvrir l'application avec une connexion Internet la première fois. Chaque utilisateur se connecte avec son email et son mot de passe Supabase, puis choisit un PIN local (6–12 chiffres).
6. Tester avec des patients fictifs sur deux appareils : création par infirmière, synchronisation, accès médecin, puis vérifier que l'infirmière ne voit pas les ordonnances ni les données médicales.

FONCTIONNEMENT
- Identité, coordonnées et prestations : médecin + infirmière.
- Antécédents, notes, traitements et ordonnances : médecin uniquement (RLS + interface).
- Données locales chiffrées dans IndexedDB avec le PIN de l'utilisateur sur chaque appareil.
- Synchronisation automatique à la connexion, après modification, au retour d'Internet et à l'ouverture de l'application.

IMPORTANT
- Les UUID ne sont pas des mots de passe. Ne partagez jamais les mots de passe.
- La clé anon est publique; les politiques RLS sont la barrière de sécurité.
- Ne jamais mettre la clé service_role dans le HTML.
- Cette version est une intégration initiale à valider. Ne pas y saisir de dossiers réels avant tests de sécurité, tests multi-appareils et sauvegarde.
- Si les anciens dossiers locaux sont importants, garder l'ancienne version et une sauvegarde .cbk avant la migration. La migration automatique du cache local doit être testée sur l'appareil qui contient les anciens dossiers.
