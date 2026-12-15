# Shift180 — identité visuelle

## Nouvelle identité

La marque repose sur un symbole géométrique en double flèche, décliné en lockups vectoriels et en icône d’application.

1. **Logo principal** — lockup horizontal complet « SHIFT180 » avec le symbole.
2. **Logo compact** — version resserrée pour les en-têtes et les espaces contraints.
3. **Symbole seul** — utilisé quand la place est réduite (sidebar repliée).
4. **Icône d’application** — carré arrondi sombre avec le symbole vert signal.

Chaque déclinaison existe en version **dark** (pour fond clair) et **white** (pour fond sombre).

## Règles

- Space Grotesk est la typographie de l’ensemble de l’identité.
- Le pack d’icônes de l’interface est Phosphor Icons (licence MIT).
- Fond papier : `#F4F1E9` ; surfaces : `#FFFFFF` ; encre : `#171715` ; vert signal : `#C9F05A`.
- Surfaces douces avec rayons maîtrisés (14 à 28 px), bordures fines et ombres très légères.
- Le vert sert de signal (action, progression, série), jamais de fond permanent.
- Le dock mobile est une pilule flottante : entrée active étendue avec son libellé, autres entrées en icônes.
- Le logo passe automatiquement de la version dark à la version white selon le thème.

## Fichiers

Les sources vectorielles sont dans `public/brand/` :

- `shift180-logo-principal-dark.svg` / `shift180-logo-principal-white.svg`
- `shift180-logo-compact-dark.svg` / `shift180-logo-compact-white.svg`
- `shift180-symbole-dark.svg` / `shift180-symbole-white.svg`
- `shift180-icone-app-dark-green.svg`, `shift180-icone-app-dark.svg`, `shift180-icone-app-white-green.svg`, `shift180-icone-app-white.svg`

Les exports PNG de l’icône d’application sont générés depuis `shift180-icone-app-dark-green.svg` :

- `public/icon-192.png` et `public/icon-512.png`
- `public/apple-touch-icon.png`
- `public/favicon-32.png` et `public/favicon-16.png`
- `public/shift180-logo.png` (compatibilité, 512 × 512)
