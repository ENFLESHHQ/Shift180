<div align="center">

<img src="public/shift180-logo.png" alt="Shift180" width="104">

# Shift180

**Un jour / Une leçon / Un aimant.**

Nouvelle identité visuelle 2026 : logo vectoriel Shift180, surfaces douces, accent vert signal et pack d’icônes Phosphor (MIT).

Plateforme d'apprentissage Fullstack de **180 jours**, développée par [Enflesh](https://github.com/ENFLESHHQ).
Chaque journée validée fait avancer un parcours de six mois, représenté par une grille et une courbe de progression.

[Application](https://shift180.pages.dev) · [Organisation](https://github.com/ENFLESHHQ) · [Documentation](docs/README.md) · [Licence](LICENSE)

![React](https://img.shields.io/badge/React-19-61DAFB?style=flat-square&logo=react&logoColor=black)
![TypeScript](https://img.shields.io/badge/TypeScript-5.8-3178C6?style=flat-square&logo=typescript&logoColor=white)
![Vite](https://img.shields.io/badge/Vite-6-646CFF?style=flat-square&logo=vite&logoColor=white)
![Supabase](https://img.shields.io/badge/Supabase-2-3FCF8E?style=flat-square&logo=supabase&logoColor=white)
![PWA](https://img.shields.io/badge/PWA-offline--first-5A0FC8?style=flat-square&logo=pwa&logoColor=white)
![Cloudflare Pages](https://img.shields.io/badge/Cloudflare-Pages-F38020?style=flat-square&logo=cloudflare&logoColor=white)

</div>

<img src="docs/preview.webp" alt="Écran d'accueil de Shift180" width="100%">

<p align="center"><em>Écran d'accueil — choix entre le mode hors ligne et la synchronisation avec un compte.</em></p>

> [!IMPORTANT]
> **Licence *source-available*.** Ce dépôt n'est pas open source au sens OSI. La consultation, la copie et l'usage personnel ou pédagogique non commercial sont autorisés avec attribution à **Enflesh / Shift180**. Toute version modifiée doit être proposée via une pull request ; l'usage commercial est interdit sans autorisation écrite. Voir [`LICENSE`](LICENSE).

---

## Sommaire

- [Aperçu](#aperçu)
- [Fonctionnalités](#fonctionnalités)
- [Stack technique](#stack-technique)
- [Structure du projet](#structure-du-projet)
- [Démarrage local](#démarrage-local)
- [Supabase](#supabase)
- [Hors ligne et PWA](#hors-ligne-et-pwa)
- [Déploiement](#déploiement)
- [Sécurité](#sécurité)
- [Documentation](#documentation)
- [Licence](#licence)

---

## Aperçu

Shift180 est un système d'apprentissage Fullstack construit autour d'un rituel simple : **un jour, une leçon, un aimant posé sur le tableau**. Le parcours est organisé en **180 jours et six mois de trente jours**, avec une progression visible et une validation quotidienne. Le catalogue des journées, les checklists et les leçons sont stockés dans Supabase, puis mis en cache pour le mode hors ligne.

L'application fonctionne selon deux modes :

| Mode | Principe |
|---|---|
| **Hors ligne** | Aucun compte requis. La progression et les leçons consultées sont conservées localement. |
| **Compte** | Authentification et synchronisation de la progression avec Supabase, sur plusieurs appareils. |

Le mode hors ligne peut être utilisé en premier, puis relié à un compte plus tard sans perdre la progression locale.

## Fonctionnalités

| Domaine | Détails |
|---|---|
| **Parcours** | Grille de 180 jours, six mois de 30 jours, vue semaine et vue mois. Jour 1 ouvert, progression séquentielle après validation du jour précédent. |
| **Leçons** | Mode lecture ou IDE, contenu HTML enrichi, glossaire cliquable, vidéos Grafikart et Graven intégrées via `youtube-nocookie.com`. |
| **Validation** | Checklist par journée, validation des éléments obligatoires, enregistrement de la date et déblocage de la suite. |
| **Progression** | Courbe d'évolution, série de jours consécutifs, détails par mois et par jour. |
| **Comptes** | Inscription en quatre étapes, connexion e-mail / mot de passe, points d'entrée OAuth Google et GitHub (à activer dans Supabase), liaison de fournisseur à un compte existant. |
| **Profil** | Nom modifiable, avatar privé (JPG/PNG/WebP, 5 Mo maximum), statut de sauvegarde et déconnexion. |
| **Hors ligne** | Cache IndexedDB des leçons, file d'attente de synchronisation, téléchargement anticipé des journées, éviction LRU lorsque le stockage approche de sa limite. |
| **PWA** | Installation sur mobile et bureau, service worker avec mise à jour automatique, tutoriel d'ajout à l'écran d'accueil sur iOS. |
| **Signalements** | Formulaire interne avec capture d'écran optionnelle, envoyé par e-mail via une Edge Function Supabase. Aucun signalement n'est stocké. |

L'interface est en français. Les textes, messages d'erreur et états d'authentification sont centralisés dans `src/App.tsx`.

## Stack technique

| Domaine | Choix |
|---|---|
| Interface | React 19 + TypeScript 5.8 |
| Build | Vite 6 |
| Données et authentification | Supabase (`@supabase/supabase-js`) |
| Hors ligne | `vite-plugin-pwa` / Workbox + IndexedDB |
| Icônes | Phosphor Icons (MIT) |
| Tests | Vitest |
| Hébergement | Cloudflare Pages |
| Node | 20 ou supérieur |

## Identité et assets de marque

- **Typographie** : Space Grotesk partout.
- **Icônes** : Phosphor Icons, licence MIT.
- **Palette** : encre `#171715`, papier `#F4F1E9`, surfaces blanches, vert signal `#C9F05A`.
- **Surfaces** : rayons maîtrisés (14 à 28 px), bordures fines et ombres très légères.
- **Dock mobile** : pilule flottante, entrée active étendue avec son libellé, autres entrées en icônes.
- **Logos** : `public/brand/*.svg` contient le logo principal, le logo compact, le symbole et l’icône d’application, en versions dark et white.
- **Icônes PWA** : `public/icon-192.png`, `public/icon-512.png`, `public/apple-touch-icon.png`, `public/favicon-16.png` et `public/favicon-32.png`, générées depuis `shift180-icone-app-dark-green.svg`.

## Structure du projet

```text
.
├── index.html                  # entrée Vite et métadonnées de la PWA
├── vite.config.ts              # build, découpage des chunks et configuration PWA
├── src/
│   ├── App.tsx                 # écrans, authentification, progression, leçons
│   ├── main.tsx                # montage React
│   ├── styles.css              # design system et responsive
│   ├── __tests__/              # tests unitaires Vitest
│   └── lib/
│       ├── supabase.ts         # client Supabase
│       ├── lessonCache.ts      # IndexedDB, file de sync et quotas
│       ├── progressGraph.ts    # calcul des courbes et séries
│       ├── storage.ts          # stockage local et session par utilisateur
│       ├── icons.ts            # adaptateur Phosphor Icons
│       └── database.types.ts   # types générés depuis le schéma Supabase
├── supabase/
│   ├── migrations/             # schéma, RLS, storage et contenu
│   └── functions/send-report/  # Edge Function d'envoi des signalements
├── public/
│   ├── _headers                # CSP et en-têtes de sécurité
│   ├── site.webmanifest        # manifeste PWA
│   ├── brand/                  # logos et symbole Shift180 en SVG
│   └── _tuto/                  # captures du tutoriel d'installation iOS
├── docs/                       # documentation produit et technique
├── scripts/                    # import et génération de contenu
├── import-content.sql          # import des 180 journées
└── .env.example                # variables d'environnement attendues
```

## Démarrage local

Prérequis : **Node.js 20+**, npm et un projet Supabase (le vôtre, ou les identifiants fournis par le mainteneur).

```bash
npm install
cp .env.example .env.local
npm run dev
```

Renseigner `.env.local` :

```bash
VITE_SUPABASE_URL=https://<project-ref>.supabase.co
VITE_SUPABASE_ANON_KEY=<publishable-anon-key>
```

| Commande | Rôle |
|---|---|
| `npm run dev` | Serveur de développement sur le réseau local |
| `npm run build` | Vérification TypeScript puis build de production dans `dist/` |
| `npm run preview` | Prévisualisation du build |
| `npm test` | Tests unitaires Vitest |

> `.env.local` n'est jamais versionné. La clé publishable est destinée au navigateur ; ne jamais exposer une clé `service_role` côté client.

## Supabase

### Schéma et RLS

Le schéma est versionné dans `supabase/migrations/`. Toutes les tables ont la **RLS activée** :

| Table | Usage |
|---|---|
| `profiles` | Profil utilisateur (nom, avatar). |
| `learning_days` | Catalogue des 180 journées et contenu des leçons. |
| `learning_checklist_items` | Étapes de validation de chaque journée. |
| `user_day_progress` | Progression, checklist et dates de validation par utilisateur. |
| `learning_day_index` | Index privé utilisé pour la synchronisation. |
| `report_rate_limit` | Quota serveur des signalements (IP hachée). |
| `private_settings` | Réglages privés, lisibles uniquement avec le rôle service. |

Les profils, la progression et les avatars ne sont accessibles qu'à leur propriétaire. Le contenu publié reste lisible pour permettre le mode hors ligne : la progression est un **verrou pédagogique**, pas un paywall.

### Avatars

Le bucket privé `avatars` limite les fichiers à **5 Mo** (JPG, PNG, WebP) et impose un dossier par utilisateur. Les politiques Storage empêchent la lecture ou l'écriture dans le dossier d'un autre compte.

### Signalements

L'Edge Function `supabase/functions/send-report` envoie les signalements à la boîte Enflesh via Resend. Elle ne stocke ni le texte ni la capture d'écran. Variables à configurer dans Supabase :

- `RESEND_API_KEY` (obligatoire) ;
- `SHIFT180_REPORT_TO` ou la ligne `report_to` de `private_settings` ;
- `SHIFT180_REPORT_FROM` (facultatif).

La fonction est protégée par une liste d'origines autorisées, un honeypot, une validation stricte et un quota serveur.

### Importer le contenu

`import-content.sql` recharge le parcours complet des 180 jours. **Il supprime les lignes existantes de `learning_days`** et, par cascade, la progression associée. À réserver à une base de départ ou après sauvegarde.

## Hors ligne et PWA

- Le service worker précache l'application et les polices Space Grotesk.
- Les leçons consultées sont mises en cache dans IndexedDB (`shift180-offline`).
- Les validations et modifications de checklist sont mises en file d'attente puis rejouées au retour de la connexion, avec backoff exponentiel.
- Le stockage est surveillé : alerte à 80 % du quota, éviction LRU des leçons les moins récemment consultées à 90 %.
- La progression locale est isolée par utilisateur, ce qui permet de passer du mode hors ligne à un compte sans mélange de données.

## Déploiement

Le site est publié sur **Cloudflare Pages** : <https://shift180.pages.dev>.

| Réglage | Valeur |
|---|---|
| Dépôt | `ENFLESHHQ/Shift180`, branche `main` |
| Build command | `npm run build` |
| Build output directory | `dist` |
| Variables | `VITE_SUPABASE_URL`, `VITE_SUPABASE_ANON_KEY` (Production et Preview) |
| Node | 20 |

Chaque push sur `main` redéploie le site. Les pull requests obtiennent une prévisualisation. Les en-têtes de sécurité et de cache sont servis par `public/_headers`.

Après le déploiement, vérifier que les URL de redirection OAuth pointent vers le domaine final ; la procédure détaillée est dans [`docs/OAUTH-PRODUCTION.md`](docs/OAUTH-PRODUCTION.md).

## Sécurité

- Aucune clé secrète dans le client ni dans l'historique du dépôt : seule la clé publishable Supabase est exposée.
- RLS sur toutes les tables et bucket `avatars` privé, cloisonné par utilisateur.
- CSP stricte, protection anti-framing, `Referrer-Policy` et `Permissions-Policy` définies dans `public/_headers`.
- La fonction `send-report` est publique pour rester utilisable hors ligne, mais limitée par origine, honeypot, validation et quota.
- Les erreurs du fournisseur d'e-mail restent côté serveur et ne sont jamais renvoyées au navigateur.

Pour signaler une vulnérabilité, **ne pas ouvrir d'issue publique** : utiliser [GitHub Security Advisories](https://github.com/ENFLESHHQ/Shift180/security/advisories/new). Voir [`SECURITY.md`](SECURITY.md).

## Documentation

| Document | Contenu |
|---|---|
| [`docs/IDENTITE-VISUELLE.md`](docs/IDENTITE-VISUELLE.md) | Palette, typographie et règles d'identité. |
| [`docs/LESSON-CONTENT.md`](docs/LESSON-CONTENT.md) | Format des leçons, glossaire, vidéos et validation. |
| [`docs/OAUTH-PRODUCTION.md`](docs/OAUTH-PRODUCTION.md) | Activation de Google et GitHub dans Supabase Auth. |
| [`docs/ROADMAP.md`](docs/ROADMAP.md) | Travaux restants avant la version de production. |
| [`supabase/migrations/README.md`](supabase/migrations/README.md) | Correspondance entre migrations et projet Supabase. |

## Licence

**Shift180 Source-Available License 1.0** — © 2026 Enflesh / Shift180.

- Usage personnel, éducatif ou non commercial autorisé avec attribution et conservation de la licence.
- Modification autorisée pour un usage privé, mais toute version modifiée doit être proposée via une [pull request](https://github.com/ENFLESHHQ/Shift180/pulls).
- Redistribution, déploiement public et usage commercial interdits sans autorisation écrite.
- Les noms, logos et éléments d'identité Enflesh / Shift180 ne sont pas des marques libres.

Le texte complet fait foi : [`LICENSE`](LICENSE). Pour une licence commerciale ou une question : ouvrir une [issue](https://github.com/ENFLESHHQ/Shift180/issues).
