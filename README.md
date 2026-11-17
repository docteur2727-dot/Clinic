# CABINET MÉDICAL PRO · Pneumologie

Première version fonctionnelle d’une application locale en français pour la gestion quotidienne d’un cabinet de pneumologie. L’interface est responsive et utilise un thème clair/sombre.

## Démarrage

Ouvrir `index.html` dans un navigateur moderne (Chrome, Edge ou Firefox). Aucune installation ni connexion Internet n’est nécessaire pour les fonctions de l’application. Une connexion peut être utilisée par le navigateur pour charger les polices facultatives ; le logiciel lui-même ne dépend pas d’un service en ligne.

Les dossiers patients, consultations et paiements sont persistés dans IndexedDB sur l’appareil et le profil de navigateur utilisés. Les données ne sont pas synchronisées entre appareils ou utilisateurs.

## Fonctionnalités présentes

- Tableau de bord : consultations et nouveaux patients du jour, recettes quotidiennes et mensuelles, activité des sept derniers jours.
- Dossiers patients : création, identifiant de dossier unique, recherche, âge calculé et vue des antécédents, traitements, consultations et paiements.
- Consultations : motif, histoire, constantes respiratoires et cardiovasculaires, diagnostic saisi par le médecin, conduite à tenir et notes.
- Caisse : tarifs proposés (1 500, 2 500 et 3 500 DA), saisie d’un paiement partiel, journal, reçu imprimable et export CSV compatible avec les tableurs.
- Mise en page adaptative, mode sombre, contrôles de saisie et messages d’erreur.

## Limites importantes avant un usage clinique

Cette version est un **prototype fonctionnel local**, et non un système de dossier médical prêt pour la production. Le stockage navigateur n’est pas chiffré par l’application, l’identité et les rôles ne sont pas authentifiés, les sauvegardes/restaurations ne sont pas implémentées et aucun accès multiutilisateur sur réseau local n’est fourni. N’y stockez pas de données de santé réelles ou identifiantes avant une revue de sécurité, une authentification/autorisation robuste, un stockage serveur chiffré et sauvegardé, une journalisation d’audit, ainsi qu’une validation des exigences légales et réglementaires applicables.

Les modules spirométrie, courbes débit-volume, suivi GINA/GOLD, imagerie, documents médicaux avancés, dépenses, exports PDF/Excel, prescriptions, rendez-vous et workflow d’annulation/audit restent à développer. Aucune interprétation ou décision médicale n’est générée automatiquement : les données cliniques sont saisies par le professionnel.

## Architecture et développement

Application web statique sans dépendances de compilation. `app.js` regroupe l’interface et la couche de persistance IndexedDB ; `styles.css` contient le thème et les règles responsive. Les stores IndexedDB versionnés sont `patients`, `consultations`, `payments` et `expenses` (le store dépenses est réservé à une évolution).

Pour évoluer vers le fonctionnement multiutilisateur sur réseau local demandé, prévoir une API et une base relationnelle serveur avec contrôle d’accès par rôle, transactions et contraintes, sauvegardes/restaurations testées, audit non destructif et tests automatisés. Valider chaque ajout avec des données fictives avant toute utilisation réelle.
