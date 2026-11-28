-- Repair the missing main explanation in lesson 1 and remove importer placeholder summaries.
update public.learning_days
set summary = null
where summary like 'Cours détaillé du jour %';

update public.learning_days
set lesson_content = jsonb_set(
  coalesce(lesson_content, '{}'::jsonb),
  '{html}',
  to_jsonb($lesson$<div class="keepnote">🎯 Objectif : comprendre ce qui se passe entre le moment où tu saisis une adresse web et celui où la page s’affiche.</div>
<h3>1. Le web : un système client / serveur</h3>
<p>Le <b>Web</b> est un service qui permet de consulter et d’échanger des ressources (pages, images, vidéos, fichiers) à travers Internet. Il fonctionne principalement selon un modèle <b>client / serveur</b>.</p>
<ul><li><b>Le client</b> est le logiciel qui demande une ressource. Dans la plupart des cas, c’est ton navigateur (Chrome, Firefox, Safari…).</li><li><b>Le serveur</b> est l’ordinateur ou le service qui reçoit la demande et renvoie la ressource demandée.</li></ul>
<p>Quand tu ouvres un site, ton navigateur envoie une requête au serveur. Le serveur traite cette requête puis répond. Le navigateur interprète ensuite les fichiers reçus pour afficher la page.</p>
<h3>2. Les trois couches d’un site web</h3>
<table><tr><th>Couche</th><th>Langage</th><th>Rôle</th></tr>
<tr><td><b>Structure</b></td><td>HTML</td><td>Organise les titres, textes, liens, images et sections.</td></tr>
<tr><td><b>Présentation</b></td><td>CSS</td><td>Définit les couleurs, polices, tailles et mises en page.</td></tr>
<tr><td><b>Comportement</b></td><td>JavaScript</td><td>Ajoute les interactions, calculs et réactions aux actions de l’utilisateur.</td></tr></table>
<p>Ces couches ont des rôles différents mais travaillent ensemble : HTML décrit le contenu, CSS le présente et JavaScript le rend interactif.</p>
<h3>3. Le trajet d’une requête web</h3>
<ol><li>Tu saisis une adresse (URL) dans le navigateur.</li><li>Le <b>DNS</b> traduit le nom de domaine, par exemple <code>exemple.com</code>, en adresse IP du serveur.</li><li>Le navigateur établit une connexion au serveur. Avec HTTPS, les échanges sont chiffrés grâce à TLS.</li><li>Le navigateur envoie une requête HTTP, souvent une demande <code>GET</code>.</li><li>Le serveur renvoie une réponse contenant un code de statut et, généralement, le contenu demandé.</li><li>Le navigateur lit le HTML, récupère les fichiers CSS, JavaScript et les médias nécessaires, puis construit l’affichage.</li></ol>
<h3>4. Les codes de réponse à reconnaître</h3>
<table><tr><th>Code</th><th>Signification</th></tr><tr><td><b>200</b></td><td>La demande a réussi.</td></tr><tr><td><b>301</b></td><td>La ressource a été déplacée de façon permanente.</td></tr><tr><td><b>404</b></td><td>La ressource demandée est introuvable.</td></tr><tr><td><b>500</b></td><td>Le serveur a rencontré une erreur.</td></tr></table>
<div class="keepnote">💡 À retenir : ton navigateur est un client. Il demande des ressources à des serveurs, puis transforme les fichiers reçus en page web. Le DNS aide à trouver le serveur, HTTP organise les échanges et HTTPS les chiffre.</div>
<section class="lesson-pc-only"><h3>Pratique sur ordinateur</h3><ol><li>Sur un PC, ouvre un site dans Chrome et presse <b>F12</b>. Choisis l’onglet <b>Réseau</b>, puis recharge la page.</li><li>Repère trois requêtes : note le nom du fichier et son code de statut (200, 301, 404…).</li><li>Ouvre l’onglet <b>Console</b>, tape <code>1+1</code>, puis Entrée : la console affiche le résultat du calcul.</li></ol><p class="keepnote">Ces outils de développement te permettent d’observer les échanges entre le navigateur et le serveur.</p></section>$lesson$::text),
  true
)
where day_number = 1;
