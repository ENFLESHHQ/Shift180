<div align="center">

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="public/brand/shift180-identite/shift180-logo-horizontal-white.svg">
  <img src="public/brand/shift180-identite/shift180-logo-horizontal-dark.svg" alt="Shift180" width="280">
</picture>

**Un jour / Une leçon / Un aimant.**

Plateforme d’apprentissage fullstack en **180 jours**, construite par **Enflesh**.
Chaque journée validée fait avancer un parcours de six mois, visible dans une grille et une courbe de progression.

[Application](https://shift180.pages.dev) · [Organisation](https://github.com/ENFLESHHQ) · [Documentation](docs/README.md) · [Licence](LICENSE)

![React 19](https://img.shields.io/badge/React-19-111111?style=flat-square&labelColor=222023&logo=react&logoColor=FFFFFF)
![TypeScript 5.8](https://img.shields.io/badge/TypeScript-5.8-111111?style=flat-square&labelColor=222023&logo=typescript&logoColor=FFFFFF)
![Vite 6](https://img.shields.io/badge/Vite-6-111111?style=flat-square&labelColor=222023&logo=vite&logoColor=FFFFFF)
![Supabase 2](https://img.shields.io/badge/Supabase-2-111111?style=flat-square&labelColor=222023&logo=supabase&logoColor=FFFFFF)
![Design system ENFLESH](https://img.shields.io/badge/Design-ENFLESH-111111?style=flat-square&labelColor=222023)
![PWA hors ligne](https://img.shields.io/badge/PWA-offline--first-111111?style=flat-square&labelColor=222023)
![Cloudflare Pages](https://img.shields.io/badge/Cloudflare-Pages-111111?style=flat-square&labelColor=222023&logo=cloudflare&logoColor=FFFFFF)

</div>

<img src="docs/preview.webp" alt="Écran d’accueil de Shift180" width="100%">

<p align="center"><em>Écran d’accueil — choisir le mode hors ligne ou la synchronisation avec un compte.</em></p>

> [!IMPORTANT]
> **Licence *source-available*.** Ce dépôt n’est pas open source au sens OSI. La consultation, la copie et l’usage personnel ou pédagogique non commercial sont autorisés avec attribution à **Enflesh / Shift180**. Toute version modifiée doit être proposée via une pull request ; l’usage commercial est interdit sans autorisation écrite. Voir [`LICENSE`](LICENSE).

---

## Sommaire

- [Aperçu](#aperçu)
- [Fonctionnalités](#fonctionnalités)
- [Stack technique](#stack-technique)
- [Identité et design system](#identité-et-design-system)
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

Shift180 transforme l’apprentissage en rituel : chaque jour ouvre une leçon, une pratique et une validation. Le parcours couvre **180 jours répartis sur six mois de trente jours**.

Le catalogue, les checklists et les leçons vivent dans Supabase. L’application les met en cache pour rester utilisable hors connexion.

Deux modes, une même progression :

| Mode | Principe |
| --- | --- |
| **Hors ligne** | Aucun compte requis. Les leçons consultées et la progression sont conservées sur l’appareil. |
| **Compte** | Connexion et synchronisation de la progression avec Supabase, sur plusieurs appareils. |

Le mode hors ligne se choisit d’abord. Le passage au compte se fait ensuite, sans perdre la progression locale.

## Fonctionnalités

| Domaine | Détails |
| --- | --- |
| **Parcours** | Grille de 180 jours, six mois de 30 jours, vues semaine et mois. Le jour 1 ouvre la marche ; chaque jour suivant se débloque après la validation du précédent. |
| **Leçons** | Mode lecture ou IDE, contenu HTML enrichi, glossaire cliquable, points de validation et checklists. Les références de code et l’éditeur s’affichent en Lilex. |
| **Vidéos** | Lecteur YouTube intégré via `youtube-nocookie.com`, sélectionnées par cartes, lien « Ouvrir sur YouTube ». Catalogue local de 67 vidéos sur 54 jours, fusionné avec les ressources Supabase. |
| **Validation** | Checklist par journée, validation des points obligatoires, date enregistrée et déblocage de la suite. |
| **Progression** | Courbe d’évolution, série active, détail par mois et par jour. |
| **Comptes** | Inscription en quatre étapes, connexion e-mail / mot de passe, points d’entrée OAuth Google et GitHub (à activer dans Supabase), liaison d’un fournisseur à un compte existant. |
| **Profil** | Nom modifiable, avatar privé (JPG, PNG, WebP, 5 Mo maximum), statut de sauvegarde et déconnexion. |
| **Hors ligne** | Cache IndexedDB des leçons, file d’attente de synchronisation, téléchargement anticipé des journées, éviction LRU quand le stockage approche de sa limite. |
| **PWA** | Installation depuis les navigateurs compatibles via l’invite native, tutoriel adapté sur iOS, Safari et Firefox, service worker à mise à jour automatique. |
| **Signalements** | Formulaire interne avec capture d’écran facultative, envoyé par e-mail via une Edge Function Supabase. Aucun signalement n’est stocké. |
| **API** | API REST `/v1` pour les services externes (LMS, réseaux sociaux, tableaux de bord) : catalogue publié, progression par utilisateur lié, résumés groupés, liaison autonome par code temporaire dans **Paramètres → Connexions**, webhooks signés `progress.completed`, clés API hachées avec scopes, idempotence, quotas et journal d’audit. Voir [`docs/API.md`](docs/API.md). |

L’interface est en français. Les textes, messages d’erreur et états d’authentification sont centralisés dans [`src/App.tsx`](src/App.tsx).

## Stack technique

| Domaine | Choix |
| --- | --- |
| Interface | React 19 + TypeScript 5.8 |
| Build | Vite 6 |
| Données et authentification | Supabase (`@supabase/supabase-js`) |
| Hors ligne | `vite-plugin-pwa` / Workbox + IndexedDB |
| Design system | ENFLESH : tokens CSS, composants, 45 icônes officielles, Space Grotesk + Lilex |
| Tests | Vitest |
| Hébergement | Cloudflare Pages |
| Node | 20 ou supérieur |

## Identité et design system

L’interface applique le système de design **ENFLESH**. Monochrome, grille de 8 px, hiérarchie claire, aucune ombre ni dégradé.

- **Palette** : encre `#222023`, noir profond `#111111`, blanc `#FFFFFF`, gris de construction `#D6D6D6`, plus les neutres fonctionnels prévus par les tokens.
- **Typographie** : Space Grotesk (400, 500, 700) pour la marque et la lecture ; Lilex (400) pour le code, les données et les étiquettes techniques. Les WOFF2 sont auto-hébergées dans `public/bibliotheque/03-typographie/`.
- **Icônes** : les 45 icônes officielles de la bibliothèque ENFLESH (dont les 11 icônes d’extension `home`, `school`, `calendar`, `notes`, `bulletin`, `file`, `upload`, `print`, `lock`, `chart`, `logout`), servies par le sprite `public/bibliotheque/02-icones/interface/enflesh-icones-sprite.svg` et l’adaptateur [`src/lib/icons.ts`](src/lib/icons.ts).
- **Mouvement** : durées et courbes des tokens ENFLESH, réduction des animations respectée via `prefers-reduced-motion`.
- **Thèmes** : clair et sombre, avec des rôles de couleur vérifiés dans les deux modes.
- **Coquille** : header pleine largeur de 64 px, barre latérale à gauche sur bureau, navigation basse sur mobile. Le logo Shift180 occupe la zone de marque ; la barre latérale réduite ne garde que le monogramme.
- **Accessibilité** : cibles tactiles de 44 px minimum, focus visible de 2 px, contrastes vérifiés, libellés explicites pour les états désactivés.

### Actifs de marque

| Dossier | Contenu |
| --- | --- |
| `public/brand/shift180-identite/` | Logos officiels Shift180 copiés sans modification : logo horizontal et monogramme v3, versions dark et white. |
| `public/brand/shift180-app/` | Icônes dérivées du monogramme officiel : icône d’application, icône iOS, favicons clair et sombre. |
| `public/bibliotheque/` | Bibliothèque ENFLESH embarquée : logos, icônes, polices, tokens, composants et transitions. |
| `public/icon-192.png`, `public/icon-512.png` | Icônes PWA dérivées du monogramme Shift180. |
| `public/apple-touch-icon.png` | Icône iOS 180 px, carré blanc opaque. |
| `public/favicon-16.png`, `public/favicon-32.png` | Favicons PNG dérivés du monogramme. |
| `public/shift180-app-icon.svg` | Icône d’application vectorielle. |

Les variantes `-dark` se posent sur fond clair, les variantes `-white` sur `#111111` ou `#222023`. Le choix se fait par fichier, jamais par filtre CSS.

## Structure du projet

```text
.
├── index.html                  # entrée Vite, métadonnées PWA et capture de l’invite d’installation
├── vite.config.ts              # build, découpage des chunks et manifeste PWA
├── src/
│   ├── App.tsx                 # écrans, authentification, progression, leçons et vidéos
│   ├── main.tsx                # montage React
│   ├── styles.css              # interface ENFLESH, thèmes et responsive
│   ├── __tests__/              # tests unitaires Vitest
│   └── lib/
│       ├── supabase.ts         # clients Supabase
│       ├── lessonCache.ts      # IndexedDB, file de synchronisation et quotas
│       ├── lessonVideos.json   # catalogue local des vidéos par jour
│       ├── progressGraph.ts    # calcul des courbes et séries
│       ├── storage.ts          # stockage local et session par utilisateur
│       ├── icons.ts            # adaptateur du jeu d’icônes officiel ENFLESH
│       └── database.types.ts   # types générés depuis le schéma Supabase
├── supabase/
│   ├── migrations/             # schéma, RLS, storage, contenu et tables de l’API
│   └── functions/
│       ├── api/                # Edge Function de l’API parcours et progression
│       ├── _shared/            # helpers partagés de l’API (auth, HTTP, progression)
│       └── send-report/        # Edge Function d’envoi des signalements
├── public/
│   ├── _headers                # CSP et en-têtes de sécurité
│   ├── _tuto/                  # captures du tutoriel d’installation iOS
│   ├── bibliotheque/           # actifs officiels ENFLESH
│   ├── brand/
│   │   ├── shift180-identite/  # logos officiels Shift180
│   │   └── shift180-app/       # icônes dérivées du monogramme
│   ├── site.webmanifest        # manifeste PWA
│   ├── sw.js                   # service worker de l’application
│   └── shift180-app-icon.svg   # icône d’application vectorielle
├── docs/                       # documentation produit et technique
├── scripts/                    # import de contenu et administration des clients API
├── import-content.sql          # import des 180 journées
└── .env.example                # variables d’environnement attendues
```

## Démarrage local

Prérequis : **Node.js 20+**, npm et un projet Supabase.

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
| --- | --- |
| `npm run dev` | Serveur de développement sur le réseau local |
| `npm run build` | Vérification TypeScript puis build de production dans `dist/` |
| `npm run preview` | Prévisualisation du build |
| `npm test` | Tests unitaires Vitest |

> `.env.local` n’est jamais versionné. La clé publishable est destinée au navigateur ; ne jamais exposer une clé `service_role` côté client.

## Supabase

### Schéma et RLS

Le schéma est versionné dans `supabase/migrations/`. Toutes les tables ont la **RLS activée** :

| Table | Usage |
| --- | --- |
| `profiles` | Profil utilisateur (nom, avatar). |
| `learning_days` | Catalogue des 180 journées, contenu des leçons et ressources vidéo. |
| `learning_checklist_items` | Étapes de validation de chaque journée. |
| `user_day_progress` | Progression, checklist et dates de validation par utilisateur. |
| `learning_day_index` | Index privé utilisé pour la synchronisation. |
| `report_rate_limit` | Quota serveur des signalements (IP hachée). |
| `private_settings` | Réglages privés, lisibles uniquement avec le rôle service. |

Les profils, la progression et les avatars ne sont accessibles qu’à leur propriétaire. Le contenu publié reste lisible pour permettre le mode hors ligne : la progression est un **verrou pédagogique**, pas un paywall.

### Avatars

Le bucket privé `avatars` limite les fichiers à **5 Mo** (JPG, PNG, WebP) et impose un dossier par utilisateur. Les politiques Storage empêchent la lecture ou l’écriture dans le dossier d’un autre compte.

### Signalements

L’Edge Function `supabase/functions/send-report` envoie les signalements à la boîte Enflesh via Resend. Elle ne stocke ni le texte ni la capture d’écran. Variables à configurer dans Supabase :

- `RESEND_API_KEY` (obligatoire) ;
- `SHIFT180_REPORT_TO` ou la ligne `report_to` de `private_settings` ;
- `SHIFT180_REPORT_FROM` (facultatif).

La fonction est protégée par une liste d’origines autorisées, un honeypot, une validation stricte et un quota serveur.

### Importer le contenu

`import-content.sql` recharge le parcours complet des 180 jours. **Il supprime les lignes existantes de `learning_days`** et, par cascade, la progression associée. À réserver à une base de départ ou après sauvegarde.

## Hors ligne et PWA

- Le service worker précache l’application, les polices et les icônes.
- Les leçons consultées sont mises en cache dans IndexedDB (`shift180-offline`).
- Les validations et modifications de checklist sont mises en file d’attente puis rejouées au retour de la connexion, avec backoff exponentiel.
- Le stockage est surveillé : alerte à 80 % du quota, éviction LRU des leçons les moins récemment consultées à 90 %.
- La progression locale est isolée par utilisateur : le passage du mode hors ligne à un compte ne mélange aucune donnée.
- **Installation** : sur Chrome, Edge et Android, le bouton « Installer l’application » ouvre l’invite native du navigateur (`beforeinstallprompt` est capturé avant le chargement de l’application). Sur iOS, iPadOS, Safari macOS et Firefox, l’application ouvre un tutoriel adapté à la plateforme.
- **Catalogue vidéo** : les vidéos sont listées localement pour rester disponibles sans réseau ; leur lecture passe par `youtube-nocookie.com`.

## Déploiement

Le site est publié sur **Cloudflare Pages** : <https://shift180.pages.dev>.

| Réglage | Valeur |
| --- | --- |
| Dépôt | `ENFLESHHQ/Shift180`, branche `main` |
| Build command | `npm run build` |
| Build output directory | `dist` |
| Variables | `VITE_SUPABASE_URL`, `VITE_SUPABASE_ANON_KEY` (Production et Preview) |
| Node | 20 |

Chaque push sur `main` redéploie le site. Les pull requests obtiennent une prévisualisation. Les en-têtes de sécurité et de cache sont servis par `public/_headers`.

Après le déploiement, vérifier que les URL de redirection OAuth pointent vers le domaine final ; la procédure détaillée est dans [`docs/OAUTH-PRODUCTION.md`](docs/OAUTH-PRODUCTION.md).

## Sécurité

- Aucune clé secrète dans le client ni dans l’historique du dépôt : seule la clé publishable Supabase est exposée.
- RLS sur toutes les tables et bucket `avatars` privé, cloisonné par utilisateur.
- CSP stricte, protection anti-framing, `Referrer-Policy` et `Permissions-Policy` définies dans `public/_headers`.
- La fonction `send-report` est publique pour rester utilisable hors ligne, mais limitée par origine, honeypot, validation et quota.
- Les erreurs du fournisseur d’e-mail restent côté serveur et ne sont jamais renvoyées au navigateur.

Pour signaler une vulnérabilité, **ne pas ouvrir d’issue publique** : utiliser [GitHub Security Advisories](https://github.com/ENFLESHHQ/Shift180/security/advisories/new). Voir [`SECURITY.md`](SECURITY.md).

## Documentation

| Document | Contenu |
| --- | --- |
| [`docs/IDENTITE-VISUELLE.md`](docs/IDENTITE-VISUELLE.md) | Système ENFLESH, palette, typographies, logos et icônes de l’application. |
| [`docs/API.md`](docs/API.md) | API parcours et progression : authentification, endpoints, erreurs, idempotence et administration. |
| [`docs/openapi.yaml`](docs/openapi.yaml) | Spécification OpenAPI 3 de l’API `/v1`. |
| [`docs/LESSON-CONTENT.md`](docs/LESSON-CONTENT.md) | Format des leçons, glossaire, vidéos et validation. |
| [`docs/OAUTH-PRODUCTION.md`](docs/OAUTH-PRODUCTION.md) | Activation de Google et GitHub dans Supabase Auth. |
| [`docs/ROADMAP.md`](docs/ROADMAP.md) | Travaux restants avant la version de production. |
| [`supabase/migrations/README.md`](supabase/migrations/README.md) | Correspondance entre migrations et projet Supabase. |

## Licence

**Shift180 Source-Available License 1.0** — © 2026 Enflesh / Shift180.

- Usage personnel, éducatif ou non commercial autorisé avec attribution et conservation de la licence.
- Modification autorisée pour un usage privé, mais toute version modifiée doit être proposée via une [pull request](https://github.com/ENFLESHHQ/Shift180/pulls).
- Redistribution, déploiement public et usage commercial interdits sans autorisation écrite.
- Les noms, logos et éléments d’identité Enflesh / Shift180 ne sont pas des marques libres.

Le texte complet fait foi : [`LICENSE`](LICENSE). Pour une licence commerciale ou une question : ouvrir une [issue](https://github.com/ENFLESHHQ/Shift180/issues).

---

<p align="center"><strong>Enflesh</strong> — <em>Ideas Into Reality.</em></p>
