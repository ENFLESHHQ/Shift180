# Shift180 — Enflesh

[![Architecture diagram](https://gitdiagram.com/diagram-badge.svg)](https://gitdiagram.com/enfleshhq/shift180?utm_source=readme&utm_medium=badge)

**Un jour / Une leçon / Un aimant.** Shift180 est le système d’apprentissage d’Enflesh : 180 jours, 6 mois, une progression construite jour après jour.

> **Licence :** ce dépôt est *source-available*, pas open source au sens OSI. La copie et l’usage personnel ou pédagogique non commercial sont autorisés avec attribution à **Enflesh / Shift180**. Toute modification doit être proposée au dépôt d’origine via une pull request. Voir [`LICENSE`](LICENSE).

## Identité visuelle
- Typographie : Space Grotesk partout
- Grille modulaire et géométrie à angles droits
- Noir profond `#171717`, gris minéral `#E8E8E2`
- Tracés circulaires et progression par points
- Aucun container arrondi

## Supabase
Le schéma est versionné dans `supabase/migrations/`. Le bucket privé `avatars` accepte les images JPG/PNG/WebP jusqu’à 5 Mo, dans un dossier propre à chaque utilisateur. Toutes les tables ont la RLS activée : profils, progression et avatars ne sont lisibles que par leur propriétaire.

Pour développer en local, créez votre propre projet Supabase et renseignez `.env.local` à partir de `.env.example`. Les valeurs de production (URL du projet et clé publishable) sont configurées dans Cloudflare Pages et ne sont pas versionnées.

## Assets de marque
- `public/shift180-logo.png` : icône PNG principale (source raster à conserver, sans conversion SVG)
- `public/apple-touch-icon.png` : icône iOS 180 × 180 générée par redimensionnement PNG
- `public/shift180-app-icon.svg` : conteneur de compatibilité qui affiche le PNG, sans vectoriser le dessin

## Déploiement
Production publiée via Cloudflare Pages depuis `ENFLESHHQ/Shift180`, branche `main`. Les variables publiques `VITE_SUPABASE_URL` et `VITE_SUPABASE_ANON_KEY` sont configurées dans les environnements Production et Preview. GitHub Pages n’est pas utilisé. Les en-têtes de sécurité (CSP, anti-framing, referrer policy) sont définis dans `public/_headers`.

## État
La fondation UI, l’authentification email/mot de passe, les points d’entrée OAuth Google/GitHub et la synchronisation de progression Supabase sont intégrés. Les fournisseurs OAuth doivent être activés dans Supabase Auth et leurs URL de redirection doivent être autorisées.

## Application foundation
React + TypeScript + Vite + PWA. Prototype includes the public landing, Offline/account entry, email sign-in, four-step email registration, Google/GitHub OAuth entry points, profile view/edit and private avatar upload, credits, settings, course Reading/IDE switch, six-month/180-day progress grid, week/month view, graph details, local progress storage and Supabase progress sync.

### Local development
```bash
npm install
cp .env.example .env.local
npm run dev
```

The `.env.example` contains placeholders only. Use your own Supabase project, or ask the maintainer for development credentials. The publishable key is intended for browser use; never add a `service_role` secret to client code.

The Supabase database has a private day-index table used for syncing progress without exposing unpublished lesson content. Published lessons are fetched from Supabase and cached in IndexedDB; the renderer supports headings, paragraphs, lists and clickable glossary terms. The PWA service worker caches the application shell and Space Grotesk assets. Local progress and checklist state are stored in browser storage, with pending completion changes retried when connectivity returns.

## Sécurité
- Aucune clé secrète n’est présente dans le client ni dans l’historique du dépôt.
- La fonction `send-report` est publique (les visiteurs hors ligne doivent pouvoir signaler un problème) mais protégée par une liste d’origines, un honeypot, une validation stricte et un quota serveur.
- Les erreurs du fournisseur d’e-mail sont journalisées côté serveur et jamais renvoyées au navigateur.
- Pour signaler une vulnérabilité : voir [`SECURITY.md`](SECURITY.md) — merci de ne pas ouvrir d’issue publique.
