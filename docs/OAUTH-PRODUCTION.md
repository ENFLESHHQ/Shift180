# 🔐 Configuration OAuth Production — Shift180 / Supabase

Ce document récapitule les étapes à suivre dans le **dashboard Supabase** pour activer les providers OAuth Google et GitHub en production.

> Les valeurs réelles (référence du projet, URL, clé publishable) ne sont **pas** versionnées. Utilisez `<project-ref>` dans ce document et renseignez vos propres valeurs dans le dashboard et dans Cloudflare Pages.

## Projet Supabase
- **Référence :** `<project-ref>`
- **Région :** `eu-west-1`
- **URL :** `https://<project-ref>.supabase.co`

## Étape 1 — Activer les providers OAuth

Dans le dashboard Supabase :
1. Allez dans **Authentication > Providers**
2. Cherchez **Google** et **GitHub**
3. Pour chacun, cliquez sur le bouton bascule pour l'activer

## Étape 2 — Récupérer les identifiants (Client ID / Secret)

### Google
1. Allez dans la [Google Cloud Console](https://console.cloud.google.com/)
2. Créez ou sélectionnez un projet
3. Allez dans **APIs & Services > OAuth 2.0 Client IDs**
4. Créez un client ID de type "Application web"
5. Ajoutez comme **Authorized redirect URIs** :
   - `https://<project-ref>.supabase.co/auth/v1/callback`
6. Copiez le **Client ID** et le **Client Secret**

### GitHub
1. Allez dans [GitHub Developer Settings > OAuth Apps](https://github.com/settings/developers)
2. Cliquez sur **New OAuth App**
3. Renseignez :
   - **Application name** : Shift180
   - **Homepage URL** : `https://shift180.pages.dev`
   - **Authorization callback URL** : `https://<project-ref>.supabase.co/auth/v1/callback`
4. Copiez le **Client ID** et générez un **Client Secret**

## Étape 3 — Saisir les identifiants dans Supabase

Dans **Authentication > Providers** du dashboard Supabase :
- **Google** : collez le Client ID et le Secret
- **GitHub** : collez le Client ID et le Secret
- Enregistrez

## Étape 4 — Configurer les URLs de redirection

Dans **Authentication > URL Configuration** :

| Champ | Valeur |
|-------|--------|
| **Site URL** | `https://shift180.pages.dev` |
| **Redirect URLs** (ajouter) | `https://shift180.pages.dev` |
| **Redirect URLs** (ajouter) | `http://localhost:5173` (développement local) |

## Étape 5 — Vérifier les variables d'environnement

Dans `.env.local` (développement) et dans les variables d'environnement **Cloudflare Pages** (production) :

```
VITE_SUPABASE_URL=https://<project-ref>.supabase.co
VITE_SUPABASE_ANON_KEY=<publishable-key>
```

## Étape 6 — Tester le flux OAuth

1. Déployez sur Cloudflare Pages (branche `main`)
2. Ouvrez `https://shift180.pages.dev`
3. Cliquez sur "Se connecter avec Google" ou "Se connecter avec GitHub"
4. Vérifiez que la redirection retourne sur l'app et que le compte est lié

## Notes importantes

- Les providers OAuth doivent être activés **avant** que leurs boutons ne puissent compléter une connexion (voir `localizedAuthError` dans `src/App.tsx`)
- L'URL de redirection doit correspondre exactement entre le provider (Google/GitHub) et Supabase
- En développement local, utilisez `http://localhost:5173` comme redirect URL
- La fonction Edge `send-report` (contact) nécessite `RESEND_API_KEY`, `SHIFT180_REPORT_FROM` et `SHIFT180_REPORT_TO` configurées dans Supabase > Edge Functions
- Activez **Leaked Password Protection** dans Supabase Auth (Authentication > Policies) pour bloquer les mots de passe compromis
