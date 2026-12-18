# API Shift180 — parcours et progression

L’API Shift180 expose le parcours et la progression des apprenants aux services externes autorisés : LMS, tableau de bord, outil d’automatisation. Elle est servie par l’Edge Function Supabase `api`, versionnée sous `/v1`.

## Base et authentification

- **URL de base** : `https://<project-ref>.supabase.co/functions/v1/api/v1`
- **En-têtes requis** :
  - `Authorization: Bearer sh180_live_...` : clé API du client, générée par le script d’administration et affichée une seule fois.
  - `apikey: <clé publishable Supabase>` : clé publique du projet, si la passerelle Supabase l’exige. Ce n’est pas un secret.
- Les appels sont **serveur à serveur**. Aucune origine navigateur n’est autorisée par défaut ; `API_ALLOWED_ORIGINS` peut déclarer une liste d’origines explicites.
- Les clés sont stockées **hachées** (SHA-256). Une clé révoquée ou renouvelée cesse immédiatement de fonctionner.

### Scopes

| Scope | Accès |
| --- | --- |
| `content:read` | Lecture du catalogue publié des jours et de leurs checklists. |
| `progress:read` | Lecture de la progression des utilisateurs liés au client. |
| `progress:write` | Mise à jour et retrait de progression pour les utilisateurs liés au client. |
| `links:write` | Échange d’un code de liaison et suppression d’un lien utilisateur. |

Un utilisateur n’est visible par un client API que s’il existe un lien explicite `external_user_id → user_id` dans `api_client_user_links`. Sinon l’API répond `404 not_found`.

## Endpoints

| Méthode | Chemin | Scope | Rôle |
| --- | --- | --- | --- |
| `GET` | `/v1/health` | public | Vérifier la disponibilité de l’API. |
| `GET` | `/v1/catalog/days` | `content:read` | Lister les jours publiés et leurs checklists. |
| `GET` | `/v1/users/{externalUserId}/progress` | `progress:read` | Résumé de progression d’un utilisateur lié. |
| `GET` | `/v1/users/{externalUserId}/progress/{dayNumber}` | `progress:read` | Détail d’un jour pour un utilisateur lié. |
| `PUT` | `/v1/users/{externalUserId}/progress/{dayNumber}` | `progress:write` | Mettre à jour `completed`, `completedAt` et/ou `checklistState`. |
| `DELETE` | `/v1/users/{externalUserId}/progress/{dayNumber}` | `progress:write` | Retirer la validation d’un jour. |
| `POST` | `/v1/progress/batch` | `progress:read` | Résumés de progression pour 1 à 50 utilisateurs en une requête. |
| `POST` | `/v1/links` | `links:write` | Échanger un code temporaire généré par l’utilisateur contre un lien. |
| `DELETE` | `/v1/links/{externalUserId}` | `links:write` | Supprimer le lien d’un utilisateur externe. |

### Santé

```bash
curl -s "https://<project-ref>.supabase.co/functions/v1/api/v1/health" \
  -H "apikey: <clé-publishable-supabase>"
```

```json
{ "status": "ok", "apiVersion": "v1" }
```

### Catalogue des jours

```bash
curl -s "https://<project-ref>.supabase.co/functions/v1/api/v1/catalog/days" \
  -H "apikey: <clé-publishable-supabase>" \
  -H "Authorization: Bearer sh180_live_xxxxxxxx_<secret>"
```

```json
{
  "days": [
    {
      "dayNumber": 1,
      "monthNumber": 1,
      "title": "Le web et le fonctionnement d’un site",
      "summary": "…",
      "checklist": [
        { "position": 1, "label": "…", "required": true }
      ]
    }
  ]
}
```

### Résumé de progression

`GET /v1/users/{externalUserId}/progress`

```json
{
  "externalUserId": "lms-user-42",
  "totalDays": 180,
  "completedDays": [1, 2],
  "completedCount": 2,
  "currentDay": 3,
  "calendarStreak": 2,
  "completedAtByDay": {
    "1": "2026-12-15T10:00:00.000Z",
    "2": "2026-12-16T09:00:00.000Z"
  },
  "checklistByDay": {
    "1": { "1": true, "2": true },
    "2": { "1": true }
  },
  "updatedAt": "2026-12-16T09:00:00.000Z"
}
```

Seuls les jours publiés sont comptés. `calendarStreak` suit les jours calendaires actifs dans le fuseau `Africa/Brazzaville`.

### Détail d’un jour

`GET /v1/users/{externalUserId}/progress/{dayNumber}`

```json
{
  "externalUserId": "lms-user-42",
  "day": {
    "dayNumber": 1,
    "monthNumber": 1,
    "title": "Le web et le fonctionnement d’un site",
    "summary": "…",
    "checklist": [{ "position": 1, "label": "…", "required": true }]
  },
  "progress": {
    "completed": true,
    "completedAt": "2026-12-15T10:00:00.000Z",
    "checklistState": { "1": true },
    "updatedAt": "2026-12-15T10:00:00.000Z"
  }
}
```

### Mettre à jour un jour

`PUT /v1/users/{externalUserId}/progress/{dayNumber}`

Champs acceptés, tous facultatifs mais au moins un requis :

| Champ | Type | Règle |
| --- | --- | --- |
| `completed` | booléen | `true` valide le jour, `false` retire sa validation. |
| `completedAt` | date ISO 8601 ou `null` | Date de validation ; une date future est refusée. |
| `checklistState` | objet `{ "position": booléen }` | Positions entières positives, valeurs booléennes. |

```bash
curl -s -X PUT "https://<project-ref>.supabase.co/functions/v1/api/v1/users/lms-user-42/progress/1" \
  -H "apikey: <clé-publishable-supabase>" \
  -H "Authorization: Bearer sh180_live_xxxxxxxx_<secret>" \
  -H "Content-Type: application/json" \
  -H "Idempotency-Key: lms-sync-2026-12-18-0001" \
  -d '{
    "completed": true,
    "completedAt": "2026-12-18T08:00:00.000Z",
    "checklistState": { "1": true, "2": true }
  }'
```

La réponse renvoie le détail canonique du jour (même forme que `GET .../progress/{dayNumber}`) et met à jour `user_day_progress` avec les mêmes colonnes que l’application.

**Règles appliquées :**

- le jour doit être publié et compris entre 1 et 180 ;
- pour `completed: true`, tous les points obligatoires de la checklist doivent être à `true` (sinon `422 validation_error`, détails `missingPositions`) ;
- le déblocage séquentiel de l’application s’applique : le jour précédent doit être validé et daté d’au moins un jour calendaire avant aujourd’hui à Brazzaville (sinon `409 conflict`, `day_locked`) ;
- `completedAt` est conservé s’il est fourni, sinon la date existante est gardée, sinon l’heure serveur est utilisée.

### Retirer une validation

`DELETE /v1/users/{externalUserId}/progress/{dayNumber}`

Retire la validation (`completed_at = null`) sans supprimer la checklist enregistrée. La suppression est refusée en `409 conflict` (`later_days_completed`) si un jour suivant est déjà validé.

## Lier un utilisateur par code temporaire

Le parcours recommandé pour un service tiers ne nécessite plus l’intervention d’un administrateur :

1. Dans Shift180, l’utilisateur connecté ouvre **Paramètres → Connexions** et appuie sur « Générer un code ». Un code à 6 caractères est affiché, valable 10 minutes et utilisable une seule fois.
2. L’application tierce envoie ce code à son backend, qui appelle `POST /v1/links` avec sa clé API (`links:write`).

```bash
curl -s -X POST "https://<project-ref>.supabase.co/functions/v1/api/v1/links" \
  -H "apikey: <clé-publishable-supabase>" \
  -H "Authorization: Bearer sh180_live_xxxxxxxx_<secret>" \
  -H "Content-Type: application/json" \
  -H "Idempotency-Key: campus-link-2026-0001" \
  -d '{ "externalUserId": "lms-user-42", "code": "AB2CD3" }'
```

```json
{
  "linked": true,
  "externalUserId": "lms-user-42",
  "linkedAt": "2026-12-18T10:00:00.000Z"
}
```

- Le code est normalisé (majuscules, espaces et tirets ignorés) puis consommé atomiquement.
- Un code inconnu, expiré ou déjà utilisé renvoie `400 validation_error`.
- Si `externalUserId` était déjà lié à un autre compte Shift180, le lien est remplacé par le nouveau compte (le code prouve le consentement de ce compte).
- Les écritures acceptent `Idempotency-Key` comme les autres écritures.

Pour délier un utilisateur côté service tiers :

```bash
curl -s -X DELETE "https://<project-ref>.supabase.co/functions/v1/api/v1/links/lms-user-42" \
  -H "apikey: <clé-publishable-supabase>" \
  -H "Authorization: Bearer sh180_live_xxxxxxxx_<secret>"
```

L’utilisateur garde aussi le contrôle : **Paramètres → Connexions** liste les services liés et permet de les déconnecter à tout moment (`revoke_my_api_link`).

## Résumés groupés (bannières, listes de profils)

`POST /v1/progress/batch` retourne le résumé de 1 à 50 utilisateurs en un appel. Les identifiants non liés sont retournés avec `linked: false` sans faire échouer la requête.

```bash
curl -s -X POST "https://<project-ref>.supabase.co/functions/v1/api/v1/progress/batch" \
  -H "apikey: <clé-publishable-supabase>" \
  -H "Authorization: Bearer sh180_live_xxxxxxxx_<secret>" \
  -H "Content-Type: application/json" \
  -d '{ "externalUserIds": ["lms-user-42", "lms-user-43"] }'
```

```json
{
  "users": [
    {
      "externalUserId": "lms-user-42",
      "linked": true,
      "totalDays": 180,
      "completedDays": [1, 2],
      "completedCount": 2,
      "currentDay": 3,
      "calendarStreak": 2,
      "completedAtByDay": { "1": "…", "2": "…" },
      "checklistByDay": { "1": { "1": true }, "2": { "1": true } },
      "updatedAt": "…"
    },
    { "externalUserId": "lms-user-43", "linked": false }
  ]
}
```

## Webhooks — événement `progress.completed`

Chaque client API peut enregistrer un ou plusieurs endpoints HTTPS. Lorsqu’un utilisateur lié valide un nouveau jour (depuis l’application Shift180 ou via `PUT /v1/users/.../progress/{day}`), une livraison signée est envoyée.

**Enregistrer un webhook :**

```bash
node scripts/api-client-admin.mjs webhook-add --client sh180_live_xxxxxxxx --url https://campus.example/webhooks/shift180 --events progress.completed
```

La commande affiche l’UUID du webhook et un secret `whsec_...` **une seule fois**. Conservez-le côté récepteur pour vérifier les signatures.

**Requête reçue par votre backend :**

```http
POST /webhooks/shift180
Content-Type: application/json
User-Agent: Shift180-Webhook/1
X-Shift180-Event: progress.completed
X-Shift180-Delivery: <uuid de livraison>
X-Shift180-Signature: sha256=<hmac-sha256 hexadécimal du corps brut>

{"id":"<uuid de livraison>","event":"progress.completed","createdAt":"2026-12-18T10:00:00.000Z","data":{"externalUserId":"lms-user-42","dayNumber":3,"completedAt":"2026-12-18T09:59:58.000Z"}}
```

**Vérification de la signature (Node.js) :**

```js
import { createHmac, timingSafeEqual } from 'node:crypto'

function verifyShift180Webhook(rawBody, signatureHeader, secret) {
  const expected = 'sha256=' + createHmac('sha256', secret).update(rawBody).digest('hex')
  const a = Buffer.from(expected)
  const b = Buffer.from(signatureHeader || '')
  return a.length === b.length && timingSafeEqual(a, b)
}
```

- Répondez `2xx` rapidement ; les livraisons non confirmées sont réessayées 5 fois avec un délai exponentiel (1, 2, 4, 8, 16 minutes).
- La file est traitée chaque minute par `pg_cron` via `process_webhook_deliveries()` ; le statut est consultable dans `api_webhook_deliveries` (service_role).
- Un webhook peut être supprimé avec `node scripts/api-client-admin.mjs webhook-remove --id <uuid-webhook>`.

## Idempotence

Les écritures (`PUT` et `DELETE`) acceptent l’en-tête `Idempotency-Key` (8 à 200 caractères : lettres, chiffres, `. _ : -`).

- Même clé + même requête dans les 24 heures → même réponse, avec `Idempotent-Replayed: true`.
- Même clé + corps ou chemin différent → `409 idempotency_mismatch`.
- Seules les réponses 2xx sont mémorisées.

## Limites et erreurs

- Quota horaire par client : `rate_limit_per_hour` (600/heure par défaut, configurable à la création).
- Quota horaire par IP : `API_IP_RATE_LIMIT_PER_HOUR` (1200/heure par défaut).
- Corps JSON limité à 32 Ko.
- Les réponses d’erreur ont la forme :

```json
{
  "error": {
    "code": "validation_error",
    "message": "Tous les points obligatoires de la checklist doivent être validés avant de terminer le jour.",
    "details": { "reason": "checklist_incomplete", "missingPositions": [2, 4] }
  }
}
```

| Code HTTP | `error.code` | Signification |
| --- | --- | --- |
| `400` | `validation_error` | Corps ou paramètre invalide. |
| `401` | `unauthorized` | Clé absente, invalide ou révoquée. |
| `403` | `forbidden` | Scope manquant ou origine navigateur refusée. |
| `404` | `not_found` | Route, jour ou utilisateur lié introuvable. |
| `405` | `method_not_allowed` | Méthode non supportée sur cette route. |
| `409` | `conflict` | Jour verrouillé, jours suivants validés ou conflit d’idempotence. |
| `409` | `idempotency_mismatch` | Clé d’idempotence réutilisée avec une autre requête. |
| `413` | `payload_too_large` | Corps supérieur à 32 Ko. |
| `429` | `rate_limited` | Quota client ou IP dépassé. |
| `500` | `internal_error` | Erreur interne du service. |

Chaque réponse porte `X-Request-Id`. Les requêtes sont journalisées dans `api_request_log` (méthode, chemin, statut, identifiant client, durée, hash d’IP) sans la clé API ni le corps.

## Administration des clients

Le script local [scripts/api-client-admin.mjs](../scripts/api-client-admin.mjs) utilise `SUPABASE_URL` et `SUPABASE_SERVICE_ROLE_KEY` (variables d’environnement ou `.env.local` côté serveur). Il ne doit jamais être exécuté dans le navigateur.

```bash
# Créer un client et afficher sa clé une seule fois
node scripts/api-client-admin.mjs create --label "LMS campus" --scopes content:read,progress:read,progress:write,links:write --rate-limit 600

# Lister les clients
node scripts/api-client-admin.mjs list

# Mettre à jour les scopes d'un client existant
node scripts/api-client-admin.mjs scopes --id <uuid-client> --scopes progress:read,progress:write,links:write

# Lier un utilisateur externe à un utilisateur Shift180 (secours ou import)
node scripts/api-client-admin.mjs link --client sh180_live_xxxxxxxx --external-user lms-user-42 --user-id <uuid-auth-users>

# Renouveler ou révoquer une clé
node scripts/api-client-admin.mjs rotate --id <uuid-client>
node scripts/api-client-admin.mjs revoke --id <uuid-client>

# Webhooks signés
node scripts/api-client-admin.mjs webhook-add --client sh180_live_xxxxxxxx --url https://campus.example/webhooks/shift180
node scripts/api-client-admin.mjs webhook-list --client sh180_live_xxxxxxxx
node scripts/api-client-admin.mjs webhook-remove --id <uuid-webhook>
```

## Mise en service

1. Appliquer les migrations `supabase/migrations/20261218090000_progress_api.sql` puis `supabase/migrations/20261218100000_api_links_webhooks.sql` (liaison, webhooks, `pg_net`, `pg_cron` et tâches planifiées).
2. Déployer l’Edge Function `api` (`supabase functions deploy api`) ; `verify_jwt = false` est déclaré dans `supabase/config.toml`.
3. Configurer éventuellement `API_ALLOWED_ORIGINS` et `API_IP_RATE_LIMIT_PER_HOUR` dans les secrets de la fonction.
4. Créer le client avec le script d’administration et transmettre la clé par un canal sûr. Pour le parcours de liaison autonome, inclure le scope `links:write` (ou l’ajouter avec la commande `scopes`).
5. Vérifier `GET /v1/health`, puis un appel `GET /v1/catalog/days` et un appel de progression lié.

La spécification OpenAPI est disponible dans [`docs/openapi.yaml`](openapi.yaml).
