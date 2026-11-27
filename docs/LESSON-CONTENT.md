# Format des leçons Shift180

Les 180 lignes de `learning_days` sont des emplacements non publiés. Ce document définit le format attendu pour le champ JSONB `lesson_content` lorsqu’un cours sera rédigé.

## Format
Le champ peut contenir un tableau de blocs ou un objet avec une propriété `blocks`.

### Paragraphe avec termes de glossaire
```json
{
  "type": "paragraph",
  "text": "Texte du cours contenant le terme à expliquer.",
  "terms": [
    { "term": "terme", "definition": "Définition courte et accessible." }
  ]
}
```

Les occurrences du terme dans le paragraphe sont soulignées et cliquables. La définition s’affiche dans une fenêtre de glossaire.

### Autres blocs pris en charge
- `{ "type": "heading", "text": "Titre de section" }`
- `{ "type": "list", "items": ["Élément 1", "Élément 2"] }`
- `{ "type": "definition", "term": "Terme", "definition": "Explication" }`

## Données associées
- `summary` : résumé introductif
- `video_url` : lien vidéo
- `code_language` : langage prévu pour l’IDE
- `starter_code` : code initial
- `expected_output` : résultat attendu (à utiliser dans un runtime adapté)
- `learning_checklist_items` : validations du cours

## Publication
Une leçon doit être marquée `published = true` uniquement après relecture du contenu, vérification des ressources et ajout des crédits/licences nécessaires. Les leçons publiées sont mises en cache dans IndexedDB pour un accès hors ligne.
