# Shift180 — identité visuelle

Shift180 est un produit **Enflesh**. Son interface applique le design system ENFLESH : monochrome, grille de 8 px, Space Grotesk et Lilex uniquement, composants et mouvements officiels.

## Marque

- **Logo horizontal** : `public/brand/shift180-identite/shift180-logo-horizontal-dark.svg` sur fond clair, `shift180-logo-horizontal-white.svg` sur `#111111` ou `#222023`. Fichiers officiels copiés sans modification.
- **Monogramme v3** : `public/brand/shift180-identite/shift180-symbole-v3-dark.svg` et `shift180-symbole-v3-white.svg`.
- **Coquille** : header pleine largeur de 64 px. Sur bureau, le logo Shift180 occupe la cellule de marque alignée sur la barre latérale ; la barre latérale réduite ne garde que le monogramme, à la même hauteur que le monogramme du logo déployé. Sur mobile, le logo horizontal reste dans le header.
- **Polarité** : la variante `-dark` se pose sur fond clair, la variante `-white` sur fond sombre. Le choix se fait par fichier, jamais par filtre CSS.
- **Marque mère** : Enflesh apparaît dans les crédits, la page à propos et l’endossement écrit « Shift180 par Enflesh ».

## Couleurs et typographies

| Rôle | Valeur |
| --- | --- |
| Encre | `#222023` |
| Noir profond | `#111111` |
| Blanc | `#FFFFFF` |
| Gris de construction | `#D6D6D6` |

Les neutres fonctionnels et les rôles clair/sombre sont définis dans `public/bibliotheque/06-composants/tokens.css`.

- **Space Grotesk** (400, 500, 700) : marque, titres et lecture.
- **Lilex** (400) : code, éditeur, données et étiquettes techniques.
- Les polices WOFF2 sont auto-hébergées dans `public/bibliotheque/03-typographie/woff2/`.

## Règles d’interface

- Aucun dégradé, aucune ombre, aucune lueur ; le relief vient du contraste, de la taille et de la graisse.
- Surfaces : canvas de page en `--ef-surface-raised` (clair) ou `--ef-bg` (sombre) ; en-tête, barre latérale, dock et pied en `--ef-bg-secondary` ; cartes et panneaux en `--ef-surface` ; zones en retrait en `--ef-surface-raised`.
- Boutons : bordure uniforme de 2 px, hauteurs 44/48 px, paddings horizontaux 16/24 px ; boutons principaux en pleine largeur sur mobile.
- Aucun kicker au-dessus d'un titre `h1` : le contexte se place sous le titre en texte secondaire.
- Focus visible de 2 px avec décalage de 2 px ; cibles tactiles de 44 px minimum.
- État désactivé : fond transparent, bordure pointillée, libellé et icône conservés.
- Code inline, blocs et `textarea` d’éditeur en Lilex 14 px explicite.
- La coquille `.shell` est l’unique conteneur de défilement (`overscroll-behavior: none`) ; le header reste fixe et chaque changement de page repart en haut.
- Mouvement : tokens ENFLESH (`public/bibliotheque/07-motion/enflesh-motion-transitions.css`), `prefers-reduced-motion` respecté.
- Icônes d’interface : les 45 icônes officielles de la bibliothèque ENFLESH servies par `public/bibliotheque/02-icones/interface/enflesh-icones-sprite.svg` et l’adaptateur `src/lib/icons.ts`. Aucune autre famille d’icônes.

## Icônes de l’application

Les icônes système sont dérivées du monogramme officiel Shift180 v3 :

| Fichier | Usage |
| --- | --- |
| `public/brand/shift180-app/shift180-app-icon.svg` | Icône d’application : monogramme encre sur carré blanc arrondi, environ 55 % de la hauteur. |
| `public/brand/shift180-app/shift180-app-icon-ios.svg` | Icône iOS : carré blanc opaque avec le monogramme. |
| `public/brand/shift180-app/shift180-favicon-dark.svg` | Favicon transparent encre pour thème clair. |
| `public/brand/shift180-app/shift180-favicon-white.svg` | Favicon transparent blanc pour thème sombre. |
| `public/icon-192.png`, `public/icon-512.png` | Icônes PWA générées depuis l’icône d’application. |
| `public/apple-touch-icon.png` | Icône iOS 180 px. |
| `public/favicon-16.png`, `public/favicon-32.png` | Favicons PNG générés depuis le favicon encre. |
| `public/shift180-app-icon.svg` | Copie vectorielle de l’icône d’application. |

Le manifeste PWA est défini dans `vite.config.ts` et généré dans `dist/site.webmanifest`. Le service worker et ses versions de cache sont dans `public/sw.js`.
