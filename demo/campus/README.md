# Campus — démo d’intégration Shift180

Mini-application sociale générique pour tester le parcours d’intégration d’un service tiers :

1. le profil Campus affiche la progression Shift180 dans sa bannière ;
2. si le compte n’est pas lié, l’utilisateur saisit le code à 6 caractères généré dans **Shift180 → Paramètres → Connexions** ;
3. le backend Campus échange ce code via `POST /v1/links`, puis lit le récap avec `GET /v1/users/{externalUserId}/progress`.

La clé API `sh180_live_...` reste dans le backend local (`scripts/campus-demo-server.mjs`), jamais dans la page HTML.

## Lancer la démo

```powershell
SHIFT180_API_KEY="sh180_live_votre_cle" node scripts/campus-demo-server.mjs
```

Sous PowerShell, avec une clé déjà présente en variable d’environnement :

```powershell
$env:CAMPUS_USER_ID="campus-demo-42"
node scripts/campus-demo-server.mjs
```

Ouvrir ensuite <http://127.0.0.1:4310>.

Le client API utilisé doit avoir les scopes `progress:read` et `links:write`. L’utilisateur Shift180 doit générer un code depuis **Paramètres → Connexions**. Le serveur lit aussi `SUPABASE_URL` et `VITE_SUPABASE_ANON_KEY` depuis `.env.local` pour l’en-tête public `apikey`.

Variables facultatives : `CAMPUS_USER_ID` (`campus-demo-42` par défaut), `CAMPUS_PORT` ou `PORT` (`4310`), `SHIFT180_API_BASE`, `SUPABASE_PUBLISHABLE_KEY`.
