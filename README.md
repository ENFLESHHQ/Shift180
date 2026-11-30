# Shift180 — Enflesh

**Un jour / Une leçon / Un aimant.** Shift180 est le système d’apprentissage d’Enflesh : 180 jours, 6 mois, une progression construite jour après jour.

## Identité visuelle
- Typographie : Space Grotesk partout
- Grille modulaire et géométrie à angles droits
- Noir profond `#171717`, gris minéral `#E8E8E2`
- Tracés circulaires et progression par points
- Aucun container arrondi

## Supabase
Projet `Shift180` — région `eu-west-1` — référence `yivntxzdlnsakbxwbzta`.

Les migrations sont versionnées dans `supabase/migrations/`. Le bucket privé `avatars` accepte les images JPG/PNG/WebP jusqu’à 5 Mo, dans un dossier propre à chaque utilisateur.

## Assets de marque
- `public/shift180-logo.png` : icône PNG principale (source raster à conserver, sans conversion SVG)
- `public/apple-touch-icon.png` : icône iOS 180 × 180 générée par redimensionnement PNG
- `public/shift180-app-icon.svg` : conteneur de compatibilité qui affiche le PNG, sans vectoriser le dessin

## Déploiement
Production publiée via Cloudflare Pages depuis `ENFLESHHQ/Shift180`, branche `main`. Les variables publiques `VITE_SUPABASE_URL` et `VITE_SUPABASE_ANON_KEY` sont configurées dans les environnements Production et Preview. GitHub Pages n’est pas utilisé.

## État
La fondation UI, l’authentification email/mot de passe, les points d’entrée OAuth Google/GitHub et la synchronisation de progression Supabase sont intégrés. Les fournisseurs OAuth doivent être activés dans Supabase Auth et leurs URL de redirection doivent être autorisées. Le contenu réel des 180 leçons, la synchronisation offline avancée, l’IDE et les tests complets restent à implémenter.

## Application foundation
React + TypeScript + Vite + PWA. Prototype includes the public landing, Offline/account entry, email sign-in, four-step email registration, Google/GitHub OAuth entry points, profile view/edit and private avatar upload, credits, settings, course Reading/IDE switch, six-month/180-day progress grid, week/month view, graph details, local progress storage and Supabase progress sync.

### Local development
```bash
npm install
cp .env.example .env.local
npm run dev
```

The `.env.example` includes the project's Supabase URL and public publishable key. The key is intended for browser use; never add a `service_role` secret to client code. OAuth providers must be enabled and configured in Supabase Auth before their buttons can complete sign-in.

The Supabase database has a private day-index table used for syncing progress without exposing unpublished lesson content. Placeholder lesson records are unpublished until real curriculum content is added. Published lessons are fetched from Supabase and cached in IndexedDB; the renderer supports headings, paragraphs, lists and clickable glossary terms. The PWA service worker caches the application shell and Space Grotesk assets. Local progress and checklist state are stored in browser storage, with pending completion changes retried when connectivity returns.
