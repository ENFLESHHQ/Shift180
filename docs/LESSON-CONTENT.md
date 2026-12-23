# Contenu des leçons Shift180

Le parcours complet des 180 jours est importé dans `public.learning_days`. Les jours 1 à 60 reprennent les cours détaillés du Shift180 personnel (HTML pédagogique, exemples, figures SVG, lexique et travaux pratiques). Les jours 61 à 180 reprennent le programme et le canevas de pratique quotidien du parcours personnel.

## Format du contenu importé

Le champ JSONB `lesson_content` contient :

- `html` : contenu pédagogique HTML. L’application le transforme en éléments React en n’autorisant qu’une liste de balises et attributs sûrs.
- `glossary` : termes du lexique utilisés dans la leçon, avec leurs définitions.
- `checklist` : étapes à cocher pour valider la journée.

Les anciens blocs structurés `blocks` restent pris en charge pour les leçons créées directement dans la nouvelle application.

## Vidéos

`video_resources` est un tableau JSON conservant la logique de `videos.js` du dépôt personnel :

```json
[
  { "channel": "g", "title": "Titre vidéo", "videoId": "youtubeId" },
  { "channel": "v", "title": "Autre vidéo", "videoId": "youtubeId" }
]
```

- `g` correspond à Grafikart.fr.
- `v` correspond à Graven — Développement.
- Plusieurs vidéos peuvent être associées à une journée. Elles sont intégrées via `youtube-nocookie.com` avec un lien pour ouvrir YouTube.

## Accès et validation du parcours

- Le jour 1 est accessible au départ.
- Le jour N+1 se débloque après validation du jour N, à partir du lendemain (date locale Africa/Brazzaville côté base).
- Les journées déjà validées restent consultables.
- Les validations demandent que tous les éléments obligatoires de la checklist soient cochés.
- La progression locale est conservée et synchronisée avec Supabase. Les dates de validation sont enregistrées pour appliquer le délai quotidien.

L’interface applique la progression séquentielle en mode hors ligne, sans compte. En mode compte, les politiques RLS de `learning_days` et `learning_checklist_items` vérifient aussi le jour précédent et sa date de validation. Le contenu publié reste lisible par la clé publique pour permettre le mode offline ; la règle de progression est donc un verrou pédagogique, pas un paywall.

## Publication

Les contenus importés sont marqués publiés pour être visibles dans l’application. La migration reproductible est `supabase/migrations/20261128104500_shift180_original_course_content.sql`. Elle conserve les contenus sources dans `content/shift180-source/` et ne modifie pas les lignes de progression des utilisateurs.

## Cours facultatifs

Les cours facultatifs sont stockés séparément du parcours de 180 jours, dans `public.optional_courses` et `public.optional_chapters`. Ils ne consomment aucune ligne de `learning_days` et ne touchent pas à `user_day_progress` : ils restent accessibles dans n’importe quel ordre et possèdent leur propre progression (`user_optional_chapter_progress`).

Chaque chapitre possède :

- `lesson_content` au même format que les leçons principales (`html`, `glossary`, `checklist`). La checklist sert de liste « À retenir », sans validation obligatoire.
- `video_resources` avec une vidéo principale :

```json
[
  { "channel": "yt", "channelLabel": "codeur-pro", "title": "Titre vidéo", "videoId": "youtubeId" }
]
```

- `chapter_number`, `slug`, `title`, `summary`, `estimated_minutes` et `published`.

Le cours « Architecture des ordinateurs » est ajouté par les migrations `20261223100000_optional_courses.sql` (schéma, RLS, index) et `20261223101000_optional_architecture_course_content.sql` (cours et 12 chapitres publiés). Les chapitres sont mis en cache dans IndexedDB sous le store `optional_chapters` après la première ouverture du cours. La progression locale est fusionnée avec `user_optional_chapter_progress` à la connexion et synchronisée par upsert.
