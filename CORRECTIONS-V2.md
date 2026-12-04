# Clinic Dr Bendriss — Corrections v2 (prioritaires)

## Fichiers modifiés
- clinic-dr-bendriss-synchronise.html
- schema.sql (fonction renommée current_user_role)
- migration-v2-current-user-role.sql (nouveau : à exécuter une fois sur une base existante)

## Corrections faites
1. Conflits de synchronisation : avant d'envoyer un dossier, l'application vérifie la date sur le serveur. Si le dossier a été modifié ailleurs, il n'est pas envoyé et il est marqué en conflit. Rien n'est écrasé en silence dans les deux sens.
2. Verrouillage du PIN : la connexion en ligne et hors ligne compte désormais les erreurs de PIN (blocage progressif). Le message d'erreur est en français, sans détail technique.
3. Date du jour : calculée dans le fuseau local (et non UTC), ce qui évite les actes datés de la veille entre minuit et 1 h en Algérie.
4. Ordonnance : mise en page A4 (@page) pour l'impression.
5. Fonction SQL current_role renommée en current_user_role (mot réservé PostgreSQL).

## Non corrigé (en attente de votre accord)
- Choix de la version en cas de conflit (aujourd'hui : conservé, signalé, sans bouton de résolution).
- Rôle secrétaire (présent dans l'appli, refusé par la base).
- Création d'infirmière depuis l'appli (fonction create-nurse non branchée).
- Journal d'activité côté serveur.
- Version exacte de la bibliothèque Supabase (à figer après vérification).
- Ordonnance structurée (dosage, fréquence, durée, voie), tarifs paramétrables, tableau de bord des recettes, historiques.
- Projet Android / APK.

## Tests
NON RÉALISÉS dans cet environnement : aucun accès à Internet ni à votre Supabase, pas de compilation APK.
Vérifié seulement : la syntaxe JavaScript est correcte (node --check).

## Tests à faire par vous (sur des données fictives)
1. Exécuter migration-v2-current-user-role.sql puis vérifier qu'une infirmière ne voit pas patient_medical.
2. Sur deux appareils, modifier le même patient hors ligne, puis synchroniser : un message de conflit doit apparaître et aucune version ne doit disparaître.
3. Saisir 5 PIN faux : un blocage doit apparaître.
4. Imprimer une ordonnance : format A4.

## Mise à jour v3
- Résolution des conflits : boutons « Garder la version du serveur » et « Garder ma version » sur la fiche du dossier.
- Rôle secrétaire : ajouté à la base (migration-v3-secretaire.sql) et à la fonction create-nurse.
- Création de comptes : depuis l'écran Utilisateurs, en ligne uniquement, via la fonction serveur (remplace l'ancienne création locale).
- Projet Android : dossier android-capacitor/ (voir README-ANDROID.md). APK NON compilé ici.

## Mise à jour v4
- Ordonnance structurée : médicament (DCI + dosage), posologie, durée et voie par ligne, impression A4 en tableau. Les anciennes ordonnances en texte libre restent imprimables.
- Tarifs : écran « Tarifs » (médecin), partagés avec l'infirmière via la table tarifs (migration-v4-tarifs.sql). Modification en ligne uniquement.
- Prestations : sélection de l'acte dans la liste des tarifs, montant rempli automatiquement, saisie libre possible.
- Recettes : tableau de bord jour, mois, année, par prestation et par mois (médecin).
- Non testé dans cet environnement.

## Mise à jour v5
- Consultations (motif, observations, diagnostic, conduite) et examens (radiologie, spirométrie, bilan biologique, autre) : médecin uniquement, synchronisés avec le dossier médical (migration-v5-consultations.sql).
- Liste des utilisateurs : lue sur le serveur quand l'appareil est en ligne ; liste locale sinon.
- Non testé dans cet environnement.
