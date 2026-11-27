# Shift180 — Prochaines étapes

Ce document sépare ce qui est déjà en place du travail nécessaire avant une version de production.

## Fondation intégrée
- [x] Identité Enflesh : Space Grotesk, palette minérale, géométrie carrée, logo global + icône app
- [x] PWA / service worker et cache de l’application
- [x] Cache des fichiers de police Space Grotesk
- [x] Mode Offline / mode Compte et écran de confirmation Offline
- [x] Progression locale et grille 180 jours / 6 mois
- [x] Vue semaine et vue mois avec retour automatique après inactivité
- [x] Authentification e-mail / mot de passe et inscription en 4 étapes
- [x] Points d’entrée OAuth Google et GitHub
- [x] Profil, modification du nom, statut de sauvegarde et liaison provider
- [x] Paramètres, thème persistant, crédits et dock
- [x] Progression Supabase avec état local en attente pour synchroniser les validations et dévalidations
- [x] Chargement des leçons publiées, cache IndexedDB, blocs de contenu et glossaire cliquable
- [x] RLS, index privé des jours et types TypeScript générés
- [x] CI build + audit des dépendances de production

## Avant la bêta
1. Ajouter le vrai contenu pédagogique des 180 jours, les vidéos, checklists et définitions de vocabulaire.
2. [x] Charger les cours depuis Supabase uniquement lorsqu’ils sont publiés et les mettre en cache dans IndexedDB.
3. Implémenter le runtime IDE selon le langage de chaque leçon, avec aperçu et console réellement fonctionnels.
4. Enregistrer les dates de validation afin de calculer une série de jours calendaires fiable et les courbes historiques.
5. Tester les conflits multi-appareils et les cas de perte de réseau, puis mettre en place une file de synchronisation robuste.
6. Activer et vérifier les providers OAuth dans Supabase Auth, y compris les URLs de redirection de production.
7. [x] Ajouter le chargement/modification de photo de profil avec règles Storage privées.
8. Compléter les crédits avec les ressources pédagogiques et leurs licences.
9. Ajouter tests unitaires, tests d’accessibilité et parcours de test mobile/desktop.

## Notes
Les leçons sont actuellement des enregistrements placeholder non publiés. Aucun contenu de cours n’a été inventé. Le mode IDE affiche volontairement un message de préparation tant que le runtime et les langages du programme ne sont pas définis.
