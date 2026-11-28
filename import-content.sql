-- Shift180 — Import du contenu pédagogique (180 jours)
-- Généré automatiquement depuis le dépôt personnel
-- À exécuter dans l'éditeur SQL de Supabase
-- 
-- NOTE : Ce script suppose que les tables learning_days et learning_checklist_items
-- existent avec RLS activé. L'exécution via l'éditeur SQL du dashboard Supabase
-- utilise la clé service_role qui bypass les RLS.
--
-- ⚠️  AVERTISSEMENT : ce script SUPPRIME toutes les lignes de learning_days,
-- ce qui entraîne aussi la suppression en cascade de :
--   - learning_checklist_items (items de checklist)
--   - learning_day_index (index privé des jours)
--   - user_day_progress (progression des utilisateurs : completed_at, checklist_state, etc.)
--
-- Ne l'exécutez que sur une base de départ ou après avoir exporté les progressions utilisateur.
--

-- 1. Supprimer les anciens placeholders
DELETE FROM public.learning_days;

-- 2. Insérer les 180 jours

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    1,
    1,
    '<div class="keepnote">🎯 Aujourd''hui : comprendre la machine que tu manipuleras 180 jours. Objectif ',
    'Cours détaillé du jour 1, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Aujourd''hui : comprendre la machine que tu manipuleras 180 jours. Objectif pédagogique — savoir expliquer ce qui se passe entre un clic et un affichage.</div>\\n<h3>1. Définition du web — le modèle client/serveur</h3>\\n<p><b>Définition.</b> Le web est un système d''information distribué : un ordinateur fait une <b>demande</b> (le client), un autre la <b>sert</b> (le serveur). Le dialogue qui les relie suit un protocole strict, le <b>HTTP</b>, finalisé par le W3C (World Wide Web Consortium), l''organisme qui publie les normes du web.</p>\\n<p>Une page web repose sur <b>trois couches</b>, chacune avec son langage et son rôle — c''est la séparation des préoccupations, principe fondateur de tout l''ingénierie web :</p>\\n<table><tr><th>Couche</th><th>Langage</th><th>Rôle</th><th>Nature</th></tr>\\n<tr><td><b>Structure</b></td><td>HTML</td><td>le squelette : titres, paragraphes, liens, images</td><td>langage de <b>description</b> de données</td></tr>\\n<tr><td><b>Style</b></td><td>CSS</td><td>la présentation : couleurs, tailles, positionnement</td><td>langage de <b>présentation</b></td></tr>\\n<tr><td><b>Comportement</b></td><td>JS</td><td>la logique : réactions aux événements, calculs, données</td><td>langage de <b>programmation</b></td></tr></table>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources : MDN — « Comment fonctionne le Web » · OpenClassrooms, ch. 1 · cours « Chapitre I WEB », introduction.</small></p>\\n<h3>2. Le voyage d''une requête, étape par étape</h3>\\n<p>Quand tu tapes une URL et presses Entrée, une chaîne d''événements précise se déclenche :</p>\\n<ol><li>Le navigateur interroge le <b>DNS</b> : « quelle est l''adresse IP de <code>exemple.com</code> ? » → <code>93.184.216.34</code> (le DNS est l''annuaire du web).</li>\\n<li>Il ouvre une connexion vers ce serveur (protocole <b>TCP</b>, chiffrée par <b>TLS</b> si l''URL commence par <code>https</code>).</li>\\n<li>Il envoie une <b>requête HTTP</b> signée, par ex. <code>GET /index.html HTTP/1.1</code>.</li>\\n<li>Le serveur répond : un <b>code de statut</b> + un corps de réponse (HTML, puis CSS, JS et images au fur et à mesure des découvertes du document).</li></ol>\\n<h3>3. Les codes de statut à connaître dès le premier jour</h3>\\n<table><tr><th>Code</th><th>Signification</th></tr>\\n<tr><td><b>200</b></td><td>OK — la requête a abouti</td></tr>\\n<tr><td><b>301</b></td><td>redirection permanente (l''adresse a changé)</td></tr>\\n<tr><td><b>404</b></td><td>la ressource n''existe pas (erreur client)</td></tr>\\n<tr><td><b>500</b></td><td>erreur côté serveur</td></tr></table>\\n<div class=\\"keepnote\\">💡 À retenir : le navigateur est un client qui fait confiance à ce que le serveur lui envoie. Pendant 180 jours tu apprendras à écrire <b>les deux bouts</b> de ce dialogue — et à sécuriser les deux. Dès aujourd''hui, chaque statut vu dans F12 est une donnée : lis-la comme un médecin lit une ordonnance.</div>","glossary":[],"checklist":[{"position":1,"label":"Observer les requêtes d''un vrai site avec F12 → Réseau : nommer 3 requêtes et leurs statuts","required":true},{"position":2,"label":"Expliquer client / serveur / DNS / statut HTTP avec tes mots, à voix haute","required":true},{"position":3,"label":"Modifier le starter (texte + bouton) puis Exécuter : lire la console","required":true},{"position":4,"label":"Écrire 3 exemples d''erreur : 404 (page inexistante), 500 (serveur), une faute de frappe dans l''URL","required":true},{"position":5,"label":"Sur un PC : ouvre le site <b>mdn.dev</b> dans Chrome, presse <b>F12</b> (voir la figure), ouvre l''onglet <b>Réseau</b>, recharge la page (F5).","required":true},{"position":6,"label":"Repère 3 requêtes : leur <b>nom</b> (fichier demandé) et leur <b>statut</b> (200, 301, 404…). Note-les, c''est ce que tu reporteras plus bas.","required":true},{"position":7,"label":"Ouvre l''onglet <b>Console</b> et tape <code>1+1</code> puis Entrée : la console calcule — c''est ton laboratoire JS.","required":true}]}',
    NULL,
    'html',
    '<h1>Mon premier site</h1>
<p>J''écris du HTML depuis mon éditeur intégré !</p>
<button onclick="console.log(''Clic détecté !'')">Clique-moi</button>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    2,
    1,
    '<div class="keepnote">🎯 Aujourd''hui : la grammaire du HTML — la balise, ses types, la structure min',
    'Cours détaillé du jour 2, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Aujourd''hui : la grammaire du HTML — la balise, ses types, la structure minimale obligatoire. 30 balises suffisent pour 90 % d''une page.</div>\\n<h3>1. Définition — ce que le HTML est, ce qu''il n''est pas</h3>\\n<ul><li>Le HTML (<i>HyperText Markup Language</i>) est un <b>langage de description de données</b>, et non un langage de programmation : il ne contient pas de logique d''exécution, il <b>décrit</b> la structure.</li>\\n<li>Il est <b>figé</b> : une fois le document chargé, il ne répond à aucune action de l''utilisateur sur le contenu — c''est le métier de JS (jour 23). Le HTML est un texte balisé.</li>\\n<li>Son vocabulaire : un système de <b>balisage</b> qui structure le document.</li></ul>\\n<h3>2. La balise — définition et types</h3>\\n<p><b>Définition.</b> Une balise est un élément ajouté au texte de départ pour indiquer au navigateur comment l''afficher. Elle n''est pas affichée telle quelle : elle est <b>interprétée</b>. Elle est toujours délimitée par <code>&lt;</code> et <code>&gt;</code>.</p>\\n<p><b>Définition.</b> Un <b>attribut</b> est une information complémentaire caractérisant la balise, sous la forme <code>nom=\\"valeur\\"</code> : <code>&lt;html lang=\\"fr\\"&gt;</code>. <i>Attention :</i> ne pas confondre un attribut HTML et une propriété CSS — l''un paramètre la balise, l''autre règle le rendu.</p>\\n<table><tr><th>Type</th><th>Synonyme</th><th>Exemple</th><th>Propriété</th></tr>\\n<tr><td>Balise <b>simple</b></td><td>orpheline (ou « void element »)</td><td><code>&lt;img src=\\"…\\"&gt;</code></td><td>vide, ne contient rien, jamais fermée</td></tr>\\n<tr><td>Balise <b>double</b></td><td>paire</td><td><code>&lt;p&gt;…&lt;/p&gt;</code></td><td>ouvrante + fermante avec <code>/</code></td></tr></table>\\n<h3>3. La structure minimale obligatoire</h3>\\n<pre><code>&lt;!DOCTYPE html&gt;        → déclare le HTML5\\n&lt;html lang=\\"fr\\"&gt;       → racine + langue (accessibilité)\\n  &lt;head&gt;               → invisible : charset, titre, styles\\n    &lt;meta charset=\\"UTF-8\\"&gt;\\n    &lt;title&gt;…&lt;/title&gt;\\n  &lt;/head&gt;\\n  &lt;body&gt;               → visible : tout le contenu\\n    &lt;p&gt;Salut !&lt;/p&gt;\\n  &lt;/body&gt;\\n&lt;/html&gt;</code></pre>\\n<h3>4. Le DOCTYPE : mode Standard vs mode Quirks</h3>\\n<p>Cette première déclaration sert d''une part à soumettre la page au <a href=\\"https://validator.w3.org/\\" target=\\"_blank\\" rel=\\"noopener\\">validateur du W3C</a> (vérification des erreurs de syntaxe), d''autre part à indiquer au navigateur <b>comment interpréter</b> les balises et propriétés CSS :</p>\\n<ul><li>présente → <b>mode Standard</b> (rendu conforme aux normes) ;</li>\\n<li>absente → <b>mode Quirks</b> (rendu « non conforme », héritages trompeurs).</li></ul>\\n<h3>5. Les commentaires</h3>\\n<p>Délimités par <code>&lt;!-- … --&gt;</code>, multilignes, placés n''importe où dans le document. Ils ne s''affichent pas mais <b>restent lisibles dans le code source</b> :</p>\\n<ul><li>jamais d''informations confidentielles dans un commentaire HTML ;</li>\\n<li>éviter les doubles tirets consécutifs à l''intérieur (compatibilité entre navigateurs) ;</li>\\n<li>HTML, CSS et JS ont <b>chacun leur propre</b> syntaxe de commentaires : ne pas mélanger.</li></ul>\\n<div class=\\"keepnote\\">💡 À retenir : HTML propre = HTML sans chevauchement. La règle d''imbrication est absolue : <b>la première balise ouverte est la dernière fermée</b> — le chevauchement est une grave erreur. Un HTML validé W3C à zéro erreur passe headless dans tous les navigateurs.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire de mémoire une page complète (DOCTYPE → /html), sans copier","required":true},{"position":2,"label":"Créer une erreur d''imbrication volontaire (balises croisées), observer, corriger","required":true},{"position":3,"label":"Distinguer dans ta page une balise simple et une balise double : commenter","required":true},{"position":4,"label":"Ajouter un commentaire multi-lignes « propre » (sans double tiret, sans secret)","required":true},{"position":5,"label":"Passer la page au validateur W3C : atteindre zéro erreur","required":true}]}',
    NULL,
    'html',
    '<!DOCTYPE html>
<html lang="fr">
<head>
  <meta charset="UTF-8">
  <title>Ma page</title>
</head>
<body>
  <h1>Bonjour</h1>
  <p>Mon premier document HTML complet.</p>
  <img src="" alt=""> 
</body>
</html>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    3,
    1,
    '<div class="keepnote">🎯 Aujourd''hui : la hiérarchie éditoriale — titres, paragraphes, listes, mise ',
    'Cours détaillé du jour 3, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Aujourd''hui : la hiérarchie éditoriale — titres, paragraphes, listes, mise en forme du texte. C''est 50 % de l''accessibilité.</div>\\n<h3>1. Les niveaux de titres <code>&lt;h1&gt;</code> … <code>&lt;h6&gt;</code></h3>\\n<p><b>Définition.</b> Les six niveaux de titres hiérarchisent le contenu ; le niveau le plus haut est <code>&lt;h1&gt;</code>. Trois règles héritées du cours académique :</p>\\n<ul><li>un titre <code>&lt;h2&gt;</code> ne se retrouve <b>jamais</b> au-dessus d''un <code>&lt;h1&gt;</code> dans un document : respecter la hiérarchie ;</li>\\n<li>le <code>&lt;h1&gt;</code> étant le plus important, il n''apparaît <b>qu''une seule fois</b> par page ;</li>\\n<li>ne choisir <b>jamais</b> un titre pour son rendu visuel dans le navigateur (qui varie selon les navigateurs et se règle en CSS), mais pour la <b>valeur hiérarchique</b> qu''il représente.</li></ul>\\n<h3>2. Le paragraphe <code>&lt;p&gt;</code></h3>\\n<p><b>Définition.</b> Comme dans un traitement de texte on segmente un texte en paragraphes, en HTML il faut préciser où commence et où se termine chaque paragraphe : c''est le rôle de <code>&lt;p&gt;</code>. Sa mise en forme (marges verticales entre deux <code>p</code>) est un espace par défaut, modifiable en CSS.</p>\\n<p>Saut de ligne forcé : <code>&lt;br&gt;</code> — exclusivement <b>dans</b> un paragraphe (adresse, vers d''un poème). Jamais pour « espacer » : c''est le métier de CSS.</p>\\n<h3>3. La mise en forme du texte — moderne vs historique</h3>\\n<p>Les techniques historiques existent encore, mais la bonne pratique est de s''en séparer au profit d''un langage plus puissant, le CSS — ou, quand la nuance est <b>sémantique</b>, leur balise dédiée :</p>\\n<table><tr><th>Historique</th><th>Moderne sémantique</th><th>Quand le choisir</th></tr>\\n<tr><td><code>&lt;b&gt;</code> (gras)</td><td><code>&lt;strong&gt;</code></td><td>une <b>importance réelle</b> (lecture accentuée, alerte)</td></tr>\\n<tr><td><code>&lt;i&gt;</code> (italique)</td><td><code>&lt;em&gt;</code></td><td>une <b>accentuation</b> de ton</td></tr>\\n<tr><td><code>&lt;u&gt;</code> (souligné)</td><td>CSS <code>text-decoration</code></td><td>jamais en « décoration » : réservé (liens, fautes)</td></tr>\\n<tr><td><code>&lt;s&gt;</code> (barré)</td><td><code>&lt;del&gt;</code> / <code>&lt;s&gt;</code></td><td>contenu retiré, prix barré</td></tr>\\n<tr><td><code>&lt;sup&gt;/&lt;sub&gt;</code></td><td>inchangés ✓</td><td>exposant (m²), indice (H₂O)</td></tr>\\n<tr><td><code>&lt;font&gt;</code> (couleur/taille)</td><td>CSS <code>color/font-size</code></td><td>⤵ <b>obsolète</b> — jamais en HTML ; la police se règle en CSS (jour 9)</td></tr></table>\\n<h3>4. Les 2 listes <code>ul</code> / <code>ol</code></h3>\\n<table><tr><th>Type</th><th>Balises</th><th>Usage</th></tr>\\n<tr><td>À puces</td><td><code>ul &gt; li</code></td><td>ingrédients, menus — sans ordre</td></tr>\\n<tr><td>Numérotée</td><td><code>ol &gt; li</code></td><td>étapes, classements, procédures</td></tr></table>\\n<pre><code>&lt;ul&gt;\\n  &lt;li&gt;Entrée\\n    &lt;ul&gt;&lt;li&gt;Soupe&lt;/li&gt;&lt;/ul&gt;\\n  &lt;/li&gt;\\n  &lt;li&gt;Plat&lt;/li&gt;\\n&lt;/ul&gt;</code></pre>\\n<div class=\\"keepnote\\">💡 À retenir : l''arbre de titres est la table des matières que les moteurs de recherche et lecteurs d''écran lisent. Un arbre droit = une page que tout le monde retrouve. L''<i>apparence</i> des titres ne concerne pas le HTML : elle appartient au CSS (jour 9).</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire une page de vraie recette (3 niveaux de titres, 2 listes)","required":true},{"position":2,"label":"Utiliser strong, em, s et sup/sub dans le contexte sémantique juste","required":true},{"position":3,"label":"Imbriquer une liste dans une liste (entrées/plats)","required":true},{"position":4,"label":"Un &lt;br&gt; dans un paragraphe légitime (adresse) et pas ailleurs","required":true},{"position":5,"label":"Changer visuellement un &lt;h6&gt; en « gros et rouge » en CSS, puis expliquer pourquoi c''est une mauvaise pratique","required":true}]}',
    NULL,
    'html',
    '<h1>Recette de kuaku</h1>
<h2>Ingrédients</h2>
<ul>
  <li>Manioc</li>
  <li>Arachide</li>
</ul>
<h2>Étapes</h2>
<ol>
  <li>Peler</li>
  <li>Piler</li>
  <li>Cuire</li>
</ol>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    4,
    1,
    '<div class="keepnote">🎯 Aujourd''hui : le lien hypertexte — la fonction qui a inventé le web — puis ',
    'Cours détaillé du jour 4, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Aujourd''hui : le lien hypertexte — la fonction qui a inventé le web — puis les images et leurs attributs vitaux.</div>\\n<h3>1. Définition du lien hypertexte</h3>\\n<p><b>Définition.</b> Un lien hypertexte est un élément HTML permettant d''envoyer le visiteur vers une nouvelle page. On distingue deux types : le <b>lien externe</b> (vers une page d''un autre site, ou une autre page de ton site) et le <b>lien interne</b> (vers un autre endroit de la même page).</p>\\n<p>Le tout passe par la balise <code>&lt;a&gt;</code> (ancre) : tout ce qu''elle contient devient cliquable (texte, images, autres balises « inline »). L''adresse vit dans l''attribut <code>href</code>.</p>\\n<pre><code>&lt;a href=\\"https://mdn.dev\\" target=\\"_blank\\" rel=\\"noopener\\"&gt;Lien externe&lt;/a&gt;\\n&lt;a href=\\"apropos.html\\"&gt;Page locale&lt;/a&gt;\\n&lt;a href=\\"#chapitre2\\"&gt;Ancre interne&lt;/a&gt;\\n&lt;h2 id=\\"chapitre2\\"&gt;…&lt;/h2&gt;   → cible de l''ancre</code></pre>\\n<h3>2. Ancres et navigation interne</h3>\\n<p>Le signe <code>#</code> suivi d''un mot-clé pointe vers la balise dont l''attribut <code>id</code> porte ce mot-clé — c''est le principe d''un sommaire. Vers une autre page : <code>href=\\"page.html#ancre\\"</code>.</p>\\n<h3>3. L''attribut <code>target</code> : où s''ouvre le lien</h3>\\n<table><tr><th>Valeur</th><th>Comportement</th></tr>\\n<tr><td><code>_self</code></td><td>fenêtre courante (par défaut)</td></tr>\\n<tr><td><code>_blank</code></td><td>nouvel onglet — TOUJOURS accompagné de <code>rel=\\"noopener\\"</code> (sécurité + perf)</td></tr>\\n<tr><td><code>_top</code></td><td>toute la fenêtre courante</td></tr>\\n<tr><td><code>_parent</code></td><td>cadre enveloppant (contexte d''imbrication)</td></tr></table>\\n<p>L''attribut <code>title</code> renseigne un petit descriptif de la cible : atout pour l''accessibilité et le référencement. Liens <b>relatifs</b> (dans le même site) vs <b>absolus</b> (URL complète) : un site porté d''un serveur à l''autre ne casse jamais s''il utilise des liens relatifs.</p>\\n<h3>4. Le lien e-mail</h3>\\n<pre><code>&lt;a href=\\"mailto:toi@exemple.com\\"&gt;Écris-moi&lt;/a&gt;</code></pre>\\n<h3>5. L''image &lt;img&gt; et ses attributs vitaux</h3>\\n<pre><code>&lt;img src=\\"photo.jpg\\" alt=\\"Marché de Brazzaville au matin\\" width=\\"600\\"&gt;</code></pre>\\n<ul><li><code>src</code> : chemin de l''image — <b>absolu</b> (http) ou <b>relatif</b> (fichier local) ; <code>alt</code> : texte alternatif affiché si l''image ne se charge pas — il aide les moteurs de recherche (SEO) et les lecteurs d''écran ; <b>jamais optionnel</b>.</li>\\n<li>Formats : <code>JPG</code> (photos), <code>PNG</code> (transparence, dessins), <code>GIF</code> (petites animations), <code>WebP</code>/<code>AVIF</code> (modernes, plus légers). Éviter BMP : énorme sans gain.</li>\\n<li><code>loading=\\"lazy\\"</code> : chargement hors-écran différé (performance) ; <code>width/height</code> explicites : éviter le décalage de mise en page.</li>\\n<li><i>Note historique :</i> les attributs <code>align</code> et <code>background</code> existaient pour aligner l''image ou la mettre en fond — ils sont <b>obsolètes</b> : aujourd''hui, tout ça se règle en CSS (jours 8–12).</li></ul>\\n<h3>6. Approfondissement — zones réactives &lt;map&gt; / &lt;area&gt;</h3>\\n<p>HTML peut découper une image en plusieurs zones cliquables (une « <b>carte</b>», <code>&lt;map&gt;</code>). L''image référence la carte via <code>usemap=\\"#nom\\"</code>, la carte porte un <code>name</code> identique, et chaque <code>&lt;area&gt;</code> décrit une zone :</p>\\n<pre><code>&lt;img src=\\"plan.jpg\\" alt=\\"Plan\\" usemap=\\"#carte\\"&gt;\\n&lt;map name=\\"carte\\"&gt;\\n  &lt;area shape=\\"rect\\"  coords=\\"10,50,60,60\\"   href=\\"a.html\\"&gt;\\n  &lt;area shape=\\"circle\\" coords=\\"40,40,10\\"   href=\\"b.html\\"&gt;\\n  &lt;area shape=\\"poly\\"  coords=\\"0,0,40,50,78,101\\" href=\\"c.html\\"&gt;\\n&lt;/map&gt;</code></pre>\\n<ul><li><code>rect</code> : coins haut-gauche et bas-droit (x1,y1,x2,y2) ; <code>circle</code> : centre + rayon (x,y,r) ; <code>poly</code> : liste de points (x1,y1,x2,y2…) — tout en pixels, depuis le coin haut-gauche de l''image.</li>\\n<li>Ne pas faire se chevaucher les zones : c''est la première définie qui s''affiche au-dessus.</li></ul>\\n<h3>7. La balise &lt;audio&gt;</h3>\\n<pre><code>&lt;audio src=\\"chanson.ogg\\" controls&gt;&lt;/audio&gt;</code></pre>\\n<p><code>controls</code> affiche les boutons (lecture, pause, volume) — c''est lui qui rend le lecteur visible. <code>autoplay</code> fait partir le son automatiquement, <code>loop</code> le répète (à réserver à de vrais besoins : l''autoplay non demandé agresse l''utilisateur).</p>\\n<div class=\\"keepnote\\">💡 À retenir : une adresse (href / src) est en <b>relatif</b> tant qu''elle est dans ton site, en <b>absolu</b> quand elle est ailleurs. C''est ce qui rendra tes projets portables. alt obligatoire, target=\\"_blank\\" toujours avec rel=\\"noopener\\".</div>","glossary":[],"checklist":[{"position":1,"label":"Un lien externe target=\\"_blank\\" + rel=\\"noopener\\" + attribut title","required":true},{"position":2,"label":"Un lien interne vers une ancre de la même page (id + href=\\"#…\\")","required":true},{"position":3,"label":"Un mailto: vers ton adresse réelle","required":true},{"position":4,"label":"Une image avec alt obligatoire + width/height + loading=\\"lazy\\"","required":true},{"position":5,"label":"(Avancé) une map/area rect + circle avec 2 destinations","required":true},{"position":6,"label":"Sur PC : F12 → Éléments. Repère avec l''icône de sélection (flèche) une image d''un site : lis ses attributs <b>src</b> et <b>alt</b>.","required":true},{"position":7,"label":"Colle dans ton éditeur un <code>&lt;img usemap&gt;</code> avec une <code>&lt;map&gt;</code> 2 zones (rect + circle) sur une image de ton choix, puis ouvre le fichier : passe la souris sur chaque zone.","required":true},{"position":8,"label":"Vérifie au validateur W3C que ton document reste à zéro erreur avec map/area.","required":true}]}',
    NULL,
    'html',
    '<h1>Ma page de liens et médias</h1>
<a href="https://developer.mozilla.org" target="_blank" rel="noopener" title="Documentation MDN">MDN</a>
<a href="mailto:moi@exemple.com">Écris-moi</a>
<p>
  <img src="" alt="texte alternatif" width="200" loading="lazy">
</p>
<audio src="" controls></audio>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    5,
    1,
    '<div class="keepnote">🎯 Aujourd''hui : les données structurées — tableaux et formulaires. HTML devie',
    'Cours détaillé du jour 5, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Aujourd''hui : les données structurées — tableaux et formulaires. HTML devient déjà un langage d''application.</div>\\n<h3>1. Le tableau de données &lt;table&gt;</h3>\\n<pre><code>&lt;table&gt;\\n  &lt;thead&gt;\\n    &lt;tr&gt;&lt;th&gt;Ville&lt;/th&gt;&lt;th&gt;Population&lt;/th&gt;&lt;/tr&gt;\\n  &lt;/thead&gt;\\n  &lt;tbody&gt;\\n    &lt;tr&gt;&lt;td&gt;Kinshasa&lt;/td&gt;&lt;td&gt;17 M&lt;/td&gt;&lt;/tr&gt;\\n    &lt;tr&gt;&lt;td&gt;Brazzaville&lt;/td&gt;&lt;td&gt;2,4 M&lt;/td&gt;&lt;/tr&gt;\\n  &lt;/tbody&gt;\\n&lt;/table&gt;</code></pre>\\n<ul><li><code>th</code> = cellule d''en-tête (<code>scope=\\"col\\"</code>/<code>\\"row\\"</code> pour l''accessibilité).</li>\\n<li>Un tableau sert à des <b>données</b>, jamais à faire une mise en page (c''est le métier de CSS Grid, jour 13).</li></ul>\\n<h3>2. Le formulaire &lt;form&gt; — collecter une saisie utilisateur</h3>\\n<pre><code>&lt;form&gt;\\n  &lt;label for=\\"nom\\"&gt;Nom :&nbsp;&lt;/label&gt;\\n  &lt;input id=\\"nom\\" name=\\"nom\\" required&gt;\\n\\n  &lt;select name=\\"pays\\"&gt;\\n    &lt;option value=\\"cg\\"&gt;Congo&lt;/option&gt;\\n    &lt;option value=\\"cd\\"&gt;RDC&lt;/option&gt;\\n  &lt;/select&gt;\\n  &lt;textarea name=\\"msg\\" rows=\\"4\\"&gt;&lt;/textarea&gt;\\n  &lt;button type=\\"submit\\"&gt;Envoyer&lt;/button&gt;\\n&lt;/form&gt;</code></pre>\\n<ul><li><code>&lt;label for=id&gt;</code> lié à l''input — double la zone cliquable et active l''accessibilité.</li>\\n<li>Le <code>name</code> est tout : c''est la clé sous laquelle la donnée est envoyée au serveur.</li>\\n<li>Types d''input : <code>text</code>, <code>email</code> (validation native), <code>number</code>, <code>checkbox</code>, <code>radio</code>, <code>date</code>, <code>password</code>.</li>\\n<li><code>required</code>, <code>min</code>, <code>max</code>, <code>pattern</code> : la validation HTML gratuite.</li></ul>\\n<div class=\\"keepnote\\">💡 À retenir : input sans label = champ aveugle. Le duo for ↔ id est le plus oublié du web. Et un tableau sert aux données, pas aux colonnes de mise en page.</div>","glossary":[],"checklist":[{"position":1,"label":"Un tableau à 2 colonnes avec thead / tbody / th scope","required":true},{"position":2,"label":"Un formulaire : nom (required), email type=email, sélecteur pays","required":true},{"position":3,"label":"Lier chaque input à son label (for ↔ id)","required":true},{"position":4,"label":"Tester la validation native : soumettre un email invalide et lire le message","required":true},{"position":5,"label":"Bloquer un input pattern (ex : ^[0-9]{3}$) et expliquer le message d''erreur","required":true}]}',
    NULL,
    'html',
    '<form>
  <label for="nm">Nom :</label>
  <input id="nm" name="nom" required>
  <select name="niveau">
    <option value="debut">Débutant</option>
    <option value="moins6">Moins de 6 mois</option>
  </select>
  <button type="submit">S''inscrire</button>
</form>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    6,
    1,
    '<div class="keepnote">🎯 Aujourd''hui : le HTML sémantique — écrire des mots que les machines compren',
    'Cours détaillé du jour 6, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Aujourd''hui : le HTML sémantique — écrire des mots que les machines comprennent.</div>\\n<h3>1. Pourquoi sémantique ? La différence entre balise générique et balise à sens</h3>\\n<p><code>&lt;div&gt;</code> et <code>&lt;span&gt;</code> ne disent <i>rien</i> — ce sont des <b>récipients neutres</b>. Les balises sémantiques disent <b>ce qu''elles sont</b> : navigation, article, pied de page. Gain concret : un lecteur d''écran peut sauter à la navigation ; un moteur de recherche classe le contenu.</p>\\n<h3>2. Le squelette sémantique type</h3>\\n<pre><code>&lt;body&gt;\\n  &lt;header&gt;     → logo, titre, nav\\n    &lt;nav&gt;…&lt;/nav&gt;\\n  &lt;/header&gt;\\n  &lt;main&gt;       → un seul par page !\\n    &lt;article&gt;   → un contenu autonome (post, produit)\\n      &lt;h2&gt;&lt;/h2&gt;\\n    &lt;/article&gt;\\n    &lt;section&gt;   → un regroupement thématisé\\n    &lt;aside&gt;     → contenu de côté : pub, liens connexes\\n  &lt;/main&gt;\\n  &lt;footer&gt;     → colophon, mentions\\n  &lt;/footer&gt;\\n&lt;/body&gt;</code></pre>\\n<h3>3. La règle de décision</h3>\\n<ul><li><b>&lt;main&gt; est unique</b>.</li>\\n<li><code>section</code> doit normalement être titrée.</li>\\n<li>Si une boîte ne mérite qu''un « casier visuel », garde un <code>div</code> — le sémantique n''interdit pas le div, il l''exclut quand du sens existe.</li>\\n<li>Test : « si je remplace cette balise par div, ai-je perdu du sens ? » Oui → sémantique. Non → div acceptable.</li></ul>\\n<div class=\\"keepnote\\">💡 À retenir : le HTML des jours 1 à 6 décrit ; il gagnera sa présentation demain avec le CSS. Un balisage sémantique rapporte gratuitement : SEO, accessibilité, maintenance.</div>","glossary":[],"checklist":[{"position":1,"label":"Reconstruire le squelette : header &gt; nav, main &gt; article/aside, footer","required":true},{"position":2,"label":"Écrire en commentaire un cas où un div est légitime (et pourquoi)","required":true},{"position":3,"label":"Titrer chaque section : ajouter h2 sous peine de hiérarchie floue","required":true},{"position":4,"label":"Vérifier : un seul main, chaque section titrée","required":true}]}',
    NULL,
    'html',
    '<body>
<header>
  <nav><a href="#">Accueil</a> · <a href="#">Contact</a></nav>
</header>
<main>
  <article>
    <h2>Mon article</h2>
    <p>Je réfléchis à la structure sémantique !</p>
  </article>
  <aside>Liens frères</aside>
</main>
<footer>© 2026</footer>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    7,
    1,
    '<div class="keepnote">🎯 Premier mini-projet. Rigueur académique : on analyse AVANT de coder. Les 6 ',
    'Cours détaillé du jour 7, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Premier mini-projet. Rigueur académique : on analyse AVANT de coder. Les 6 premiers jours suffisent comme briques.</div>\\n<h3>1. Analyse du besoin (5 min, d''après la méthode Merise — modèle fonctionnel)</h3>\\n<p>Avant d''écrire la moindre balise, réponds sur papier à trois questions — c''est exactement ce qu''un analyste fait avant toute application :</p>\\n<ol><li><b>Qui échange quoi avec qui ?</b> Ici : le visiteur navigue entre les trois sections (Bio → Compétences → Contact) via le menu de la nav.</li>\\n<li><b>Quelles données la structure doit-elle afficher ?</b> nom, avatar, bio, compétences, formulaire de contact.</li>\\n<li><b>Quelles contraintes ?</b> un seul main, un seul h1, ancres fonctionnelles, label ↔ id.</li></ol>\\n<h3>2. Cahier des charges</h3>\\n<p>Une page de <b>profil personnel</b> sémantiquement propre — comme un vrai site deviendrait ton portfolio :</p>\\n<ol><li><code>&lt;header&gt;</code> : logo texte + nom + navigation (3 ancres internes : Bio, Compétences, Contact)</li>\\n<li><code>&lt;main&gt;&lt;article&gt;</code> : une section Bio (h2 + premier paragraphe), une section Compétences (liste ou tableau), une section Contact avec formulaire (nom, email type=email + message)</li>\\n<li><code>&lt;img&gt;</code> : avatar avec <code>alt</code>, <code>width/height</code>, <code>loading=\\"lazy\\"</code></li>\\n<li><code>&lt;footer&gt;</code> : année + mention</li></ol>\\n<h3>3. Grille d''auto-évaluation (10 pts)</h3>\\n<ul><li>Un seul main — <b>2 pts</b></li>\\n<li>Un seul h1 + hiérarchie propre des h2/h3 — <b>2 pts</b></li>\\n<li>Nav à ancres internes fonctionnelles — <b>2 pts</b></li>\\n<li>Formulaire complètement lié (for↔id, name, required, type=email) — <b>2 pts</b></li>\\n<li>Image avec alt obligatoire + width/height — <b>1 pt</b></li>\\n<li>Div utilisés uniquement en « casier visuel » — <b>1 pt</b></li></ul>\\n<div class=\\"keepnote\\">🙂 Méthode : n''écris pas d''un bloc. Écris la structure, teste chaque ancre, puis viens le formulaire. Pose ton aimant à 8/10 minimum — le CSS de demain l''habillera.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire d''abord l''analyse (3 questions) en commentaire, PUIS coder","required":true},{"position":2,"label":"Compléter le squelette en une page de profil complète","required":true},{"position":3,"label":"Ancres internes (Bio/Compétences/Contact) qui fonctionnent au clic","required":true},{"position":4,"label":"Formulaire complet avec labels liés, name, type=email, required","required":true},{"position":5,"label":"Auto-évaluation sur grille /10 : écrire ta note dans un commentaire","required":true}]}',
    NULL,
    'html',
    '<!-- Page de profil — J7 : structure à compléter -->
<header>
  <h1>Emmanuel</h1>
  <nav><a href="#bio">Bio</a> · <a href="#comp">Compétences</a> · <a href="#ctc">Contact</a></nav>
</header>
<main>
  <article>
    <h2 id="bio">Bio</h2>
    <p>Développeur en formation...</p>
  </article>
  <!-- TODO : section compétences, section contact avec formulaire -->
</main>
<footer>© 2026</footer>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    8,
    1,
    '<div class="keepnote">🎯 CSS entre en scène : la couche de PRESENTATION. On a fait structure (HTML) ',
    'Cours détaillé du jour 8, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 CSS entre en scène : la couche de PRESENTATION. On a fait structure (HTML) — on habille.</div>\\n<h3>1. Définition et phrase d''une règle CSS</h3>\\n<p><b>Définition.</b> CSS (<i>Cascading Style Sheets</i>, feuilles de style en cascade) : un langage de présentation qui décrit le rendu du HTML. Attention : ne pas confondre <b>attribut HTML</b> (ex : <code>href</code>, dans la balise) et <b>propriété CSS</b> (ex : <code=color</code>, dans une règle).</p>\\n<pre><code>sélecteur {\\n  propriété: valeur;\\n  autre-propriété: autre-valeur;\\n}\\np { color: red; }   → tous &lt;p&gt; deviennent rouges</code></pre>\\n<h3>2. Trois façons de brancher le CSS</h3>\\n<table><tr><th>Voie</th><th>Portée</th><th>Quand l''utiliser</th></tr>\\n<tr><td><code>&lt;style&gt;</code> dans &lt;head&gt;</td><td>une seule page</td><td>prototypes, exercices</td></tr>\\n<tr><td><code>&lt;link rel=\\"stylesheet\\" href=\\"style.css\\"&gt;</code></td><td>plusieurs pages</td><td>le réflexe de prod</td></tr>\\n<tr><td><code>style=\\"…\\"</code> inline</td><td>une seule ligne (triomphe sur tous)</td><td>à éviter (rare cas JS/emails)</td></tr></table>\\n<h3>3. Les sélecteurs à connaître ce soir</h3>\\n<pre><code>*        { }          → tout\\np        { }          → par balise\\n.info    { }          → par classe    &lt;div class=\\"info\\"&gt;\\n#top     { }          → par id      &lt;img id=\\"top\\"&gt;\\nul li    { }          → descendant\\na:hover  { }          → pseudo-classe (états)</code></pre>\\n<ul><li><b>Classe</b> (réutilisable) vs <b>id</b> (unique) : l''id ne devrait pas servir de sélecteur CSS — réserve-le au JS et aux ancres.</li>\\n<li><b>Cascade et spécificité</b> : une règle plus précise gagne (id &gt; classe &gt; balise) ; à spéc antagonistes égales, la dernière écrite écrase l''ancienne.</li></ul>\\n<div class=\\"keepnote\\">💡 À retenir : on style des <b>classes</b>, pas des balises nues, et jamais des id. C''est le réflexe qui évitera des guerres de spécificité. Sources : OpenClassrooms « Écrivez du HTML5 et du CSS3 », ch. sélecteurs · MDN — Selector.</div>","glossary":[],"checklist":[{"position":1,"label":"Créer une règle p + une classe + un id ; observer la cascade","required":true},{"position":2,"label":"Réécrire TOUTES les règles via des .classes (plus d''id en CSS)","required":true},{"position":3,"label":"Utiliser a:hover pour changer la couleur des liens","required":true},{"position":4,"label":"Déplacer le CSS dans &lt;link rel=\\"stylesheet\\"&gt; : quel lien avec la portée ?","required":true},{"position":5,"label":"Expliquer en 2 lignes pourquoi une classe « gagne » sur une balise","required":true}]}',
    NULL,
    'html',
    '<style>
  p { color: white; }        /* essaie de changer avec une classe */
  .titre { color: steelblue; }
</style>
<h1 class="titre">CSS commence</h1>
<p>Ce paragraphe suit la cascade.</p>
<p class="titre">Celui-ci gagne-t-il ? Pourquoi ?</p>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    9,
    1,
    '<div class="keepnote">🎯 Couleurs, polices, unités — le vocabulaire du visuel, avec ses deux écritur',
    'Cours détaillé du jour 9, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Couleurs, polices, unités — le vocabulaire du visuel, avec ses deux écritures héritées.</div>\\n<h3>1. Écrire une couleur</h3>\\n<ul><li><b>Hexadécimal RGB</b> précédé d''un <code>#</code> : <code>#ff0000</code> = rouge, <code>#00ff00</code> = vert, <code>#0000ff</code> = bleu. Raccourci permis : <code>#34A</code> = <code>#3344AA</code>.</li>\\n<li><b>Nominales</b> (en anglais) : <code>red</code>, <code>yellow</code>, <code>pink</code>, <code>teal</code>… — pratiques pour l''école, dangereuses en prod (palette limitée, traductions hasardeuses).</li>\\n<li>Moderne : <code>rgb(99 129 208)</code> / <code>rgba(99 129 208 / .4)</code> (transparence), et <code>hsl(220 55% 60%)</code> : Teinte → Saturation → Luminosité — changer la teinte de +40 crée une variante : c''est le langage des thèmes.</li></ul>\\n<h3>2. Les polices — la pile de familles</h3>\\n<p>Une police demandée peut être absente de la machine du visiteur. On écrit donc une <b>liste de repli</b> : la famille de polices est une liste séparée par des virgules, dans l''ordre de préférence, se terminant par une catégorie générique :</p>\\n<pre><code>font-family: \\"Segoe UI\\", Verdana, sans-serif;\\n/* si Segoe UI manque → Verdana ; sinon → une sans-serif générique */</code></pre>\\n<ul><li><b>serif</b> : à empattements — titres officiels · <b>sans-serif</b> : net — le web moderne.</li>\\n<li><code>font-weight</code> : 400 normal · 700 bold · 600 semi-bold · 800 extra-bold.</li>\\n<li><i>Héritage du cours historique :</i> l''attribut <code>font</code>/<code>face</code>/<code>size</code> du HTML 4 est mort — pas de police HTML, uniquement CSS.</li></ul>\\n<h3>3. Les unités : px n''est pas ton ami pour tout</h3>\\n<table><tr><th>Unité</th><th>Sens</th><th>Usage</th></tr>\\n<tr><td><code>px</code></td><td>pixels écran (fixe)</td><td>lignes, ombres, bordures fines</td></tr>\\n<tr><td><code>em</code></td><td>facteur du parent</td><td>à éviter : se cumule en cascade</td></tr>\\n<tr><td><code>rem</code></td><td>facteur de la racine (~16px)</td><td>typographie, espaces : responsive gratuit</td></tr>\\n<tr><td><code>%</code></td><td>pourcentage du parent</td><td>largeurs</td></tr>\\n<tr><td><code>vh / vw</code></td><td>% du viewport</td><td>héros, bandes pleines</td></tr></table>\\n<div class=\\"keepnote\\">💡 À retenir : l''utilisateur règle la taille de police de son navigateur. Une page en <code>rem</code> grandit avec lui — c''est de l''accessibilité, pas de l''esthétique. Sources : cours « Chapitre I WEB », ch. couleurs &amp; polices · MDN — font-family.</div>","glossary":[],"checklist":[{"position":1,"label":"Créer 3 couleurs via hsl(), 1 via hex complet, 1 via rgba (transparence)","required":true},{"position":2,"label":"Changer la base rem :root → tout le texte suit : observer","required":true},{"position":3,"label":"Écrire une font-family en vraie pile (3 familles + générique final)","required":true},{"position":4,"label":"Comparer rem vs px sur un zoom navigateur (Ctrl +) : noter la différence","required":true}]}',
    NULL,
    'html',
    '<style>
  :root { font-size: 18px; }   /* change ça : tout suit */
  .pastel { color: hsl(220 55% 60%); }
  .pile { font-family: "Segoe UI", Verdana, sans-serif; }
</style>
<h1 class="pastel pile">hsl + pile de polices</h1>
<p style="font-size:.9rem">Je suis en rem : je respecte :root.</p>
<p style="color:#ff0000">Rouge en hexadécimal RGB.</p>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    10,
    1,
    '<div class="keepnote">🎯 La box model : quatre boîtes concentriques qui suivent TOUS tes composants.',
    'Cours détaillé du jour 10, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 La box model : quatre boîtes concentriques qui suivent TOUS tes composants.</div>\\n<h3>1. Définition — la tour de boîtes</h3>\\n<pre><code>┌───────────────────────────┐\\n│         margin            │   transparent, écarte les voisins\\n│ ┌───────────────────────┐ │\\n│ │       border          │ │   visible, épaisseur 2-3 px, couleur\\n│ │  ┌─────────────────┐  │ │\\n│ │  │     padding     │ │   respiration DANS la boîte\\n│ │  │  ┌───────────┐  │ │\\n│ │  │  │  content  │  │ │   contenu (width/height par défaut)\\n│ │  │  └───────────┘  │ │\\n│ │  └─────────────────┘  │\\n│ └───────────────────────┘ │\\n└───────────────────────────┘</code></pre>\\n<h3>2. Le piège classique et son remède</h3>\\n<p>Par défaut, <code>width</code> = le contenu seul. Donc <code>width:200px + padding:20px + border:2px = 244px réels</code>. Remède définitif (utilisé par 100 % des sites modernes) :</p>\\n<pre><code>* { box-sizing: border-box; }   /* width inclut padding + border */</code></pre>\\n<h3>3. Marges fusionnées et marges auto</h3>\\n<ul><li>Deux marges verticales adjacentes <b>fusionnent</b> (la plus grande gagne) : cause classique des « espaces surprises ».</li>\\n<li><code>margin-left/right: auto</code> envoie un bloc centré : <code>max-width: 720px; margin: 0 auto;</code>.</li>\\n<li>Les marges négatives existent et servent à « rattraper » un padding.</li></ul>\\n<div class=\\"keepnote\\">💡 À retenir : dans la console (F12 → Éléments → panneau Computed), le navigateur affiche les boîtes en couleurs. Apprends à la LIRE comme une carte géographique. Source : MDN — box model.</div>","glossary":[],"checklist":[{"position":1,"label":"Reproduire une carte sans/avec box-sizing : noter la largeur calculée","required":true},{"position":2,"label":"En F12, lire l''inspecteur box model sur 2 éléments","required":true},{"position":3,"label":"Centrer un bloc via max-width + margin auto","required":true},{"position":4,"label":"Comparer les styles hérités vs recopiés : à quoi ça sert ?","required":true},{"position":5,"label":"Sur PC avec F12 : ouvre l''onglet <b>Éléments</b>, clique sur une <code>&lt;div&gt;</code> de ta page.","required":true},{"position":6,"label":"Dans l''onglet <b>Computed</b> (ou le panneau box model), lis la largeur réelle : vérifie le calcul 300 + (20×2) + (2×2). Compare aux valeurs écrites dans le CSS.","required":true},{"position":7,"label":"Change <code>* { box-sizing }</code> dans l''inspecteur et observe la valeur qui bouge en direct.","required":true}]}',
    NULL,
    'html',
    '<style>
  * { box-sizing: border-box }        /* teste sans cette ligne */
  .carte { width: 300px; padding: 20px; border: 2px solid teal; margin: 20px; }
  .carte2 { max-width: 220px; margin: 0 auto; }
</style>
<div class="carte">Mesure-moi en F12 (Computed)</div>
<div class="carte2">Et maintenant centrée</div>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    11,
    1,
    '<div class="keepnote">🎯 display et position : la logique de « où est chaque boîte ? ».</div>
<h3>1.',
    'Cours détaillé du jour 11, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 display et position : la logique de « où est chaque boîte ? ».</div>\\n<h3>1. Les 4 <code>display</code> fondamentales</h3>\\n<ul><li><code>block</code> : occupe toute la largeur disponible (p, div, h1…)</li>\\n<li><code>inline</code> : s''intègre dans le texte sans couper la ligne (a, strong…) — <b>padding/margin verticaux sans effet</b> : piège courant.</li>\\n<li><code>inline-block</code> : inline mais accepte toutes les dimensions.</li>\\n<li><code>none</code> : disparaît de la mise en page (vs <code>visibility: hidden</code> qui garde la place).</li></ul>\\n<h3>2. Les 5 <code>position</code></h3>\\n<table><tr><th>Valeur</th><th>Comportement</th><th>Usage courant</th></tr>\\n<tr><td><code>static</code></td><td>flux normal (défaut)</td><td>—</td></tr>\\n<tr><td><code>relative</code></td><td>dans le flux + décalage possible</td><td>parent de référence pour des enfants absolus</td></tr>\\n<tr><td><code>absolute</code></td><td>hors flux, ancré au plus proche ancêtre positionné</td><td>badges, tooltips</td></tr>\\n<tr><td><code>fixed</code></td><td>hors flux, ancré au viewport</td><td>header, toasts</td></tr>\\n<tr><td><code>sticky</code></td><td>dans le flux + se colle au seuil</td><td>entête de table, rail</td></tr></table>\\n<h3>3. Z-index : empiler les couches</h3>\\n<ul><li><code>z-index</code> ne marche qu''avec des éléments positionnés (ou flex/grid). Grande valeur = devant.</li>\\n<li>Un <code>position:absolute</code> sans parent positionné se cale dans la page — c''est souvent là qu''on perd un badge.</li></ul>\\n<div class=\\"keepnote\\">💡 À retenir : le combo n°1 : <code>parent relative</code> + <code>enfant absolute</code>. Badge sur un avatar, étiquette sur une carte, menu déroulant — tout commence là.</div>","glossary":[],"checklist":[{"position":1,"label":"Un badge absolu sur une carte relative","required":true},{"position":2,"label":"Un fixed : bannière fixe qui reste au scroll","required":true},{"position":3,"label":"sticky sur un titre de section","required":true},{"position":4,"label":"Comparé : display:none vs visibility:hidden — mesurer la différence","required":true}]}',
    NULL,
    'html',
    '<style>
  .badge { position: absolute; top: -8px; right: -8px; background: tomato; color: white; padding: 4px 8px; border-radius: 99px; }
  .wrap { position: relative; display: inline-block; }
</style>
<div class="wrap">
  🟦 élément positionné
  <span class="badge">3</span>
</div>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    12,
    1,
    '<div class="keepnote">🎯 Flexbox : l''outil n°1 pour aligner. D''ici 30 jours tu l''écriras les yeux fe',
    'Cours détaillé du jour 12, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Flexbox : l''outil n°1 pour aligner. D''ici 30 jours tu l''écriras les yeux fermés.</div>\\n<h3>1. Les propriétés du conteneur</h3>\\n<pre><code>.flex {\\n  display: flex;                                 /* les enfants deviennent \\"flexibles\\" */\\n  justify-content: center;                       /* aligner sur l''axe PRINCIPAL */\\n  align-items: center;                           /* aligner sur l''axe TRANSVERSAL */\\n  gap: 12px;                                     /* espace régulier entre enfants */\\n}</code></pre>\\n<h3>2. Direction et échange d''axes</h3>\\n<ul><li><code>flex-direction: row | column</code> : l''axe principal se tourne.</li>\\n<li>Astuce : quand tu écris <code>column</code>, <code>justify-content</code> devient vertical. Toujours te demander « quel est mon axe principal ? ».</li>\\n<li><code>flex-wrap: wrap</code> pour autoriser le renvoi à la ligne.</li></ul>\\n<h3>3. Alignement — tableau de valeurs</h3>\\n<table><tr><th>Propriété</th><th>Valeurs majeures</th></tr>\\n<tr><td><code>justify-content</code></td><td><code>flex-start · center · flex-end · space-between · space-around</code></td></tr>\\n<tr><td><code>align-items</code></td><td><code>stretch · center · flex-start · flex-end</code></td></tr></table>\\n<h3>4. Les enfants qui se répartissent</h3>\\n<pre><code>.enfant  { flex: 1; }          /* s''agrandit proportionnellement */\\n.enfant2 { flex: 0 0 300px; }  /* immuable : croissance 0, base 300px */</code></pre>\\n<div class=\\"keepnote\\">💡 À retenir : <code>display:flex + align-items:center + justify-content:center</code> = la ligne sacrée du centrage parfait. Tu l''écriras des centaines de fois.</div>","glossary":[],"checklist":[{"position":1,"label":"Aligner 3 éléments : space-between vs space-around, comparer","required":true},{"position":2,"label":"Centrer parfaitement (horizontal + vertical) une boîte dans son parent","required":true},{"position":3,"label":"Une barre nav : logo à gauche + liens à droite","required":true},{"position":4,"label":"Observer flex:1 : réduire la fenêtre, les enfants se partagent «Prompt Avec ce qui se répartit»","required":true}]}',
    NULL,
    'html',
    '<div style="display:flex; gap:12px; align-items:center; justify-content:space-between">
  <span>A</span><span>B</span><span>C</span>
</div>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    13,
    1,
    '<div class="keepnote">🎯 Grid : la mise en page par <b>lignes ET colonnes</b>. Flex gère une dimensi',
    'Cours détaillé du jour 13, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Grid : la mise en page par <b>lignes ET colonnes</b>. Flex gère une dimension — Grid en gère deux.</div>\\n<h3>1. Une grille en 2 lignes</h3>\\n<pre><code>.grid {\\n  display: grid;\\n  grid-template-columns: 1fr 2fr 1fr;   /* 3 colonnes, le milieu double */\\n  gap: 16px;                            /* la gouttière, propre */\\n}</code></pre>\\n<p><code>fr</code> = part flexible de l''espace restant : <code>1fr 2fr 1fr</code> donne le double au milieu. C''est le langage des trames de page.</p>\\n<h3>2. Étaler des enfants</h3>\\n<pre><code>.header { grid-column: 1 / -1; }        /* occupe toute la rangée */\\n.figure { grid-row: span 2; }</code></pre>\\n<h3>3. La victoire du jour — l''auto responsive</h3>\\n<pre><code>grid-template-columns: repeat(auto-fill, minmax(180px, 1fr));</code></pre>\\n<p>Quand la fenêtre s''élargit, cette seule ligne crée des grilles responsive sans media queries : des cartes qui passent de 2 à 5 colonnes toutes seules.</p>\\n<h3>4. Grid vs Flex, la relation</h3>\\n<ul><li>Flex = 1 ligne d''éléments (barre nav, aligner boutons) · Grid = page entière, boîtes (plateaux), cartes</li>\\n<li>Hybridation courante : le conteneur est Grid et chaque cellule interne est à son tour flex.</li></ul>\\n<div class=\\"keepnote\\">💡 À retenir : si « j''élargis la fenêtre et tout se re-tisse », grid auto-fill suffit. Les media queries de demain servent plutôt à restructurer la navigation, pas à empiler les colonnes.</div>","glossary":[],"checklist":[{"position":1,"label":"Grille 3 colonnes : 1fr 2fr 1fr, header plein sur la rangée 1","required":true},{"position":2,"label":"auto-fill minmax : élargir la fenêtre et compter les colonnes","required":true},{"position":3,"label":"Une carte qui s''étale sur 2 lignes dans la même grille","required":true},{"position":4,"label":"Décider grid ou flex : écrire le critère en 2 phrases","required":true}]}',
    NULL,
    'html',
    '<div style="display:grid; grid-template-columns:repeat(auto-fill,minmax(110px,1fr)); gap:10px">
  <div style="background:teal; color:white; padding:20px; border-radius:8px">1</div>
  <div style="background:tomato; color:white; padding:20px; border-radius:8px">2</div>
  <div style="background:green; color:white; padding:20px; border-radius:8px">3</div>
</div>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    14,
    1,
    '<div class="keepnote">🎯 Responsive : un site se lit à 360px, 768px, 1200px — LE SITE EST LE MÊME, l',
    'Cours détaillé du jour 14, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Responsive : un site se lit à 360px, 768px, 1200px — LE SITE EST LE MÊME, la grille s''adapte.</div>\\n<h3>1. Le viewport, réflexe historique</h3>\\n<pre><code>&lt;meta name=\\"viewport\\" content=\\"width=device-width, initial-scale=1\\"&gt;</code></pre>\\n<p>Sans cette ligne le téléphone simule une fenêtre de 980px et réduit la page. Avec elle, la page suit les vrais pixels du device.</p>\\n<h3>2. Le mobile-first, l''esprit</h3>\\n<ul><li>Écrire le CSS du MOBILE d''abord (le minimum viable) — puis « élargir » avec <code>@media (min-width: …)</code>.</li>\\n<li>Avantages : base simple, adaptation naturelle au vrai mobile. Les media queries servent d''enrichissement, pas de correction.</li></ul>\\n<h3>3. Les valeurs fluides entre les paliers</h3>\\n<ul><li><code>:root { font-size: clamp(14px, 1rem + 2vw, 18px); }</code></li>\\n<li><code>padding: clamp(12px, 5vw, 32px)</code> — pont fluide et sécurisé.</li>\\n<li><code>100vw/100vh</code> : attention aux barres de navigateur mobiles (amélioré par <code>dvh</code>)</li></ul>\\n<div class=\\"keepnote\\">💡 À retenir : mobile-first n''est pas une mode : c''est simplement partir de la contrainte la plus étroite. Le desktop hérite facilement ; l''inverse exige de détruire. Source : OpenClassrooms — Design responsive.</div>","glossary":[],"checklist":[{"position":1,"label":"Rétrécir la fenêtre : lister 3 défauts (espaces, colonnes, tailles…)","required":true},{"position":2,"label":"Ajouter une media (min-width) d''enrichissement, sans réécrire tout","required":true},{"position":3,"label":"Appliquer clamp() sur un padding ou la font-size de la racine","required":true},{"position":4,"label":"Comparer le rendu avec/sans meta viewport : noter l''effet","required":true}]}',
    NULL,
    'html',
    '<style>
  .box { padding: 20px; background: peachpuff; }
  @media (min-width: 600px) {
    .box { background: lightsteelblue; padding: 40px; }
  }
</style>
<div class="box">Redimensionne la fenêtre → je change</div>
<a href="https://developer.mozilla.org/fr/docs/Web/CSS/@media" target="_blank">Référence media queries</a>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    15,
    1,
    '<div class="keepnote">🎯 Les media queries en pratique — on adapte la mise en page selon les tailles',
    'Cours détaillé du jour 15, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Les media queries en pratique — on adapte la mise en page selon les tailles.</div>\\n<h3>1. Syntaxe et points de rupture (breakpoints)</h3>\\n<pre><code>@media (min-width: 768px) { … }   /* tablette et plus */\\n@media (min-width: 1100px) { … }  /* desktop */\\n@media (max-width: 480px) { … }   /* mobile uniquement */</code></pre>\\n<ul><li><b>Breakpoints</b> usuels ≈ 480 / 768 / 1100. Évite les micro-rebondissements : réserve les breakpoints aux vrais changements de structure, le reste se règle avec <code>clamp()</code> et <code>vw</code>.</li>\\n<li><code>@media (prefers-reduced-motion: reduce)</code> : y loger un vrai cas d''usage (respect des utilisateurs sensibles au mouvement).</li>\\n<li><b>Grille type responsive</b> : comme sur le tableau de bord de cette plateforme : cartes de largeur minimale qui refluent automatiquement.</li></ul>\\n<h3>2. Orientations et conditions</h3>\\n<pre><code>@media (orientation: landscape) { … }\\n@media (hover: none) { … }       /* pas de survol : tactile */\\n@media (min-width: 768px) and (orientation: portrait) { … }</code></pre>\\n<h3>3. Les cibles tactiles de 44px minimum</h3>\\n<ul><li>Boutons ≥ 44×44 px sur mobile — marge de tolérance incluse</li>\\n<li>Distance entre éléments actifs ≥ 8px : moins de clics ratés</li>\\n<li>En dev : simulateur mobile de Chrome (F12 → mode appareil)</li></ul>\\n<div class=\\"keepnote\\">💡 À retenir : 44 px = la cible tactile standard des OS ; cette plateforme applique cette règle sur ses boutons de validation.</div>","glossary":[],"checklist":[{"position":1,"label":"Nav qui s''empile sur mobile / à l''horizontal à 768px","required":true},{"position":2,"label":"Chaque lien actif ≥ 44px de haut : vérifie avec la dev tools","required":true},{"position":3,"label":"Une media query prefers-color-scheme inversée sur 3 styles","required":true},{"position":4,"label":"Remplacer 2 breakpoints par du clamp() : quels critères garde-t-on ?","required":true},{"position":5,"label":"Sur PC : presse F12, clique l''icône <b>téléphone/tablette</b> (en haut à gauche des outils, voir figure).","required":true},{"position":6,"label":"Déroule la liste des résolutions : teste ta page à <b>390</b> (téléphone), <b>768</b> (tablette), <b>1200</b> (desktop).","required":true},{"position":7,"label":"Note 2 défauts qui apparaissent sous 768 : menu écrasé, texte trop long, cible tactile trop petite… Tu les corrigeras en CSS.","required":true}]}',
    NULL,
    'html',
    '<style>
  .navbar { display: flex; flex-direction: column; gap: 8px; }
  .navbar a { min-height: 44px; padding: 12px; background: ivory; border-radius: 8px }
  @media (min-width: 768px) {
    .navbar { flex-direction: row; }
    .navbar a { min-height: 32px; }
  }
</style>
<nav class="navbar"><a href="#">Accueil</a><a href="#">Bio</a><a href="#">Contact</a></nav>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    16,
    1,
    '<div class="keepnote">🎯 Transitions et animations : une interface vit. Mais chaque frame coûte - on',
    'Cours détaillé du jour 16, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Transitions et animations : une interface vit. Mais chaque frame coûte - on anime intelligemment.</div>\\n<h3>1. La transition : d''un état A à un état B</h3>\\n<pre><code>.btn { transition: transform .2s ease, background .3s; }\\n.btn:hover { transform: translateY(-2px); }</code></pre>\\n<ul><li><code>transition: propriété durée [courbe] [délai]</code></li>\\n<li>Courbes clés : <code>ease</code> (défaut), <code>linear</code>, <code>ease-out</code> (part vite puis s''arrête en douceur : le classique pour hover), et l''« overshoot » <code>cubic-bezier(.34,1.56,.64,1)</code> — la courbe « ressort » du bouton aimant.</li></ul>\\n<h3>2. L''animation : plusieurs étapes tapées</h3>\\n<pre><code>@keyframes float {\\n  0%   { transform: translateY(0); }\\n  50%  { transform: translateY(-7px); }\\n  100% { transform: translateY(0); }\\n}\\n.magnet { animation: float 2.6s ease-in-out infinite; }</code></pre>\\n<ul><li><code>animation: nom durée courbe [délai] [itérations] [direction]</code>.</li>\\n<li>sur <code>infinite</code> : attention à ne pas « prendre la tête » de l''utilisateur — réserve la boucle aux états d''attention (aujourd''hui en lévitation).</li></ul>\\n<h3>3. Les règles du motion design net</h3>\\n<ul><li><b>anime transform et opacity</b> : le navigateur les gère sur GPU, 60 fps garantis. Animer <code>width</code>, <code>top</code>, <code>margin</code> = jank (recalcul layout à chaque frame).</li>\\n<li>150–250 ms pour les micro-interactions. Moins court = invisible, plus long = traînant.</li>\\n<li><b>prefers-reduced-motion</b> : le jour 15 t''a donné la media query — place ici les suppressions.</li>\\n<li>Une grosse entrée : <code>opacity: 0 → 1</code> + <code>translateY(16px) → 0</code> = le « rise » universel des interfaces modernes, utilisé par la plateforme aujourd''hui-même.</li></ul>\\n<div class=\\"keepnote\\">💡 Garde en tête : 60 fps ≈ 16 ms par frame. Tout ce qui oblige le navigateur à recaller du layout pendant une animation coûte et saute. Ne touche jamais à width/height en animation quotidienne.</div>","glossary":[],"checklist":[{"position":1,"label":"Un bouton hover avec overshoot cubic-bezier (remarque le rebond)","required":true},{"position":2,"label":"Un keyframes 2 états appliqué à un badge","required":true},{"position":3,"label":"Serre le timing : 150ms vs 500ms — écris la sensation","required":true},{"position":4,"label":"Animer width vs transform : comparer la fluidité en F12 Performance","required":true},{"position":5,"label":"Sur PC : F12 → onglet <b>Performance</b>. Clique le bouton d''enregistrement (●), met ton curseur sur « Survol-moi » 3 secondes, arrête l''enregistrement.","required":true},{"position":6,"label":"Repère les barres longues du thread principal : <b>Layout</b> / <b>Recalcul styles</b> = le navigateur recalcule à chaque frame.","required":true},{"position":7,"label":"Relance le test en remplaçant `width` par `transform: scaleX()` dans le keyframes : la barre Layout disparaît.","required":true}]}',
    NULL,
    'html',
    '<style>
  .kart { transition: transform .2s cubic-bezier(.34,1.56,.64,1), box-shadow .2s; }
  .kart:hover { transform: translateY(-4px) rotate(-1deg); box-shadow: 0 8px 20px #0002; }
  @keyframes float { 50% { transform: translateY(-6px) } }
  .today { animation: float 2s ease-in-out infinite; }
</style>
<button class="kart">Survol-moi</button>
<div class="today">Je lévite</div>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    17,
    1,
    '<div class="keepnote">🎯 Projet J17 — cloner la page d''accueil d''un site simple. On combine tout jou',
    'Cours détaillé du jour 17, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Projet J17 — cloner la page d''accueil d''un site simple. On combine tout jours 1-16.</div>\\n<h3>Choix de la cible</h3>\\n<p>Prends un site <b>sans JS visible complexe</b> : une page d''accueil d''agence, un blog statique, une page produit simple. On ne clone pas le JS — on clone structure + style.</p>\\n<h3>Méthode pro en 4 passes</h3>\\n<ol><li><b>Passe structure</b> : dans le dev tools, copie l''ossature sémantique (header, sections, footer). Recrée-la de mémoire, toc pour toc.</li>\\n<li><b>Passe couleurs</b> : aspire la palette (F12 → Styles, ou palette dominante). Capte-la dans des variables CSS <code>:root</code> — c''est le réflexe pro dès le premier vrai projet.</li>\\n<li><b>Passe typographie</b> : 2 familles max, une d''écran ! Hauteur (h1, h2, body) à reproduire.</li>\\n<li><b>Passe comportement</b> : nav sticky ? hover cartes ? transcribe en CSS (pas de JS nécessaire à ce niveau).</li></ol>\\n<h3>Barème</h3>\\n<ul><li>Structure sémantique identique : 3 pts · Header sticky fonctionnel : 2 pts</li>\\n<li>Palette + typographies proches : 2 pts · Image responsive qui ne déforme pas : 2 pts</li>\\n<li>Un hover animé proche du modèle : 1 pt</li></ul>\\n<h3>Bonus calendrier de discipline</h3>\\n<p>Ne copie pas le code source. Lis, réécris, compare. Le but du clonage n''est pas un site doré, mais le muscle <b>lecture du CSS inconnu</b>.</p>","glossary":[],"checklist":[{"position":1,"label":"Écrire la structure sémantique complète reproduite en mémoire","required":true},{"position":2,"label":"Définir :root avec au moins 4 couleurs + 2 tailles extraites","required":true},{"position":3,"label":"Header sticky + cartes hover animées (transform, pas top/width)","required":true},{"position":4,"label":"Comparer ton rendu au site modèle : liste 3 écarts et corrige l''un","required":true},{"position":5,"label":"Choisis un site simple sur PC, presse F12 → onglet <b>Éléments</b> : inspecte la structure (en-tête, héros, cartes).","required":true},{"position":6,"label":"F12 → <b>Styles</b> : clique sur les couleurs clés (fond du héros, accent des boutons) puis copie leurs codes hex dans tes variables `--brand`, `--ink`…","required":true},{"position":7,"label":"Prends aussi 2 polices : récupère-les via le panneau <b>Computed</b> → font-family.","required":true}]}',
    NULL,
    'html',
    '<!-- J17 : squelette de clone à compléter -->
<style>
  :root { --brand: #000; --muted: #666; }  /* passe 2 : remplir */
</style>
<header>LOGO  NAV STICKY</header>
<main>
  <section class="hero">Titre accroche + CTA</section>
  <section class="gallery">3 cartes</section>
</main>
<footer>©</footer>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    18,
    1,
    '<div class="keepnote">🎯 Projet J18 — finitions du clone. Aujourd''hui ça devient "présentable", pas ',
    'Cours détaillé du jour 18, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Projet J18 — finitions du clone. Aujourd''hui ça devient \\"présentable\\", pas \\"à peu près\\".</div>\\n<h3>1. La passe responsive</h3>\\n<ul><li>Dev tools → mode tablette (768) puis mobile (390) : à CHAQUE palier, liste 3 défauts (gros espaces, texte tronqué, cibles < 44px).</li>\\n<li>Corrige en mobile-first : le CSS de base = mobile ; les <code>@media (min-width:…)</code> = enrichissement.</li></ul>\\n<h3>2. La passe accessibilité</h3>\\n<ul><li>Contraste du texte ≥ 4.5/1 : vérifie-le en 30 s dans Lighthouse → Accessibilité.</li>\\n<li>Tab clavier : passe TOUT en Tab ; rien d''inaccessible, focus visible partout.</li>\\n<li>Alt partout, un seul h1, ordre logique des titres.</li></ul>\\n<h3>3. La passe performance</h3>\\n<ul><li>Images : <code>loading=\\"lazy\\"</code> + <code>width/height</code> explicites (evite le CLS, le saut de mise en page).</li>\\n<li>Lighthouse → Performance : note ton score, cible > 80 en local (sans réseau c''est naturellement haut).</li></ul>\\n<h3>Livraison du projet</h3>\\n<ol><li>Pousse ton dossier sur GitHub → pages → affiche le lien.</li>\\n<li>Baseline : journal de bord (2 lignes : ce qui a marché / ce qui a coincé).</li></ol>\\n<div class=\\"keepnote\\">Ça fait 18 jours que tu sais faire du web. Ce premier clone dans les règles est ton premier vrai « produit ». Pose l''aimant.</div>","glossary":[],"checklist":[{"position":1,"label":"Mode device : corriger 3 défauts par palier (390, 768)","required":true},{"position":2,"label":"Lighthouse : Accessibilité ≥ 90, enregistrer le score","required":true},{"position":3,"label":"Lighthouse : Performance ≥ 80, corriger le top rapport","required":true},{"position":4,"label":"Pousser sur GitHub (commit « clone J18 ») + journal de bord 2 lignes","required":true},{"position":5,"label":"Ouvre ton clone en local (double-clic sur <code>index.html</code>) — ou via un mini-serveur : dans le terminal du dossier, <code>npx serve</code>.","required":true},{"position":6,"label":"F12 → mode appareil (figure) : 390, 768, 1200. Note 1 défaut par taille puis corrige le CSS en mobile-first.","required":true},{"position":7,"label":"F12 → onglet <b>Lighthouse</b> (si absent : rien à installer, il est dans les outils) → Analyser → note Accessibilité et Performance, corrige le haut des rapports.","required":true}]}',
    NULL,
    'html',
    '<!-- J18 : checklist finalisation -->
<!-- [ ] responsive 390/768/1200 -->
<!-- [ ] contrastes ok -->
<!-- [ ] tab parcours complet -->
<!-- [ ] alt + lazy + width/height -->
<h1>Mon clone finalisé</h1>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    19,
    1,
    '<div class="keepnote">🎯 Git : le filet de sécurité que tout développeur installe AVANT de coder. Ça',
    'Cours détaillé du jour 19, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Git : le filet de sécurité que tout développeur installe AVANT de coder. Ça se passe dans le terminal, pas dans l''éditeur web.</div>\\n<h3>1. La scène de base : 3 zones</h3>\\n<pre><code>  fichier modifié  --add-->  staging (prêt à valider)  --commit-->  historique</code></pre>\\n<p>On differentiate : <code>add</code> = \\"je mets dans l''agenda de valide\\", <code>commit</code> =(photo souvenir avec message), <code>push</code> = publication.</p>\\n<h3>2. Le petit rituel de chaque jour</h3>\\n<pre><code>git status                  → quoi a changé ?\\ngit add .                   → tout mettre en scène\\ngit commit -m \\"Message clair\\"  → souvenirs\\ngit log --oneline           → voir les souvenirs</code></pre>\\n<h3>3. Les 3 règles d''un bon message de commit</h3>\\n<ul><li><b>Impératif présent</b> : « ajoute le header sticky » (comme une recommandation du commit).</li>\\n<li><b>Une intention par commit</b> — deux features dans un commit = message mensonger.</li>\\n<li>Concise ligne de titre ≤ 50 caractères : le sommaire de ton repo doit être lisible.</li></ul>\\n<h3>4. First setup (une seule fois)</h3>\\n<pre><code>git config --global user.name \\"Ton nom\\"\\ngit config --global user.email \\"ton@mail.com\\"</code></pre>\\n<div class=\\"keepnote\\">💡 Garde en tête : un projet sans Git est un projet sans filet. Tape ces commandes en vrai (WSL, macOS terminal, ou Git Bash Windows) avec un mini-dossier de tests.</div>\\n<h3>Pourquoi pas dans l''éditeur web ?</h3>\\n<p>Git agit en local sur tes fichiers réels : l''éditeur de la plateforme ne peut pas le remplacer. La leçon vous donne la théorie ; le terminal fait le métier. Pour ton TP, consigne tes observations dans la console ci-dessous (JSON de commandes, historique) — ça synchronise le savoir.</p>","glossary":[],"checklist":[{"position":1,"label":"Initialiser git dans un dossier test (git init + status)","required":true},{"position":2,"label":"Faire un add + commit correctement formulé (impératif, 1 intention)","required":true},{"position":3,"label":"Lire git log --oneline et recopier ton historique ici","required":true},{"position":4,"label":"Écrire les 3 règles de message de commit dans ma tête : test récitation","required":true},{"position":5,"label":"Sur PC : ouvre un <b>terminal</b> (Windows : recherche « PowerShell » ou installe <b>Git Bash</b> ; macOS/Linux : Terminal). Voir la figure.","required":true},{"position":6,"label":"<code>git --version</code> : si la commande échoue, installe git-scm.com (5 minutes).","required":true},{"position":7,"label":"Crée un dossier test : <code>mkdir petit-tests && cd petit-tests && git init</code>, puis <code>echo \\"v1\\" &gt; carnet.txt</code>.","required":true},{"position":8,"label":"Rejoue le rituel complet : <code>git status → git add .</code> → <code>git commit -m \\"premier carnet\\"</code> → <code>git log --oneline</code>, puis modifie le fichier et recommence.","required":true},{"position":9,"label":"Recopie dans ta console (ci-dessous) le journal des commandes passées et de ce que tu as vu s''afficher.","required":true}]}',
    NULL,
    'html',
    '// J19 — journal de bord Git (à compléter en pratiquant dans ton terminal)
const journal = [
  { cmd: "git status",            out: "…observe et écris ici" },
  { cmd: "git add README.txt",    out: "…" },
  { cmd: "git commit -m ''init''",  out: "…" }
];
console.log(journal);',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    20,
    1,
    '<div class="keepnote">🎯 GitHub : Git est le moteur, GitHub est la salle d''exposition + le réseau.</',
    'Cours détaillé du jour 20, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 GitHub : Git est le moteur, GitHub est la salle d''exposition + le réseau.</div>\\n<h3>1. Remote : le dépôt en ligne</h3>\\n<pre><code>git remote add origin git@github.com:moi/projet.git\\ngit push -u origin main      # -u : mémorise le lien (une seule fois)</code></pre>\\n<h3>2. SSH : la clé, une fois pour toutes</h3>\\n<pre><code>ssh-keygen -t ed25519 -C \\"ton@mail.com\\"   # dans ~/.ssh\\ncat ~/.ssh/id_ed25519.pub                  # la coller dans GitHub → Settings → SSH keys</code></pre>\\n<h3>3. README : carte de visite du dépôt</h3>\\n<ul><li>Un repo sans README = un workshop sans porte. Minimum : projet en 2 phrases, install, usage.</li>\\n<li>Markdown : <code># titre</code>, <code>- liste</code>, <code>[texte](url)</code>, <code>accent grave</code>, et un bloc de code ```lang…```.</li></ul>\\n<h3>4. .gitignore : ce qui ne part JAMAIS</h3>\\n<ul><li><code>node_modules/</code>, <code>.env</code> (les secrets !), fichiers temporaires/OS (.DS_Store, Thumbs.db), builds.</li></ul>\\n<div class=\\"keepnote\\">💡 Garde en tête : .env dans GitHub = fuite de secret (les bots les détectent minute par minute). Le jour 101 (JWT), on rappellera cette règle — elle début aujourd''hui.</div>","glossary":[],"checklist":[{"position":1,"label":"Créer un repo GitHub + remote + premier push (ssh -T testé)","required":true},{"position":2,"label":"Écrire un README : description, install, usage, licence","required":true},{"position":3,"label":"Écrire un .gitignore complet et vérifier qu''il protège un faux .env","required":true},{"position":4,"label":"Pousser une 2e commit : modifier le README et re-push","required":true},{"position":5,"label":"Crée un compte sur <b>github.com</b> (email + pseudo pro : il restera).","required":true},{"position":6,"label":"Génère ta clé SSH : dans le terminal, <code>ssh-keygen -t ed25519 -C \\"ton@email\\"</code> (Entrée x3), puis <code>cat ~/.ssh/id_ed25519.pub</code> et copie la ligne entière.","required":true},{"position":7,"label":"GitHub → Settings → SSH and GPG keys → <b>New SSH key</b>, colle. Vérifie : <code>ssh -T git@github.com</code> → « Hi &lt;pseudo&gt;! ».","required":true},{"position":8,"label":"Crée un repo <code>shift-tests</code> sur github.com (bouton NEW), puis dans le terminal : <code>git remote add origin git@github.com:&lt;pseudo&gt;/shift-tests.git</code> et <code>git push -u origin main</code>.","required":true}]}',
    NULL,
    'html',
    '// J20 — checklist GitHub
const checks = {
  ssh_tested: false,          // ssh -T git@github.com
  repo_created: false,
  remote_added: false,
  first_push_done: false,
  readme_written: false,
  gitignore_written: false    // node_modules, .env, .DS_Store
};
console.table(checks);',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    21,
    1,
    '<div class="keepnote">🎯 Branches : le superpouvoir. On expérimente SANS casser la version qui march',
    'Cours détaillé du jour 21, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Branches : le superpouvoir. On expérimente SANS casser la version qui marche.</div>\\n<h3>1. La mentalité des branches</h3>\\n<p>Un repo Git est un <b>arbre</b>. <code>main</code> est le tronc stable. Chaque idée nouvelle = une branche ; on peut la supprimer sans trace si elle échoue.</p>\\n<pre><code>git branch feature-menu        → créer\\ngit switch feature-menu        → changer (l''ancien : git checkout)\\ngit switch -c feature-contact  → créer + basculer en 1\\ngit merge feature-menu         → fusionner (depuis main)\\ngit branch -d feature-menu     → supprimer la branche fondue</code></pre>\\n<h3>2. Merge vs rebase (distinguer dès maintenant)</h3>\\n<li><b>merge</b> : crée un commit de fusion ; l''historique reste simple à lire (les ramifications restent visibles).</li>\\n<li><b>rebase</b> : re-implante tes commits comme s''ils avaient été faits sur main — historique linéaire, mais réécriture d''historique (jamais sur des commits déjà poussés/partagés).</li></ul>\\n<h3>3. Le conflit : c''est normal</h3>\\n<pre><code>&lt;&lt;&lt;&lt;&lt;&lt;&lt; HEAD\\nma version\\n=======\\nversion d''à côté\\n&gt;&gt;&gt;&gt;&gt;&gt;&gt; feature-menu</code></pre>\\n<p>On garde ce qu''on veut, on supprime les marqueurs, on re-commit. Un conflit n''est pas une panne — c''est Git qui demande une décision.</p>\\n<div class=\\"keepnote\\">💡 Garde en tête : main propre + petites branches courtes = 90 % des conflits évités. Un commit toujours tombé sur une branche qui vit plus de 2 jours est un risque.</div>","glossary":[],"checklist":[{"position":1,"label":"Créer + basculer sur une branche, y committer, fusionner dans main","required":true},{"position":2,"label":"Provoquer un vrai conflit (modifier la même ligne des 2 côtés) et le résoudre","required":true},{"position":3,"label":"branch --graph (git log --graph --oneline) : recopier ton arbre","required":true},{"position":4,"label":"Écrire merge vs rebase avec tes mots : disparition ? sécurité ?","required":true},{"position":5,"label":"Dans ton dossier test (J19) : <code>git switch -c feature-carnet</code>, modifie <code>carnet.txt</code>, <code>git add . && git commit -m \\"ajoute ligne 2\\"</code>","required":true},{"position":6,"label":"Crée un vrai conflit : modifie LA MÊME ligne depuis <code>main</code> ET depuis la branche, puis tente le <code>git merge</code>.","required":true},{"position":7,"label":"Ouvre <code>carnet.txt</code> : lis les marqueurs `<<<<<<<`, décide, supprime-les, <code>git add . && git commit</code> — premier conflit résolu.","required":true}]}',
    NULL,
    'html',
    '// J21 — simulation d''arbre de branches
const tree = {
  main:    [''c1 init'', ''c2 readme''],
  feature: [''c3 menu''],
  merge:   ''c4 fusion''
};
console.log(tree);
// Décris en commentaire ce que rend le tree après merge feature → main',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    22,
    1,
    '<div class="keepnote">🎯 Fin de bloc Git : ton deviseur automatisé + portfolio. Chaque projet de J18',
    'Cours détaillé du jour 22, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Fin de bloc Git : ton deviseur automatisé + portfolio. Chaque projet de J18 en vit.</div>\\n<h3>1. Le workflow nuit & jour (à mémoriser en un flash)</h3>\\n<pre><code>1. git switch -c feature-x     4. git commit -m \\"…\\"\\n2. coder                       5. git push -u origin feature-x\\n3. git add .                   6. Pull Request → merge → delete</code></pre>\\n<h3>2. Pull Request : le rituel d''équipe</h3>\\n<ul><li>Une PR = 1 intention, auto-testée, titre fort, description claire.</li>\\n<li>Cherchée seule, PR garde les méritas : relecture future, revert facile, doc de la décision.</li>\\n<li>Templates, labels, milestones — plus tard. Ce soir : une PR réelle merged en local.</li></ul>\\n<h3>3. Ton GitHub, entrée de portfolio</h3>\\n<ul><li>Photo, bio (développeur congolais, formation fullstack), site link.</li>\\n<li>Pin des meilleurs repos. Profile README dédié (repo du même nom).</li>\\n<li>Contrib graph = \\"motivation visible\\" : 180 jours, elle deviendra verte.</li></ul>\\n<div class=\\"keepnote\\">🎉 J23 commence le JavaScript : la partie où tu deviens programmatrice, pas seulement descriptrice. Ton vocabulaire HTML/CSS est acqui.</div>","glossary":[],"checklist":[{"position":1,"label":"Refaire le cycle complet sur un vrai projet (branche → PR → merge)","required":true},{"position":2,"label":"Paramétrer le profil GitHub (bio, photo, pin repos)","required":true},{"position":3,"label":"Construire un profile README (présentation + stack en cours)","required":true},{"position":4,"label":"Réciter le workflow 6 étapes de mémoire, journaliser ici","required":true},{"position":5,"label":"Rejoue le workflow 6 étapes en vrai sur un projet réel (clone de J18 ou autre) : branche → commit → push → Pull Request → merge.","required":true},{"position":6,"label":"GitHub → ton profil : photo (silhouette ok), bio 1 ligne, lien de ton site Pages.","required":true},{"position":7,"label":"Crée le repo spécial <code>&lt;pseudo&gt;.github.io</code> ou un <code>profile</code> README : il s''affichera sur ta page de profil après push.","required":true}]}',
    NULL,
    'html',
    '// J22 — mémoire active : reproduis de tête, sans doc
const workflow = [''git switch -c …'', ''…'', ''…'', ''…'', ''…'', ''…''];  // 6 étapes
console.log(workflow.join('' → ''));',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    23,
    1,
    '<div class="keepnote">🎯 JavaScript : la couche comportementale. Aujourd''hui : le langage des variab',
    'Cours détaillé du jour 23, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 JavaScript : la couche comportementale. Aujourd''hui : le langage des variables.</div>\\n<h3>1. Les 3 façons de créer une variable</h3>\\n<pre><code>const pays = ''Congo'';        // constante : la liaison ne change pas (FAVORI)\\nlet   age = 22;              // mutable\\nvar   ancien = ''banni'';      // à ne plus utiliser</code></pre>\\n<ul><li><code>const</code> n''interdit pas de <b>modifier l''intérieur</b> d''un objet : <code>const u = {}; u.age = 1;</code> ok — c''est la liaison qui est figée.</li>\\n<li>Défaut typique : assigner une constante → <code>TypeError: invalid assignment to const</code>. L''erreur est ton professeur.</li></ul>\\n<h3>2. Nominer : 50 % de la lisibilité</h3>\\n<ul><li><b>camelCase</b> pour variables/fonctions — <code>ageMoyen</code>.</li>\\n<li>Un nom se lit comme une phrase : <code>totalPrix</code>, <code>estConnecte</code>, <code>listeJoursFaits</code>.</li>\\n<li>Flags booléens : commencer par <b>est… / a…</b> — <code>estValide</code>.</li></ul>\\n<h3>3. Sortie : les 3 outils du dev du quotidien</h3>\\n<pre><code>console.log(''texte'', valeur);   // flux normal\\nconsole.table(liste);           // tableau 2D — à tester ce soir\\nconsole.error; console.warn;    // signaux visuels</code></pre>\\n<div class=\\"keepnote\\">💡 Garde en tête : <code>let</code> vs <code>const</code> n''est pas une querelle — la règle pro est : <b>const par défaut</b>, <code>let</code> seulement quand la re-assignation est vraiment nécessaire.</div>","glossary":[],"checklist":[{"position":1,"label":"Créer 2 const et 2 let, prouver la différence avec une erreur intentée","required":true},{"position":2,"label":"Math de base : incrémenter un compteur de 5 en 5 (10 lignes)","required":true},{"position":3,"label":"console.table sur une vraie liste d''objets","required":true},{"position":4,"label":"Renommer 3 variables mal nommées en camelCase porteur de sens","required":true}]}',
    NULL,
    'html',
    'const pays = ''Congo'';
let age = 22;
age = 23;             /* re-assignation autorisée avec let */
console.log(pays, age);
console.table([{ nom: ''Emmanuel'', age }, { nom: ''Aline'', age: 19 }]);',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    24,
    1,
    '<div class="keepnote">🎯 Les 7 types et les opérateurs : 90 % des bugs débutants naissent là.</div>
',
    'Cours détaillé du jour 24, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Les 7 types et les opérateurs : 90 % des bugs débutants naissent là.</div>\\n<h3>1. Les types primitifs</h3>\\n<pre><code>''texte''   → string     42        → number     true/false → boolean\\nundefined → non assigné   null → vide voulu   Symbol/BigInt → (rare)</code></pre>\\n<p>+ le type <b>objet</b> (tableaux, objets, fonctions analogues). <code>typeof</code> interroge :</p>\\n<pre><code>typeof ''a''  // \\"string\\"\\ntypeof 1    // \\"number\\"\\ntypeof null // \\"object\\"  ← bug historique du langage, à connaître !</code></pre>\\n<h3>2. Comparaison : == vs ===</h3>\\n<pre><code>1 == ''1''   // true   (conversion cachée : piège)\\n1 === ''1''  // false  (types comptés : TOUJOURS utiliser ===)</code></pre>\\n<h3>3. Les opérateurs du jour</h3>\\n<table><tr><th>Groupe</th><th>Exemples</th><th>Note</th></tr>\\n<tr><td>Arithmétique</td><td><code>+ - * / % **</code></td><td><code>%</code> = reste (pair/impair), <code>**</code> = puissant</td></tr>\\n<tr><td>Comparaison</td><td><code>=== !== &gt; &lt; &gt;= &lt;=</code></td><td>strict</td></tr>\\n<tr><td>Logiques</td><td><code>&amp;&amp; || !</code></td><td>court-circuit (retourne la valeur, pas juste vrai/faux)</td></tr>\\n<tr><td>Coalescence</td><td><code>??</code></td><td>fallback seulement si null/undefined (diffère de <code>||</code> sur 0)</td></tr>\\n<tr><td>Incrément</td><td><code>i++ / ++i</code></td><td>préférer la forme lisible <code>i += 1</code></td></tr></table>\\n<h3>4. Chaînes : la surprise +</h3>\\n<p><code>\\"3\\" + 4</code> → <code>\\"34\\"</code> (la string gagne) mais <code>\\"3\\" - 1</code> → <code>2</code> (le moins force le nombre). Règle anti-bug : <code>Number(\\"3\\") + 4</code>.</p>\\n<div class=\\"keepnote\\">💡 Garde en tête : <code>===</code> réflexe obligé, et <code>??</code> pour les valeurs par défaut : <code>const seuil = maj ?? 10;</code>. Les deux sont dans toutes les codes pro.</div>","glossary":[],"checklist":[{"position":1,"label":"Tester == vs === sur 4 cas (0/false, \\"\\", 0)","required":true},{"position":2,"label":"% pour pair/impair sur 10 nombres","required":true},{"position":3,"label":"Version ( ?? vs || ) avec 0 et '''' — écrire la différence","required":true},{"position":4,"label":"typeof sur 6 valeurs dont null : noter l''anomalie","required":true}]}',
    NULL,
    'html',
    'console.log(1 == ''1'', 1 === ''1'');
console.log(''3'' + 4, ''3'' - 1, 7 % 2, 2 ** 8);
console.log(null ?? ''par défaut'', 0 || ''par défaut'');  // attention : 0 est falsy',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    25,
    1,
    '<div class="keepnote">🎯 Conditions : le programme choisit. C''est le 1er vrai nœud logique.</div>
<h',
    'Cours détaillé du jour 25, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Conditions : le programme choisit. C''est le 1er vrai nœud logique.</div>\\n<h3>1. if / else if / else</h3>\\n<pre><code>const note = 12;\\nif (note &gt;= 16)    { console.log(''Excellent''); }\\nelse if (note &gt;= 10) { console.log(''Admis''); }\\nelse                { console.log(''Échec''); }</code></pre>\\n<ul><li>Le bloc <code>{...}</code> est obligatoire en pratique dès 2+ lignes — les linters l''exigent même pour une seule.</li>\\n<li><b>Truthy/Falsy</b> : dans un if, <code>0, '''', null, undefined, NaN</code> = faux ; tout le reste = vrai. Ce modèle oriente les écritures \\"si (listeVide)…\\".</li></ul>\\n<h3>2. L''opérateur ternaire</h3>\\n<pre><code>const seuil = age &gt;= 18 ? ''adulte'' : ''mineur'';   /* if court sur une valeur */</code></pre>\\n<p>À chaîner avec prudence : un ternaire dans un ternaire = la lisibilité qui meurt.</p>\\n<h3>3. switch — quand une seule variable prend plusieurs valeurs</h3>\\n<pre><code>switch (jour) {\\n  case ''sam'': case ''dim'': console.log(''week-end''); break;\\n  default: console.log(''semaine'');\\n}</code></pre>\\n<h3>4. &&|| et le if en une ligne</h3>\\n<pre><code>estConnecte &amp;&amp; afficherMenu();   /* condition-garde : l''appel ne se fait que si vrai */</code></pre>\\n<div class=\\"keepnote\\">💡 Garde en tête : if pour les <b>blocs de comportement</b>, ternaire pour le <b>choix d''une valeur</b>, switch multiplex pour une seule variable à multi-valeurs. Chaque outil à son super-cadre.</div>","glossary":[],"checklist":[{"position":1,"label":"Note → mention via if/else if (3 branches), tester 5 valeurs","required":true},{"position":2,"label":"Même logique en ternaire chaîné — écrire sa limite de lisibilité","required":true},{"position":3,"label":"switch sur type de jour : week-end/semaine/vacances","required":true},{"position":4,"label":"Exercice FizzBuzz préparer : condition &amp;&amp; sur 15","required":true}]}',
    NULL,
    'html',
    'const note = 12;
console.log(note >= 16 ? ''Excellent'' : note >= 10 ? ''Admis'' : ''Échec'');
const jour = ''sam'';
switch (jour) { case ''sam'': case ''dim'': console.log(''week-end''); break; default: console.log(''semaine''); }',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    26,
    1,
    '<div class="keepnote">🎯 Boucles : répéter sans copier. C''est le muscle no 1 d''un dev.</div>
<h3>1. ',
    'Cours détaillé du jour 26, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Boucles : répéter sans copier. C''est le muscle no 1 d''un dev.</div>\\n<h3>1. for classique (index maîtrisé)</h3>\\n<pre><code>for (let i = 0; i &lt; 5; i++) { console.log(''passage'', i); }</code></pre>\\n<h3>2. for…of (parcours des éléments)</h3>\\n<pre><code>for (const jour of [''lun'', ''mar'']) console.log(jour);</code></pre>\\n<h3>3. while / do—while (condition au premier plan)</h3>\\n<pre><code>let n = 0;\\nwhile (n &lt; 10) { n *= 2; }   /* n= pas connu d''avance → while */\\ndo { ask(); } while (reponse !== ''ok'');</code></pre>\\n<ul><li><b>break</b> sortir la boucle · <b>continue</b> passer l''itération.\\n<li>while sans changement de condition = infinite loop : le classique du débogueur.</li></ul>\\n<h3>4. Les pièges du débutant</h3>\\n<ul><li><code>&lt;</code> vs <code>&lt;=</code> : décalage de 1 itération — garder <code>i &lt; tableau.length</code>.</li>\\n<li>Modifier la liste pendant le parcours — copie-la d''abord (<code>const copie = [...liste]</code>) puis parcourt la copie.</li>\\n<li>pré-calculer si la valeur change : <code>const total = a.length</code> avant boucle.</li></ul>\\n<div class=\\"keepnote\\">💡 Garde en tête : tableau = <code>for…of</code> par défaut ; retenue si index ou recherche de valeurs indexées = <code>for</code> classique ; condition étrange = <code>while</code>. Ces 3 réflexes couvriront ton année.</div>","glossary":[],"checklist":[{"position":1,"label":"Table de multiplication 7 (for classique) 1→10","required":true},{"position":2,"label":"Somme des 100 premiers nombres avec while (règle de Gauss pour vérifier)","required":true},{"position":3,"label":"for…of sur une vraie liste de sujets","required":true},{"position":4,"label":"Un break + continue dans la même boucle : expliquer le comportement","required":true}]}',
    NULL,
    'html',
    'for (let i = 1; i <= 5; i++) console.log(''Table de'', i);
for (const mm of [''HTML'', ''CSS'', ''JS'']) console.log(''mois :'', mm);
let k = 1; while (k < 100) k *= 2; console.log(k); // 128 ? vérifie',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    27,
    1,
    '<div class="keepnote">🎯 Fonctions : la réutilisation. C''est l''outil qui distingue un « scripteur » ',
    'Cours détaillé du jour 27, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Fonctions : la réutilisation. C''est l''outil qui distingue un « scripteur » d''un « développeur ».</div>\\n<h3>1. Une fonction, une intention</h3>\\n<pre><code>function isPrime(n) {          /* un nom verbe + sujet */\\n  if (n &lt; 2) return false;\\n  for (let i = 2; i &lt; n; i++) if (n % i === 0) return false;\\n  return true;\\n}\\nconsole.log(isPrime(13));</code></pre>\\n<h3>2. Paramètres, valeurs par défaut, return</h3>\\n<pre><code>function salue(nom = ''invité'') { return ''Salut '' + nom; }\\nsalue();          // ''Salut invité''\\nsalue(''Emmanuel''); // ''Salut Emmanuel''</code></pre>\\n<ul><li><code>return</code> coupe immédiatement la fonction.</li>\\n<li>La fonction sans <code>return</code> renvoie <code>undefined</code> — utile pour l''effet de bord seul (console.log, modification DOM…).</li>\\n<li><b>Une seule responsabilité</b> par fonction : si son nom contient \\"et\\", c''est 2 fonctions.</li></ul>\\n<h3>3. Portée (le stage à venir, jour 31)</h3>\\n<ul><li>Une variable créée <code>const/let</code> dans la fonction <b>meurt</b> à la sortie — aucune fuite globale.</li>\\n<li>Les paramètres sont des copies : on peut les réassigner dans la fonction sans qu''il ne change rien en dehors.</li></ul>\\n<div class=\\"keepnote\\">💡 Garde en tête : fonction courte (≈ &lt; 15 lignes), 1 responsabilité, verbe dans le nom. Cette discipline s''appelle la lisibilité — et la lisibilité, c''est la maintenabilité.</div>","glossary":[],"checklist":[{"position":1,"label":"Fonction isPrime : test sur 6 nombres","required":true},{"position":2,"label":"Fonction max2(a, b) puis max3 via 2 appels","required":true},{"position":3,"label":"Fonction salue avec défaut : 2 appels dont 1 vide","required":true},{"position":4,"label":"Écrire une fonction qu''on a volontairement trop grosse (15+ lignes) puis la découper en 2","required":true}]}',
    NULL,
    'html',
    'function surfaceRect(w, h) { return w * h; }
console.log(surfaceRect(3, 4));
function salue(nom = ''invité'') { return ''Salut '' + nom + '' !''; }
console.log(salue(), salue(''Emmanuel''));',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    28,
    1,
    '<div class="keepnote">🎯 Tableaux : la structure de données n°1. Ensuite les méthodes natives feront',
    'Cours détaillé du jour 28, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Tableaux : la structure de données n°1. Ensuite les méthodes natives feront 80 % des tâches.</div>\\n<h3>1. Créer, lire, modifier</h3>\\n<pre><code>const jrs = [''HTML'', ''CSS'', ''JS''];\\njrs.length;            // 3\\njrs[0];                // ''HTML''  (index 0 !!!)\\njrs.push(''Git'');       // ajoute à la fin\\njrs.unshift(''Zéro'');   // ajoute au début\\njrs.pop();             // retire le dernier\\njrs.includes(''JS'');    // true</code></pre>\\n<h3>2. Le sens du <code>index</code> zéro</h3>\\n<ul><li><code>jrs[jrs.length - 1]</code> = dernier — le réflexe mental à installer.</li>\\n<li>En dehors → <code>undefined</code>, sans erreur : le piège classique du drapeau caché.</li></ul>\\n<h3>3. Le contenu peut être hétérogène</h3>\\n<pre><code>const panier = [''pain'', 7, true, null, [1, 2]];</code></pre>\\n<div class=\\"keepnote\\">💡 Garde en tête : <code>const tab = []</code> reste modifiable (<code>push</code> fonctionne) — c''est la <b>liaison</b> qui est figée, pas le contenu. Copie défensive : <code>[...tab]</code> (spread, jour 36). Sources : Cisco NetAcad — JavaScript Essentials 1, ch. « Arrays &amp; Objects » · MDN.</div>","glossary":[],"checklist":[{"position":1,"label":"Construire une pile : push 3, pop 1, log length","required":true},{"position":2,"label":"Dernier élément via length-1 (jamais de magie)","required":true},{"position":3,"label":"includes + indexOf sur une liste","required":true},{"position":4,"label":"Un tableau dans un tableau : lire un double index [1][0]","required":true}]}',
    NULL,
    'html',
    'const jrs = [''HTML'', ''CSS'', ''JS''];
jrs.push(''Git'', ''SQL'');
console.log(jrs.length, jrs[0], jrs[jrs.length - 1]);
console.log(jrs.includes(''SQL''));  // ?',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    29,
    1,
    '<div class="keepnote">🎯 Objets : des données nommées à clé. C''est aussi le format JSON que tu utili',
    'Cours détaillé du jour 29, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Objets : des données nommées à clé. C''est aussi le format JSON que tu utiliseras tous les jours en 3 mois.</div>\\n<h3>1. Clé/valeur</h3>\\n<pre><code>const dev = { prenom: ''Emmanuel'', age: 22, stack: [''HTML'', ''JS''] };\\ndev.prenom;             // ''Emmanuel''\\ndev[''stack''];           // syntaxe à crochets (clé dynamique)\\ndev.age = 23;           // muter une propriété\\ndev.ville = ''Brazza'';   // ajouter</code></pre>\\n<h3>2. Méthodes : l''objet qui agit</h3>\\n<pre><code>const compte = {\\n  solde: 100,\\n  deposer(v) { this.solde += v; }\\n};\\ncompte.deposer(50);   // this = l''objet appelant</code></pre>\\n<h3>3. JSON : le format d''échange</h3>\\n<pre><code>JSON.stringify(obj)  → texte pour l''API / localStorage\\nJSON.parse(''{\\"a\\":1}'')   → objet vivant</code></pre>\\n<div class=\\"keepnote\\">💡 Garde en tête : un <b>tableau</b> quand l''ordre et le volume comptent, un <b>objet</b> quand les <b>noms</b> comptent. Les deux sont toujours embarqués l''un dans l''autre en vrai.</div>","glossary":[],"checklist":[{"position":1,"label":"Créer un objet profil (5 clés), lire via point ET via crochets","required":true},{"position":2,"label":"Méthode déposer/retirer sur un compte avec this","required":true},{"position":3,"label":"JSON.stringify / parse sur cet objet : aller-retour complet","required":true},{"position":4,"label":"Écrire un objet \\"utilisateur\\" au format JSON : que signifie une clé manquante ?","required":true}]}',
    NULL,
    'html',
    'const dev = { prenom: ''Emmanuel'', age: 22 };
dev.stack = [''HTML'', ''JS''];
console.table([{ ''clé'': ''prenom'', valeur: dev.prenom }, { clé: ''taille stack'', valeur: dev.stack.length }]);
console.log(JSON.stringify(dev));',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    30,
    1,
    '<div class="keepnote">🎯 Série de TP-calendrier : mélange variables + conditions + boucles + fonctio',
    'Cours détaillé du jour 30, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Série de TP-calendrier : mélange variables + conditions + boucles + fonctions + tableaux + objets. Le Mois 1 s''achève ici.</div>\\n<h3>Exercice 1 — panier (10 min)</h3>\\n<pre><code>const panier = [{ nom: ''Café'', prix: 2.5, qty: 3 }, { nom: ''Thé'', prix: 1.8, qty: 2 }];\\n// → calculer le TOTAL puis le nom de l''article le plus cher</code></pre>\\n<h3>Exercice 2 — statistiques de nombres (10 min)</h3>\\n<pre><code>// [12, 45, 7, 23, 89, 34] → renvoi : le plus grand, le plus petit, la moyenne (arrondie)</code></pre>\\n<h3>Exercice 3 — grille (15 min)</h3>\\n<pre><code>// Afficher une grille 5×5 en console.log :\\n// chaque case = (i + j) pair → ''■'' sinon ''·''</code></pre>\\n<h3>Exercice 4 — chaînes (10 min)</h3>\\n<pre><code>function compteWords(phrase) { /* \\"je suis ici\\" → 3 */ }\\nfunction capitalise(phrase) { /* ''je suis ici'' → ''Je Suis Ici'' */ }</code></pre>\\n<div class=\\"keepnote\\">🎉 Fin du Mois 1 ! C''est le niveau où la compréhension commence vraiment. Note les 3 notions encore floues — tu les retravailleras en semaine 2. L''aimant est prêt.</div>","glossary":[],"checklist":[{"position":1,"label":"Exercice 1 panier (total + plus cher)","required":true},{"position":2,"label":"Exercice 2 stats sur 6 nombres","required":true},{"position":3,"label":"Exercice 3 grille 5×5 (pair = ■, impair = ·)","required":true},{"position":4,"label":"Exercice 4 compteWords + capitalise","required":true}]}',
    NULL,
    'html',
    '// J30 — mini-panier : ton code de résolution
const panier = [
  { nom: ''Café'', prix: 2.5, qty: 3 },
  { nom: ''Thé'', prix: 1.8, qty: 2 }
];
// 1. total 2. article le plus cher',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    31,
    2,
    '<div class="keepnote">🎯 Semaine 2 : JS moderne. On ouvre par LE sujet qui piège tous les devs : la ',
    'Cours détaillé du jour 31, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Semaine 2 : JS moderne. On ouvre par LE sujet qui piège tous les devs : la portée.</div>\\n<h3>1. Scope : bloc par bloc</h3>\\n<pre><code>function demo() {\\n  if (true) { const a = 1; let b = 2; var c = 3; }\\n  // a et b : morts ici (scope de bloc {})\\n  // c : vivant jusqu''à la fin de la FONCTION (hoisting var)\\n}</code></pre>\\n<ul><li><code>const/let</code> = portée de <b>bloc</b> (<code>if, for, function…</code>).</li>\\n<li><code>var</code> = portée de <b>fonction</b> + hoisted + double déclaration tolérée : la source de bugs qui ont motivé le trio moderne.</li></ul>\\n<h3>2. Hoisting : le mécanisme exact</h3>\\n<pre><code>hello();           // OK ! les déclarations de fonction sont hissées\\nvar  x; console.log(x);  // undefined (déclaration hissée, pas la valeur)\\nlet  y; // TDZ: lire y AVANT sa ligne d''assignation → ReferenceError</code></pre>\\n<p>Le moteur « remonte » les déclarations. Fonctions entières : prêtes. <code>var</code> : déclaré mais <code>undefined</code>. <code>let/const</code> : zone morte temporelle (TDZ) jusqu''à leur ligne.</p>\\n<h3>3. Closure : la portée qui reste</h3>\\n<pre><code>function compte() {\\n  let n = 0;              // caché, vivant\\n  return () =&gt; ++n;       // cette fonction garde son scope natal\\n}\\nconst next = compte(); next(); next(); console.log(next()); // 3</code></pre>\\n<ul><li>Le scope interne reste vivant tant que la fonction qui le référence existe : c''est la base des compteurs, cache et encapsulation.</li></ul>\\n<div class=\\"keepnote\\">💡 Garde en tête : coder en <code>const/let</code> rend le hoisting un non-sujet. Mais LE connaître t''évites des heures de débogage sur du code legacy.</div>","glossary":[],"checklist":[{"position":1,"label":"Démo var vs let dans un if (fuite vs TDZ)","required":true},{"position":2,"label":"Reproduire hoisting : fonction appelée avant sa déclaration","required":true},{"position":3,"label":"Une closure compteur utilisée 2 fois (2 compteurs indépendants)","required":true},{"position":4,"label":"Expliquer pourquoi next garde n : une phrase","required":true}]}',
    NULL,
    'html',
    'function compte() {
  let n = 0;
  return () => ++n;
}
const a = compte();
console.log(a(), a(), a()); // 1 2 3
// TEST : que vaut ici... 
// if (1) { const secret = ''ok'' } console.log(secret); // ?',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    32,
    2,
    '<div class="keepnote">🎯 Arrow functions : la syntaxe qui simplifie ET une vraie différence avec <co',
    'Cours détaillé du jour 32, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Arrow functions : la syntaxe qui simplifie ET une vraie différence avec <code>this</code>.</div>\\n<h3>1. Progression de la syntaxe</h3>\\n<pre><code>const f1 = (a, b)         =&gt; a + b;        /* return implicite */\\nconst f2 = (a)            =&gt; a * 2;        /* 1 arg : parenthèses optionnelles */\\nconst f3 = ()             =&gt; ({ v: 1 });   /* objet → parenthèses OBLIGATOIRES */\\nconst f4 = (a, b) =&gt; { const t = a + b; return t; };</code></pre>\\n<h3>2. La vraie différence : this n''existe pas</h3>\\n<pre><code>obj = { n: 2, run: function () { setTimeout(() =&gt; console.log(this.n), 10); } };\\n// arrow : this = celui lexical (l''obj)  ✓\\n// function() : this = l''appelant (window/ undefined) ✗</code></pre>\\n<ul><li>Arrow = <b>pas de this, arguments, super</b> propres : le this du contexte englobant.</li>\\n<li>Mauvais choix pour scripts de méthodes d''objets et pour <code>constructor</code>.</li></ul>\\n<h3>3. où on les met</h3>\\n<ul><li>Callbacks courts (map, filter, event handlers inline) : oui.</li>\\n<li>API publique avec beaucoup de params : <code>function</code> classique plus lisible.</li></ul>\\n<div class=\\"keepnote\\">💡 Garde en tête : une arrow SANS accolades retourne automatiquement le résultat (return implicite). Dès qu''on ouvre <code>{</code>, il FAUT un retour explicite.</div>","glossary":[],"checklist":[{"position":1,"label":"Réécrire 3 fonctions classiques en arrow (1-liner)","required":true},{"position":2,"label":"Un objet littéral retourné dans une arrow : parenthèses","required":true},{"position":3,"label":"Comparer this dans function vs arrow sur objet","required":true},{"position":4,"label":"Une arrow multi-lignes : oublie le return puis corrige-le","required":true}]}',
    NULL,
    'html',
    'const tri = arrs => [...arrs].sort((a, b) => a - b);
console.log(tri([3, 1, 2]));
const fab = (n) => ({ v: n });        // → la nécessité des parens
console.log(fab(7));',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    33,
    2,
    '<div class="keepnote">🎯 Tableaux modernes : map, filter, reduce — le trio qui construit 80 % des do',
    'Cours détaillé du jour 33, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Tableaux modernes : map, filter, reduce — le trio qui construit 80 % des données d''UI.</div>\\n<h3>1. Les 4 transformateurs</h3>\\n<pre><code>const nbs = [1, 2, 3, 4];\\nnbs.map(n =&gt; n * 2);                 // [2,4,6,8]  même longueur, transformé\\nnbs.filter(n =&gt; n % 2 === 0);        // [2,4]      même longueur ou moins\\nnbs.reduce((acc, n) =&gt; acc + n, 0);  // 10         → UN total\\nnbs.find(n =&gt; n &gt; 2);                // 3 (premier) · findIndex → 2</code></pre>\\n<ul><li>Ceux-ci ne MUTENT PAS la source. <code>sort()</code> et <code>reverse()</code> mutent — on les copie : <code>[...nbs].sort()</code>.</li>\\n<li>Chaînage : <code>fil.map(...).reduce(...)</code> — chaque étape retourne un tableau.</li></ul>\\n<h3>2. forEach : le mur</h3>\\n<pre><code>nbs.forEach((n, i) =&gt; console.log(i, n));  // purement pour son effet</code></pre>\\n<p>forEach sert uniquement pour son effet de bord (afficher, muter autre chose). Il ne peut pas être interrompu par break/continue. Pour produire des données, resté sur map/filter/reduce.</p>\\n<h3>3. every / some — questions OUI/NON</h3>\\n<pre><code>nbs.every(n =&gt; n &gt; 0);              // true : tous\\nnbs.some(n =&gt; n &gt; 3);               // true : au moins un</code></pre>\\n<div class=\\"keepnote\\">💡 Garde en tête : map = transformer, filter = filtrer, reduce = CONDENSER, find = PREMIÈRE valeur, every/some = booleans. Le nom mental aide le classement.</div>","glossary":[],"checklist":[{"position":1,"label":"map sur des noms totaux filtrés (filter) puis total (reduce)","required":true},{"position":2,"label":"Refaire sans map : la version forEach — comparaison de style","required":true},{"position":3,"label":"Un sort copié (pas muté) sur 5 nombres","required":true},{"position":4,"label":"every/some : « est-ce que tous/au moins un… » sur le panier","required":true}]}',
    NULL,
    'html',
    'const panier = [
  { nom: ''Café'', prix: 2.5 }, { nom: ''Thé'', prix: 1.8 }, { nom: ''Sucre'', prix: 1 }
];
console.log(panier.map(p => p.nom));
console.log(panier.filter(p => p.prix > 1.5));
console.log(panier.reduce((acc, p) => acc + p.prix, 0));',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    34,
    2,
    '<div class="keepnote">🎯 Chaînes : la manipulation de texte est partout (formulaires, parsing, UI).<',
    'Cours détaillé du jour 34, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Chaînes : la manipulation de texte est partout (formulaires, parsing, UI).</div>\\n<h3>1. Les outils à connaître de mémoire</h3>\\n<pre><code>const s = ''  Bonjour le Web  '';\\ns.trim();                       // ''Bonjour le Web''\\ns.toLowerCase() / s.toUpperCase()\\ns.replace(''Web'', ''Monde'');       // remplace le premier\\ns.split('' '')                     // [''Bonjour'', ''le'', ''Web'']\\ns.includes(''jour'') / s.startsWith(''Bo'') / s.endsWith('' Web'')\\n''abc''.padStart(6, ''.'');          // ''...abc''\\ns.charAt(0) / s.at(-1)           // ''B'' / ''b''</code></pre>\\n<h3>2. Template literals : LA syntaxe moderne</h3>\\n<pre><code>const nom = ''Emma'';\\n&#96;Salut ${nom}, tu as 24 ans.&#96;</code></pre>\\n<ul><li>Backticks + <code>&#36;{...}</code> : n''importe quelle expression, multi-ligne OK.\\n<li>La concaténation <code>+</code> disparaît : fin des ''+'' surchargés.</li></ul>\\n<h3>3. L''indexation et l''itérabilité</h3>\\n<p><code>s[0]</code> marche ; on parcourt <code>for (const ch of s)</code> — le réflexe quand on travaille caractère par caractère.</p>\\n<div class=\\"keepnote\\">💡 Garde en tête : les 3 réflexes de qualité : <code>.trim()</code> avant toute comparaison d''input, <code>toLowerCase()</code> pour comparer, chaînes en template literals.</div>\\n<h3>4. Série d''exercices (adaptée du cours de référence « Chaînes de caractères »)</h3>\\n<p>Cinq exercices classiques, de difficulté croissante — fais-les dans l''ordre :</p>\\n<ol><li><b>Validation de format</b> : « 12h55 » est-il bien <i>2 chiffres + h + 2 chiffres</i> ? Teste <code>longueur === 5</code>, <code>s[2] === ''h''</code>, et <code>!isNaN(Number(...))</code> sur les deux tranches découpées au <code>h</code>.</li>\\n<li><b>Voyelles</b> : compte puis supprime les voyelles d''une phrase (une boucle + <code>''aeiouyAEIOUY''</code> de référence).</li>\\n<li><b>Palindrome</b> : un mot se lit-il dans les deux sens ? Compare la chaîne à son inverse (construis l''inverse en remontant la boucle, ou via <code>[...s].reverse().join('''')</code>).</li>\\n<li><b>Conjugaison</b> : à partir d''un verbe du 1<sup>er</sup> groupe (« chanter »), produis « je chante, tu chantes, il chante… » : sépare le radical (<code>slice(0, -2)</code>) des terminaisons <code>e, es, e, ons, ez, ent</code>.</li>\\n<li><b>Lettre la plus fréquente</b> : compte chaque lettre dans un objet (<code>compteur[lettre] = (compteur[lettre] || 0) + 1</code>), puis trouve le maximum.</li></ol>","glossary":[],"checklist":[{"position":1,"label":"trim/toLowerCase avant de comparer 2 inputs","required":true},{"position":2,"label":"Un template multiligne complet + interpolation d''un calcul","required":true},{"position":3,"label":"split → traiter → join : reconstruire une phrase","required":true},{"position":4,"label":"padStart : afficher un chronomètre 01:05:09","required":true},{"position":5,"label":"Exercice 1 : valider un format \\"12h55\\" (2 chiffres + h + 2 chiffres)","required":true},{"position":6,"label":"Exercice 3 : palindrome (kayak, radar) O/N","required":true},{"position":7,"label":"Exercice 4 : conjuguer un verbe du 1er groupe (6 personnes)","required":true}]}',
    NULL,
    'html',
    'const brut = ''  Je SUIS ICI '';
console.log(brut.trim().toLowerCase());
const nomLg = ''Emmanuel'';
console.log(`Bonjour ${12 * 2} mois de langue commune`);
console.log(''a-b-c''.split(''-'').join('' · ''));',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    35,
    2,
    '<div class="keepnote">🎯 Déstructuration : Extraire selon la FORME, pas selon la position brute. C''e',
    'Cours détaillé du jour 35, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Déstructuration : Extraire selon la FORME, pas selon la position brute. C''est le jour qui change la lisibilité de tous tes codes suivants.</div>\\n<h3>1. Objet : extraire par nom</h3>\\n<pre><code>const dev = { nom: ''Emma'', age: 22, stack: [''HTML'', ''JS''] };\\nconst { nom, age, stack: [...] } = dev;   // stack var locale via alias\\nconst { ville = ''Brazza'' } = dev;         // valeur par défaut\\nconst { nom: n } = dev;                   // alias n</code></pre>\\n<h3>2. Tableau : extraire par position</h3>\\n<pre><code>const [premier, , troisieme = ''défaut''] = [''a'', ''b'', ''c''];</code></pre>\\n<h3>3. Dans les paramètres de fonction (le killer feature)</h3>\\n<pre><code>function affiche({ nom, age }) { console.log(nom, age); }\\naffiche(dev);          // aucune pollution, aucune commande liée à l''ordre</code></pre>\\n<h3>4. Échange sans tmp et extraction de fonction (... jour 36)</h3>\\n<pre><code>[a, b] = [b, a];</code></pre>\\n<div class=\\"keepnote\\">💡 Garde en tête : une fonction qui reçoit <code>{ a, b }</code> un objet déstructuré : son sommaire d''utilisateurévite l''ordre imposition. C''est comme ça que les bibliothèques modernes signent leurs APIs des options.</div>","glossary":[],"checklist":[{"position":1,"label":"Extraire 3 props d''un objet + une avec défaut","required":true},{"position":2,"label":"Tableau : 1er et 3e éléments (trou au milieu)","required":true},{"position":3,"label":"Une fonction recevant 1 objet → déstructuring dans la signature","required":true},{"position":4,"label":"Swap a/b sans tmp (deconstucturer)","required":true}]}',
    NULL,
    'html',
    'const dev = { nom: ''Emma'', age: 22, stack: [''HTML'', ''JS''] };
const { nom, age, ville = ''Brazza'' } = dev;
console.log(nom, age, ville);
function affiche({ nom, age }) { return `${nom} (${age})`; }
console.log(affiche(dev));',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    36,
    2,
    '<div class="keepnote">🎯 Spread et rest : le même trois-points, deux rôles exactement opposés.</div>',
    'Cours détaillé du jour 36, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Spread et rest : le même trois-points, deux rôles exactement opposés.</div>\\n<h3>1. Spread (éparer) : EXPLOSE un iterabile</h3>\\n<pre><code>const src = [''a'', ''b''];\\nconst copie = [...src, ''c''];               // copie non liée\\nMath.max(...[3, 9, 2]);\\nconst fusion = { ...objA, ...objB, priorite: 2 }; // objets en 1 ligne</code></pre>\\n<ul><li>copie « shallow » : les objets internes restent partagés — attention aux envages profonds.</li></ul>\\n<h3>2. Rest (re récupérer) : COMPACTE le surplus</h3>\\n<pre><code>function logArgs(...args) { args.forEach(console.log); }\\nconst { nom, ...reste } = dev;      // reste = ce qui reste\\nconst [prem, ...queue] = tableau;</code></pre>\\n<h3>3. Où donc ça bouche des trous</h3>\\n<table><tr><th>Besoin</th><th>Fait par</th></tr>\\n<tr><td>Mettre à jour un objet sans le muter</td><td><code>{ ...state, user: nouveau }</code></td>\\n<tr><td>Un nb flexible d''arguments</td><td><code>(...checks) =&gt; checks.every(Boolean)</code></td></tr>\\n<tr><td>Enlever une clé proprement</td><td><code>const { motDePasse, ...public } = user;</code></td></tr></table>\\n<div class=\\"keepnote\\">💡 Garde en tête : à gauche du signe = : rest (assembler). À droite : spread (étaler). Le sens se lit dans la direction de la donnée.</div>","glossary":[],"checklist":[{"position":1,"label":"Copie defensive d''un tableau, changer la copie, l''original intact","required":true},{"position":2,"label":"Fusionner global par défaut + options utilisateur (options || defaut)","required":true},{"position":3,"label":"Une fonction (...args) qui log chaque arg","required":true},{"position":4,"label":"Nettoyer documenté { motDePasse, ...public } : reste exactly","required":true}]}',
    NULL,
    'html',
    'const { solde, ...pub } = { solde: 100, nom: ''A'', mail: ''b@c'' };
console.log(pub);
const merge = { ...{ a: 1 }, ...{ a: 2, b: 3 } };  /* le dernier gagne */
console.log(merge, ...[1, 2, 3]);',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    37,
    2,
    '<div class="keepnote">🎯 Callbacks : la base de tout. Même son valid ation de livraison : une foncti',
    'Cours détaillé du jour 37, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Callbacks : la base de tout. Même son valid ation de livraison : une fonction qu''on DONNE pour qu''on l''appelle plus tard.</div>\\n<h3>1. Le principe</h3>\\n<pre><code>function traite(liste, cb) {\\n  for (const x of liste) { const v = cb(x); console.log(v); }\\n}\\ntraite([1, 2], x =&gt; x * 10);</code></pre>\\n<p>Une fonction QUI REÇOIT une fonction — la plus grande valeur du paramétrage moderne.</p>\\n<h3>2. Sync vs async callbacks</h3>\\n<ul><li><b>Synchrone</b> : la callback s''appelle immédiatement (map, filter, sort).</li>\\n<li><b>Asynchrone</b> : appelée PLUS TARD (setTimeout, événements, fetch …). continue aujourd''hui avec setTimeout : la promesse du porte-futur.</li></ul>\\n<h3>3. Le piège des callbacks imbriqués</h3>\\n<pre><code>etape1(etape2(etape3(...)))    //  « pyramide de l''horreur »</code></pre>\\n<p>C''est la DOULEUR qui a fait naitre promises (J38) — cette naissance të motiv la révolution JS.</p>\\n<h3>4. setTimeout / setInterval</h3>\\n<pre><code>const id = setTimeout(() =&gt; console.log(''là, 2s plus tard''), 2000);\\nclearInterval(id);   // annuler un compte à rebours ou une répétition</code></pre>\\n<div class=\\"keepnote\\">💡 Garde en tête : Whenever tu passes un callback, demande-toi : « qui l''appelle, avec quoi, quand ? ». C''est le contrat caché derrière chaque API JS.</div>","glossary":[],"checklist":[{"position":1,"label":"Un callback simple synchrone via map","required":true},{"position":2,"label":"setTimeout chainés : 3 messages successifs","required":true},{"position":3,"label":"setInterval + clear via un setTimeout externe","required":true},{"position":4,"label":"Réécrire un bloc imbré « pyramide » : compter le nombre de niveaux","required":true}]}',
    NULL,
    'html',
    'setTimeout(() => console.log(''+ 1s''), 1000);
const rot = setInterval(() => console.log(''tick''), 500);
setTimeout(() => { clearInterval(rot); console.log(''stop''); }, 3000);',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    38,
    2,
    '<div class="keepnote">🎯 Promises : une journée-clé. LE modèle de résultat future du JS. C''est ici q',
    'Cours détaillé du jour 38, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Promises : une journée-clé. LE modèle de résultat future du JS. C''est ici que le code client devient industriel.</div>\\n<h3>1. Le modèle en 2 lignes</h3>\\n<p>Une Promise = un <b>ticket de file d''attente</b>. Trois états : <code>pending</code> → <code>fulfilled</code> (OK) ou <code>rejected</code> (erreur). Une fois forcée, l''état ne change plus.</p>\\n<pre><code>const prom = fetch(''/api'');  // ex. pre\\nprom.then(r =&gt; r.json()).then(d =&gt; console.log(d))\\n    .catch(e =&gt; console.error(e));</code></pre>\\n<h3>2. Le chainage</h3>\\n<p><code>then</code> retourne TOUJOURS une nouvelle promise — d''où les chaînes plates (<code>then.then.catch</code>). Retourner une valeur la met dans la suite ; lever une throw va au <code>catch</code> le plus proche.</p>\\n<h3>3. Des proms existantes & composer</h3>\\n<pre><code>Promise.resolve(1); Promise.reject(''trop tard'');\\nPromise.all([p1, p2]);    // attend TOUT ou un seul échec\\nPromise.race([p1, p2]);   // le premier qui fini\\nPromise.allSettled([..]); dedans les états, même en échec</code></pre>\\n<h3>4. Promise nouvelle</h3>\\n<pre><code>const p = new Promise((resolve, reject) =&gt; setTimeout(() =&gt; resolve(''ok''), 500));</code></pre>\\n<div class=\\"keepnote\\">💡 Garde en tête : sans <code>catch</code>, une erreur asynchrone part en silence (console de promesse distractrice). Règle pro : chaque chaîne asynchrone finit par <code>.catch</code>.</div>","glossary":[],"checklist":[{"position":1,"label":"Une promise resolve après 800ms puis chainée 2×","required":true},{"position":2,"label":"Un reject attrapé via catch (erreurs async)","required":true},{"position":3,"label":"Promise.all sur 2 settle simultanés","required":true},{"position":4,"label":"Sans catch : lever l''erreur et noter le unhandledrejection en console","required":true}]}',
    NULL,
    'html',
    'const p = new Promise(res => setTimeout(() => res(''livre après 800ms''), 800));
p.then(x => ''j''ai reçu '' + x)
 .then(y => console.log(y))
 .catch(e => console.error(''raté'', e));',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    39,
    2,
    '<div class="keepnote">🎯 async/await : la même promesse par la lecture séquentielle. Le code devient',
    'Cours détaillé du jour 39, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 async/await : la même promesse par la lecture séquentielle. Le code devient une histoire droite.</div>\\n<h3>1. La paire</h3>\\n<pre><code>async function route() {\\n  try {\\n    const r = await fetch(''/api/data'');     /* pause propre */\\n    const d = await r.json();\\n    return d;\\n  } catch (e) {\\n    console.error(''chaîne ratée'', e);\\n  }\\n}</code></pre>\\n<ul><li><code>await</code> pause LA FONCTION (not the thread), effacement ligne par ligne.</li>\\n<li><code>async</code> toujours retourne une Promise.</li></ul>\\n<h3>2. En parallèle : Promise.all reste l''outil</h3>\\n<pre><code>const [users, posts] = await Promise.all([fetchU(), fetchP()]);</code></pre>\\n<p><b>Erreur fréquente</b> : <code>await</code> séquentiel sur 2 requêtes indépendantes = 2× le temps. Le parallèle « Promise.all » connaître comme réflexe.</p>\\n<h3>3. await sur top-level</h3>\\n<p>Dans les modules modernes on peut awaiter hors fonction. Dans une plateforme comme PBD on entoure dans une async main() — compare avec la version du code de ce site.</p>\\n<div class=\\"keepnote\\">💡 Garde en tête : await emboîte try/catch comme les fonctions normales. <b>Un await sans try/catch est une promesse non tenue</b> — ton catch est le filet.</div>","glossary":[],"checklist":[{"position":1,"label":"async fetch simple + erreurs via try/catch","required":true},{"position":2,"label":"Promise.all sur 2 fetches : comparer les temps","required":true},{"position":3,"label":"Un await sans try : observer unhandledrejection","required":true},{"position":4,"label":"Écrire une async fonction qui échoue et autorise une valeur par défaut","required":true}]}',
    NULL,
    'html',
    'async function routeList() {
  try {
    const r = await fetch(''https://api.github.com/users/emmanuel-bilombo/repos?per_page=2'');
    const d = await r.json();
    console.log(d.map(x => x.full_name));
  } catch (e) { console.error(''réseau/ erreur'', e); }
}
routeList();',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    40,
    2,
    '<div class="keepnote">🎯 Erreurs : un code pro c''est un code qui ÉCHECISANT PROPREMENT. Aujourd''hui,',
    'Cours détaillé du jour 40, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Erreurs : un code pro c''est un code qui ÉCHECISANT PROPREMENT. Aujourd''hui, on fait du filet.</div>\\n<h3>1. Le trio throw/try/catch/finally</h3>\\n<pre><code>function retirer(compte, mont) {\\n  if (mont &gt; compte.solde) throw new Error(''Solde insuffisant'');\\n  compte.solde -= mont;\\n}\\ntry { retirer(c, 999); }\\ncatch (e) { console.error(e.message); }\\nfinally { toast(''Opération tentative''); }</code></pre>\\n<ul><li><code>finally</code> tourne quitte, succès ou échec : le nettoyage garanti (loader off, file fermée...).</li>\\n<li><code>Error(''msg'')</code> : un objet (message, stack) — throw d''une string fonctionne mais perd la trace.</li></ul>\\n<h3>2. Personnaliser : susclasse d''erreurs</h3>\\n<pre><code>class SoldeError extends Error { constructor(m) { super(m); this.name = ''SoldeError''; } }</code></pre>\\n<p>Un catch qui fait <code>if (e instanceof SoldeError)…</code> — polyvalent dans une app réelle. Su versus les string default = révision complète du jour 29.</p>\\n<h3>3. UX : l''utilisateur n''est pas un dev</h3>\\n<ul><li>Toast « Il yap problème, réessaie ; détail technique hideux (console.error) pour toi ».</li>\\n<li>Validate ALWAYS at the borders (forms, API) : la seule place où l''exception compte.</li></ul>\\n<div class=\\"keepnote\\">💡 Garde en tête : throw surface tôt (données douteuses), catch où tu PEUX agir. Une exception lancée là où elle n''est pas utile = bruit.</div>","glossary":[],"checklist":[{"position":1,"label":"throw + try/catch sur une donnée invalide","required":true},{"position":2,"label":"Personnaliser une erreur (class extends Error)","required":true},{"position":3,"label":"finally : un compteur de tentatives qui trace toujours","required":true},{"position":4,"label":"2 branches catch (instanceof) + fallback message","required":true}]}',
    NULL,
    'html',
    'class SoldeError extends Error {}
function retirer(c, m) {
  if (m > c.solde) throw new SoldeError(''Solde insuffisant'');
  c.solde -= m; return c.solde;
}
try { console.log(retirer({ solde: 50 }, 100)); }
catch (e) { console.error(e.name, ''→'', e.message); }
finally { console.log(''transaction enregistrée''); }',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    41,
    2,
    '<div class="keepnote">🎯 Mini-projet J41–45 : une petite app complète chaque jour — la suite est la ',
    'Cours détaillé du jour 41, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Mini-projet J41–45 : une petite app complète chaque jour — la suite est la conséquence des 40 premiers jours.</div>\\n<h3>0. Cadrage académique (10 min avant de coder)</h3>\\n<p>D''après la méthode d''analyse des systèmes d''information (Merise, modèle fonctionnel des flux) : avant toute application, déterminer <b>qui échange quoi avec qui</b>, puis les <b>règles de gestion</b>, puis les fonctions. Pour chaque projet de la semaine, écris en commentaire : 1 ligne « acteurs + données », 1 règle de gestion clé (ex. « un retrait ne peut excéder le solde »), et la liste des fonctions prévues. Tu produis comme un analyste, pas comme un tappeur.</p>\\n<h3>Projet J41 : « Compteur de jours »</h3>\\n<p>Un petit utilitaire console : entrer une date cible et afficher le nombre de jours restants. En 4 étapes :</p>\\n<ol><li>Définir la date cible (objet Date, parse ISO).</li>\\n<li>Calculer la différence de jours (Math.floor, 86 400 000 ms = 1 jour).</li>\\n<li>Rendre le rapport (template literals + conditions « aujourd''hui / demain / dans X jours »).</li>\\n<li>Des fonctions à une responsabilité : <code>joursRestants(dateCible)</code>, <code>formateCompte(jours)</code>.</li></ol>\\n<h3>Ce que ce TP fait travailler</h3>\\n<ul><li>Objet Date : <code>new Date(''2026-01-01'')</code>, <code>getTime()</code></li>\\n<li>Math.floor(a / b) / %, ceil()</li>\\n<li>Conditions multiples + ternaire chaîné sobres</li></ul>\\n<h3>Barème</h3>\\n<ul><li>Fonctions 1-responsibilité : 3 pts · Edge cases (date passée, aujourd''hui) : 3 pts</li>\\n<li>Templating propre pas de concat : 2 pts · Messages de test console.table : 2 pts</li></ul>\\n<div class=\\"keepnote\\">🙂 Écris, exécute, CORRIGE 3×. Le projet console est ton laboratoire d''avant-DOM : la gestion des données reste ce qui compte.</div>","glossary":[],"checklist":[{"position":1,"label":"Fonction joursRestants(iso) exacte (à la seconde près !)","required":true},{"position":2,"label":"Edge cases : hier, aujourd''hui, dans 365 jours","required":true},{"position":3,"label":"Le formatage : \\"il reste X jours\\" / \\"c''est demain!\\" / \\"c''est passé !\\"","required":true},{"position":4,"label":"console.table sur 4 dates de test","required":true}]}',
    NULL,
    'html',
    '// J41 — compte à rebours vers une date cible
function joursRestants(iso) { /* ton code */ }
console.log(joursRestants(''2026-12-31''));',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    42,
    2,
    '<h3>Projet J42 : « Compteur bancaire » en console (classes + état)</h3>
<p>Une petite app d''état :</',
    'Cours détaillé du jour 42, importé depuis Shift180 personnel.',
    '{"html":"<h3>Projet J42 : « Compteur bancaire » en console (classes + état)</h3>\\n<p>Une petite app d''état :</p>\\n<ol><li>Classe <code>Banque</code> : <code>comptes</code> (objet clé → { solde, historique }).</li>\\n<li>Méthodes : <code>creer(prenom)</code>, <code>deposer(nom, mont)</code>, <code>retirer(nom, mont)</code> (throw SoldeError du J40), <code>historique(nom)</code>.</li>\\n<li>Une boucle de scénario fixe : dépôt, retrait, retrait refusé, log.</li>\\n<li>Tracer : compter les transactions par motif (« dépôt », « retrait »…).</li></ol>\\n<h3>Ce que ce TP fait travailler</h3>\\n<ul><li>Encapsulation : historique joint aux données</li>\\n<li>Erreurs personnalisées (J40) entre les couches</li>\\n<li>J19–22 : ré-use des fondamentaux dans une app solide</li></ul>\\n<div class=\\"keepnote\\">🙂 Objectif : 0 mutation sauvage d''un tableau global. Toute donnée doit passer par une méthode d''objet — discipline qu''on reverra en React (state).</div>","glossary":[],"checklist":[{"position":1,"label":"Classe Banque complet (creer/deposer/retirer/historique)","required":true},{"position":2,"label":"Le retrait de trop : throw SoldeError + catch au-dessus","required":true},{"position":3,"label":"historique = tableau de date/type/montant (toute transaction tracée)","required":true},{"position":4,"label":"console.table de l''historique final","required":true}]}',
    NULL,
    'html',
    'class Banque { /* ton code */ }
const bq = new Banque();
bq.creer(''Emma''); bq.deposer(''Emma'', 100); bq.retirer(''Emma'', 30);
console.log(bq.comptes);',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    43,
    2,
    '<h3>Projet J43 : « Quiz console » (état + logique + random)</h3>
<p>Un quiz à questions fixes joué d',
    'Cours détaillé du jour 43, importé depuis Shift180 personnel.',
    '{"html":"<h3>Projet J43 : « Quiz console » (état + logique + random)</h3>\\n<p>Un quiz à questions fixes joué dans la console :</p>\\n<ol><li>Array de questions <code>{ q, choix: [], rep: n }</code>  (5 questions minimum).</li>\\n<li>Fonction <code>jouerTour(q)</code> : affiche question + options (numérotées) — simule une réponse au hasard correcte (70 %) / incorrecte, en générant la réaction adaptée.</li>\\n<li>Score + message final (niveau 0-2 / 3-4 / 5).</li></ol>\\n<h3>Ce que ce TP fait travailler</h3>\\n<ul><li>Math.random(), conditions multiples</li>\\n<li>map/filter sur les questions ratées (bilan / feedback)</li>\\n<li>Le découpage : d''abord data (questions), puis logique (score), puis UI console</li></ul>\\n<div class=\\"keepnote\\">🙂 Le J48 (formulaire DOM) fera exactement la même chose avec un vrai input utilisateur. Ce TP est son préparatoire : même penser, autre interface.</div>","glossary":[],"checklist":[{"position":1,"label":"5 questions minimum data-driven","required":true},{"position":2,"label":"Random réponse correcte/incorrecte (70 %)","required":true},{"position":3,"label":"Score final + message de niveau","required":true},{"position":4,"label":"Réussir un quiz en rejouant : toutes les questions successives","required":true}]}',
    NULL,
    'html',
    'const QZ = [
  { q: ''Balise de titre ?'', choix: [''h1'', ''p''], rep: 0 },
  { q: ''La règle CSS : ?'', choix: [''selector'', ''menu''], rep: 0 }
];
// implémente jouerTour(q), score final',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    44,
    2,
    '<h3>Projet J44 : « Gestionnaire de courses » (tri + filtre + résumé)</h3>
<p>Une mini app de courses',
    'Cours détaillé du jour 44, importé depuis Shift180 personnel.',
    '{"html":"<h3>Projet J44 : « Gestionnaire de courses » (tri + filtre + résumé)</h3>\\n<p>Une mini app de courses d''épicerie :</p>\\n<ol><li><code>ajouter(article, prix, rayon)</code>, <code>lister()</code> groupé par rayon (objet agrégé).</li>\\n<li><code>chercher(mot)</code> via includes + toLowerCase ; <code>chercherBudget(max)</code> : filter prix ≤ max.</li>\\n<li>Total panier via reduce · article le plus cher via sort sur copie.</li>\\n<li>Export : JSON.stringify pour partager la liste (réimport possible).</li></ol>\\n<h3>Ce que ce TP fait travailler</h3>\\n<ul><li>Méthodes de tableaux (J33) en vraie app</li>\\n<li>Agrégation objet (reduce sur objet)</li>\\n<li>UX console : message d''erreur si article déjà existant (Set).</li></ul>\\n<div class=\\"keepnote\\">🙂 Le jour 49 (LocalStorage) fera la persistance d''exactement cette data. Ceci est le banc d''essai de la logique.</div>","glossary":[],"checklist":[{"position":1,"label":"ajouter/list groupé par rayon (objet aggrégé)","required":true},{"position":2,"label":"chercher insensible à la casse + budget max","required":true},{"position":3,"label":"Total panier + article le plus cher","required":true},{"position":4,"label":"Interdire les doublons (Set) avec message console.err","required":true}]}',
    NULL,
    'html',
    'const courses = [];
function ajouter(n, p, r) { /* ton code */ }
ajouter(''Acajou'', 400, ''Téléphone'');
ajouter(''Madini'', 120, ''Cuisine'');
console.log(courses);',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    45,
    2,
    '<h3>Projet J45 : consolidé — « Carnet JS » (async + persist + tests)</h3>
<p>Le dernier mini-projet ',
    'Cours détaillé du jour 45, importé depuis Shift180 personnel.',
    '{"html":"<h3>Projet J45 : consolidé — « Carnet JS » (async + persist + tests)</h3>\\n<p>Le dernier mini-projet console avant DOM. Une app carnet de notes :</p>\\n<ol><li><code>charger()</code> : simule la lecture d''un JSON local (async, Promise de J38).</li>\\n<li><code>ajouterNote(titre, corps)</code> : push + horodatage (Date).</li>\\n<li><code>sauvegarder()</code> : JSON.stringify (console loge le texte).</li>\\n<li>Paillasse de tests simple : la fonction <code>assertEquals(a, b, nom)</code> qu''on réutilisera J46.</li></ol>\\n<h3>Barème final de la semaine projets</h3>\\n<ul><li>les 3 projets achevés, entrées/sorties protégées par try/catch : 4 pts</li>\\n<li>Des fonctions courtes nommées, 1-responsabilité : 3 pts</li>\\n<li>Aucune variable globale évitable : 2 pts</li>\\n<li>Test écrit avec assertEquals : 1 pt</li></ul>\\n<div class=\\"keepnote\\">🎓 45 jours = 25 % du parcours. La semaine 46 passe du <b>pensant</b> au <b>visualisant</b> : mêmes outils, nouveau champ. Prépare J46 : lis 15 min la doc officielle <code>MDN DOM Introduction</code>.</div>","glossary":[],"checklist":[{"position":1,"label":"charger() qui répond après un setTimeout (async promise)","required":true},{"position":2,"label":"ajouterNote + horodatage ISO","required":true},{"position":3,"label":"assertEquals utilisé sur 3 assertions","required":true},{"position":4,"label":"Bilan de la semaine projets : 3 acquis / 3 à revoir","required":true}]}',
    NULL,
    'html',
    'function assertEquals(a, b, nom) {
  console[a === b ? ''log'' : ''error''](`${nom} : ${a} vs ${b}`);
}
assertEquals(2 + 2, 4, ''math'');
// ton carnet de notes ici',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    46,
    2,
    '<div class="keepnote">🎯 Le DOM : ton JS touche à l''écran. À partir d''aujourd''hui, le code change ce',
    'Cours détaillé du jour 46, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Le DOM : ton JS touche à l''écran. À partir d''aujourd''hui, le code change ce qu''on VOIT.</div>\\n<h3>1. Le DOM est un arbre vivant</h3>\\n<pre><code>document                    → racine\\n └─ html → head, body\\n       └─ div#app\\n            └─ button  …</code></pre>\\n<p>Modifier l''arbre = modifier l''écran, instantanément, sans recharger.</p>\\n<h3>2. Les 3 sélecteurs du quotidien</h3>\\n<pre><code>document.querySelector(''#app'')        // 1er correspondant (CSS style)\\ndocument.querySelectorAll(''.task'')   // NodeList → tableau via [...liste] → [...list]\\ndocument.getElementById(''app'')       // l''ancien rapide</code></pre>\\n<p>Toutes les APIs de traversal : <code>el.closest(sel)</code>, <code>el.parentElement</code>, <code>el.children</code>.</p>\\n<h3>3. Lire et écrire</h3>\\n<pre><code>el.textContent = ''texte brut''           // sécuritaire (HTML échappé)\\nel.innerHTML = ''&lt;b&gt;gras&lt;/b&gt;''           // position dangerous : HTML exécuté\\nel.value = ''x'' / el.style.color / el.classList</code></pre>\\n<h3>4. Créer et brancher</h3>\\n<pre><code>const d = document.createElement(''div'');\\nd.textContent = ''bonjour'';\\ndocument.querySelector(''#app'').append(d);</code></pre>\\n<div class=\\"keepnote\\">⚠️ innerHTML n''accueille JAMAIS une donnée utilisateur (XSS — jour 151). textContent, oui. Cette règle sauve des comptes.</div>","glossary":[],"checklist":[{"position":1,"label":"La différence textContent vs innerHTML sur un &lt;script&gt; injecté","required":true},{"position":2,"label":"Créer une carte complète (createElement + append) en 1 clic","required":true},{"position":3,"label":"closest() : un clic qui trouve son parent bouton","required":true},{"position":4,"label":"querySelectorAll + for…of sur ce même panneau","required":true}]}',
    NULL,
    'html',
    '<h2 id="titre">Hello</h2>
<script>
  const h = document.querySelector(''#titre'');
  h.textContent = ''Hello — changé depuis JS'';
  h.style.color = ''steelblue'';
</script>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    47,
    2,
    '<div class="keepnote">🎯 Événements : le dialogue de l''écran. addEventListener est le verbe du progr',
    'Cours détaillé du jour 47, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Événements : le dialogue de l''écran. addEventListener est le verbe du programmeur interactif.</div>\\n<h3>1. Le duo addEL/removeEL</h3>\\n<pre><code>el.addEventListener(''click'', (e) =&gt; {…});\\n// noms clés : click, input, submit, keydown, change, mouseenter, scroll, resize</code></pre>\\n<ul><li>Un handler reçoit un objet <b>event</b> : <code>e.target</code>, <code>e.key</code>, <code>e.clientX</code>, <code>e.preventDefault()</code>.</li>\\n<li>onclick = un seul handler; addEventListener = plusieurs. C''EST la façon pro.</li></ul>\\n<h3>2. Bubbling : l''événement remonte</h3>\\n<pre><code>liste.addEventListener(''click'', e =&gt; {\\n  const li = e.target.closest(''li'');   // délégation ! un listener pour mille éléments\\n});</code></pre>\\n<h3>3. preventDefault : quand on écrase le comportement natif</h3>\\n<pre><code>form.addEventListener(''submit'', e =&gt; { e.preventDefault(); });</code></pre>\\n<div class=\\"keepnote\\">💡 Garde en tête : la <b>délégation</b> est LA pattern des listes dynamiques. Un seul listener sur le parent = tu écoutes tout, même les éléments créés après.</div>\\n<h3>4. Keyboard</h3>\\n<pre><code>input.addEventListener(''keydown'', e =&gt; { if (e.key === ''Enter'') envoyer(); });</code></pre>","glossary":[],"checklist":[{"position":1,"label":"La délégation sur une liste (tous éléments par 1 listener)","required":true},{"position":2,"label":"Un formulaire qui refuse le submit natif (preventDefault + log)","required":true},{"position":3,"label":"keydown Enter → Focus/anne","required":true},{"position":4,"label":"Un compteur de clics sur un bouton (mutation du texte)","required":true}]}',
    NULL,
    'html',
    '<ul id="liste">
  <li>HTML</li><li>CSS</li><li>JS</li>
</ul>
<script>
  document.querySelector(''#liste'').addEventListener(''click'', e => {
    const li = e.target.closest(''li'');
    if (li) li.classList.toggle(''actif'');
  });
</script>
<style>.actif { background: lavender; }</style>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    48,
    2,
    '<div class="keepnote">🎯 Formulaires DOM : Lecture de FormData + validation — l''utilisateur est le P',
    'Cours détaillé du jour 48, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Formulaires DOM : Lecture de FormData + validation — l''utilisateur est le POINT faible SCRUPULE de toute app réelle.</div>\\n<h3>1. La lecture propre : FormData</h3>\\n<pre><code>form.addEventListener(''submit'', e =&gt; {\\n  e.preventDefault();\\n  const d = new FormData(e.target);        // tous les champs de la page (name!)\\n  const data = Object.fromEntries(d);      // { nom: ''…'', mail: ''…'' }\\n});</code></pre>\\n<p>Le <b>name</b> de chaque input est la clé du POST. Sans name → donnée perdue.</p>\\n<h3>2. Validation d''abord HTML, re-en JS</h3>\\n<ul><li>Les attributs natifs (required, email, min) requièrent le contrôle avant submit.</li>\\n<li>JS vérifie une deuxième fois : <code>form.checkValidity()</code> ou la regex spécifique.</li>\\n<li>Message d''erreur dans l''écran, pas seulement en console.</li></ul>\\n<h3>3. Le vide comme règle d''art : On garde l''utilisateur au courant</h3>\\n<pre><code>afficheErreur(inputEl, ''Adresse email invalide'');   // message près du champ\\nform.reset();  // Only after successful submit</code></pre>\\n<div class=\\"keepnote\\">💡 Garde en tête : ne JAMAIS faire confiance au client : la validation front est une expérience user, pas une sécurité (rappel au jour 100).. Chez toi, quand le DOM est modifiable, tout est truquable.</div>","glossary":[],"checklist":[{"position":1,"label":"Form 3 champs → FormData → affiché dans la page","required":true},{"position":2,"label":"Validation longue : minimum 3 caractères + message","required":true},{"position":3,"label":"Un placeholder + label liés (rappel du jour 5)","required":true},{"position":4,"label":"reset() après success + toast console","required":true}]}',
    NULL,
    'html',
    '<form id="f">
  <input name="nom" required placeholder="nom">
  <input name="mail" type="email" required placeholder="email">
  <button>Envoyer</button>
  <p id="msg"></p>
</form>
<script>
  document.querySelector(''#f'').addEventListener(''submit'', e => {
    e.preventDefault();
    const d = Object.fromEntries(new FormData(e.target));
    document.querySelector(''#msg'').textContent = ''Reçu : '' + d.nom + '' <'' + d.mail + ''>'';
  });
</script>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    49,
    2,
    '<div class="keepnote">🎯 LocalStorage : la mémoire entre les visites. C''est elle qui fait des web ap',
    'Cours détaillé du jour 49, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 LocalStorage : la mémoire entre les visites. C''est elle qui fait des web apps des apps persistentes.</div>\\n<h3>1. L''API 3-lignes</h3>\\n<pre><code>localStorage.setItem(''k'', ''valeur'');       // texte only (!)\\nlocalStorage.getItem(''k'');                  // string ou null\\nlocalStorage.removeItem(''k'');\\nJSON.stringify(obj) / JSON.parse(obj)      // dans les 2 sens</code></pre>\\n<h3>2. La bonne pratique : un seul clé par app</h3>\\n<pre><code>const K = ''todo.v1'';\\nfunction sauver(state) { localStorage.setItem(K, JSON.stringify(state)); }\\nfunction charger() { return JSON.parse(localStorage.getItem(K) || ''null'') ?? { taches: [] }; }</code></pre>\\n<ul><li>try/catch sur parse : un JSON corrompu ne doit pas briser l''app.</li>\\n<li>localStorage synchronique (bloque) et limité (~5 Mo). Asynchrone et gros → IndexedDB (plus tard).</li></ul>\\n<h3>3. La différence avec les cookies</h3>\\n<ul><li>Cookie : partagent le serveur automatiquement (qui a sa function).</li>\\n<li>localStorage : purement client, aucun envoi réseau — c''est TOI qui synchronises (raison pour quoi cette plateforme le fait manuellement !).</li></ul>\\n<div class=\\"keepnote\\">💡 Garde en tête : localStorage = <b>cache local vivant pendant la session offline-first</b>. Le jour 2 elle mélange la progression et le code grâce à cette même API construite en v2 clé.</div>","glossary":[],"checklist":[{"position":1,"label":"setItem / getItem sur un champ de note (persistance après refresh)","required":true},{"position":2,"label":"JSON round-trip d''un objet à 3 clés","required":true},{"position":3,"label":"Un JSON corrompu : try/catch + fallback {}","required":true}]}',
    NULL,
    'html',
    'const K = ''note.v1'';
const noteIn = document.querySelector(''#nIn''), out = document.querySelector(''#pre'');
function save(t) { localStorage.setItem(K, t); } // ← compléte par read + render
<p>
  <input id="nIn" placeholder="note" />
  <button onclick="save(document.querySelector(''#nIn'').value || ''vide'')">Save</button>
</p>
<pre id="pre"></pre>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    50,
    2,
    '<div class="keepnote">🎯 Fetch : la passerelle vers API. Aujourd''hui, retiens : fetch renvoie une PR',
    'Cours détaillé du jour 50, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 Fetch : la passerelle vers API. Aujourd''hui, retiens : fetch renvoie une PROMISE — donc le jour 38/39 déjà t''est parvenu.</div>\\n<h3>1. Read (GET)</h3>\\n<pre><code>const r = await fetch(''https://api.github.com/users/emmanuel/repos'');\\nif (!r.ok) throw new Error(''HTTP '' + r.status);           // fetch NE rejette PAS les 4xx !\\nconst data = await r.json();</code></pre>\\n<h3>2. Write (POST)</h3>\\n<pre><code>await fetch(url, {\\n  method: ''POST'',\\n  headers: { ''Content-Type'': ''application/json'' },\\n  body: JSON.stringify({ titre: ''bonjour'' })\\n});</code></pre>\\n<h3>3. Ce que tu dois RETENIR absolument</h3>\\n<ul><li><code>fetch</code> resolve même en 404/500. vérifier <code>r.ok</code> — piège n°1 des débutants.</li>\\n<li><code>r.json()</code> est aussi un a wait : le body est une promesse (readable stream).</li>\\n<li>CORS : le serveur doit y autoriser (basé sur l''En-tête).</li></ul>\\n<div class=\\"keepnote\\">💡 Garde en tête : les trois étapes de chaque fetch : fetch → check r.ok → r.json(). Considère sur l''API JSONPlaceholder ou GitHub : lisible sans clé.</div>","glossary":[],"checklist":[{"position":1,"label":"fetch GET + check r.ok + json sur une API publique","required":true},{"position":2,"label":"POST sur jsonplaceholder + log du résultat","required":true},{"position":3,"label":"Un r.status vérifié une erreur 404 intentionnelle","required":true},{"position":4,"label":"2 fetches parallèles (Promise.all) — rappel du J39","required":true}]}',
    NULL,
    'html',
    'async function chargeRepo() {
  try {
    const r = await fetch(''https://api.github.com/users/octocat/repos?per_page=3'');
    if (!r.ok) throw new Error(''HTTP '' + r.status);
    const d = await r.json();
    console.table(d.map(x => ({ nom: x.name, ★: x.stargazers_count })));
  } catch (e) { console.error(''fetch raté:'', e.message); }
}
chargeRepo();  // cette API est réelle — teste !',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    51,
    2,
    '<h3>Projet J51 : « Liste de tâches » (le rituel : jour 1 de tout développeur)</h3>
<p>Une Todo inter',
    'Cours détaillé du jour 51, importé depuis Shift180 personnel.',
    '{"html":"<h3>Projet J51 : « Liste de tâches » (le rituel : jour 1 de tout développeur)</h3>\\n<p>Une Todo interactive complète, en 4 étapes :</p>\\n<ol><li>render(todos) : redessine la liste en DOM (li × checkbox + bouton ✕).</li>\\n<li>ajouter via formulaire (J48 : FormData + preventDefault).</li>\\n<li>cocher = toggle un booléen + barre de progression %.</li>\\n<li><b>persist</b> au localStorage (J49) — ferme, rouvre : ce doit être là.</li></ol>\\n<h3>Le concept de render : TOUT depuis les données</h3>\\n<p>Une fonction <code>render()</code> unique : à partir de l''état complet, redessine. Fini les bugs de désynchronisation entre state et UI.</p>\\n<div class=\\"keepnote\\">💡 Garde en tête : <code>étan</code> = un seul objet clever <code>{ taches: [] }</code>. Toute action modifies cet objet PUIS appelle render(). Ce réflexe décrit 15 jours avant les hooks React et compagnie.</div>","glossary":[],"checklist":[{"position":1,"label":"Form → ajoute au state → render attends le DOM","required":true},{"position":2,"label":"Le toggle checkbox → state sync (coche persiste)","required":true},{"position":3,"label":"Suppression ✕ (délégation d''événement J47)","required":true},{"position":4,"label":"Persistance localStorage complète au refresh","required":true}]}',
    NULL,
    'html',
    '<form id="f"><input name="t"><button>Ajouter</button></form>
<ul id="list"></ul>
<script>
  const state = { taches: [] };
  function render() {
    document.querySelector(''#list'').innerHTML = state.taches
      .map((t, i) => `<li>${t}</li>`).join('''');  // TODO : checkbox + ✕
  }
</script>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    52,
    2,
    '<h3>Projet J52 : « Calculatrice » (événements + gris + état compact)</h3>
<p>Une calculatrice de bur',
    'Cours détaillé du jour 52, importé depuis Shift180 personnel.',
    '{"html":"<h3>Projet J52 : « Calculatrice » (événements + gris + état compact)</h3>\\n<p>Une calculatrice de bureau en 3 zones :</p>\\n<ol><li>Écran : caraće <code>#ecran</code> (textContent).</li>\\n<li>Grille boutons 4×4 : chifres, opérateurs, C, ='' + boutons en grid (J13).</li>\\n<li>Logique : opérateur binaire retenus (chiffre courant + opérateur courant), écrire sans eval() (le malin sécurité).</li>\\n<li>Calculator : gestion décimale + division par 0.</li></ol>\\n<h3>Ce que ce TP fait travailler</h3>\\n<ul><li>La délégation d''événement sur une grille entière (un listener)</li>\\n<li>Le state c readonly machine</li>\\n<li>Il gère des états vivants: input de décimales, reset sur opération.</li></ul>\\n<div class=\\"keepnote\\">🙂 Règle d''or du TP : jamais <code>eval()</code>. Une calculatrice qui éval le code utilisateur est une faille — le chemin du calcul doit passer par des nombres réels.</div>","glossary":[],"checklist":[{"position":1,"label":"Grille 4×4 généré par JS (for + createElement)","required":true},{"position":2,"label":"Inputs → number accéléroire courant + opérateur stocked","required":true},{"position":3,"label":"= calcule sans eval (2 opérandes max)","required":true},{"position":4,"label":"C reset + division par 0 message interessante","required":true}]}',
    NULL,
    'html',
    '<div id="ecran">0</div>
<div id="pad"></div>
<script>
  // TO DO: grid buttons [7 8 9 ÷] [4 5 6 ×] [1 2 3 -] [0 . C +] [=]
</script>
<style>
  #pad { display: grid; grid-template-columns: repeat(4, 60px); gap: 6px }
  #pad button { padding: 12px }
</style>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    53,
    2,
    '<h3>Projet J53 : « Chronomètre & minuter » (intervalle + états)</h3>
<p>Un timer professionnel :</p>',
    'Cours détaillé du jour 53, importé depuis Shift180 personnel.',
    '{"html":"<h3>Projet J53 : « Chronomètre & minuter » (intervalle + états)</h3>\\n<p>Un timer professionnel :</p>\\n<ol><li>Démarrer/Pause : un setInterval (J37) qui actualise chaque 10ms → 2 décimales).</li>\\n<li>format : mm:ss.cs via <code>padStart</code> (J34).</li>\\n<li>Ré-initialiser : annule les timers — clean-up est LE réflexe utilisé aussi par useEffect (J61).</li>\\n<li>Laps : push dans un tableau + liste historique.</li></ol>\\n<h3>Ce que ce TP fait travailler</h3>\\n<ul><li>Date.now() vs performance.now (précision infra-millisecondes)</li>\\n<li>Le cleanup des intervalles (le plus oublié des devs débutants)</li>\\n<li>Désactivation intelligente des boutons (disabled selon l''état)</li></ul>\\n<div class=\\"keepnote\\">💡 Garde en tête : poll c''est moins précis — le VRAI affichage date de Date.now() comme référence : retrait de la durée différencie chaque tick indépendamment des délais de JS. Cette méthode garantit un chronomètre précis même si le navigateur est lent.</div>","glossary":[],"checklist":[{"position":1,"label":"Le compteur performance.now LIVE","required":true},{"position":2,"label":"Pause/resume propre (jamais de double intervalle)","required":true},{"position":3,"label":"fmt via padStart : 2 chiffres partout (01:05.3)","required":true},{"position":4,"label":"Lap push + liste historique","required":true}]}',
    NULL,
    'html',
    '<span id="ecran">00:00.0</span>
<button id="start">Démarrer</button> <button id="lap">Lap</button> <button id="reset">Reset</button>
<ol id="laps"></ol>
<script>
  const e = document.querySelector(''#ecran'');
  const t0=performance.now(); // TODO —setTimeout : e.textContent = fmt(...)
  function fmt(ms) { /* mm:ss.cs via padStart */ }
</script>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    54,
    2,
    '<h3>Projet J54 : « Galerie images » (fetch + DOM + UI charge)</h3>
<p>Une galerie avec images réelle',
    'Cours détaillé du jour 54, importé depuis Shift180 personnel.',
    '{"html":"<h3>Projet J54 : « Galerie images » (fetch + DOM + UI charge)</h3>\\n<p>Une galerie avec images réelles d''API (picsum) :</p>\\n<ol><li>Pagination de fetch : <code>https://picsum.photos/v2/list?page=1&limit=9</code>.</li>\\n<li>Chaque image → card fig + figcaption + auteur. <b>loading=\\"lazy\\"</b> (J4).</li>\\n<li>Bouton « suivant » → page+1 (appends to grid, pas remplacer). Spinner pendant fetch.</li>\\n<li>Un clic image → swap modal (overlay + image large) à clore par clic extérieur/Escape.</li></ol>\\n<h3>Ce que ce TP fait travailler</h3>\\n<ul><li>Un fetch UI-state : loading → données, error, fin (le TEMPLATE des apps fetch)</li>\\n<li>Modal : overlay pos fixed + délégation cliquer-backdrop + keyboard</li>\\n<li>UX : boutons désactivés pendant la requête (protection contre le double-clic)</li></ul>\\n<div class=\\"keepnote\\">🙂 État d''« une interface de requête » blanc : doute loading / idle / error / vide — les quatre des réponses doivent être visibles distinctes. Re-feinissent chaque page API plus tard.</div>","glossary":[],"checklist":[{"position":1,"label":"fetch + render cards (figure / figcaption / alt)","required":true},{"position":2,"label":"Page-suivant cumulatif + bouton disabled pendant la load","required":true},{"position":3,"label":"Modal ouvert/fermé (clic extérieur + Escape)","required":true},{"position":4,"label":"Un état erreur GET (page inexistante) affiché en page","required":true}]}',
    NULL,
    'html',
    '<div id="galerie"></div>
<button id="suite">Charger 9 images</button>
<script>
  async function charge() {
    // TODO : fetch picsum list page --append cards <figure>
  }
  document.querySelector(''#suite'').addEventListener(''click'', charge);
</script>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    55,
    2,
    '<h3>Projet J55 : « L''assemblage final JS » — todo + galerie + timer dans UNE app à onglets</h3>
<p>L',
    'Cours détaillé du jour 55, importé depuis Shift180 personnel.',
    '{"html":"<h3>Projet J55 : « L''assemblage final JS » — todo + galerie + timer dans UNE app à onglets</h3>\\n<p>La synthèse de J51–J54 :</p>\\n<ol><li>Navigation à onglets : 3 onglets (Todo, Gallerie, Minuteur) via délégation + classes .hidden.</li>\\n<li>Chaque module : son render() indépendant, son état local propre.</li>\\n<li>Pile finale : header (titre + date) / nav onglets / zone / footer.</li>\\n<li>Persistance : la todo persiste, le timer reset à chaque refresh (doc : c''est une app métier, pas un serveur).</li></ol>\\n<h3>L''architecture du navigateur SPA avant React</h3>\\n<p>Le clone de vue par onglets est exactement LE pattern académique du React Router (J66) : state de route → render. Ce layout mental est ce quiMicron utilise 10 jours plus tard sans effort.</p>\\n<div class=\\"keepnote\\">🎉 MOIS 2 COMPLET. Tu viens de CODER une SPA vanilla : tu sais inventer du state, celui. React sera l''outillage de tout ce que tu viens de comprendre à la main.</div>","glossary":[],"checklist":[{"position":1,"label":"Délégation nav → show/hide des onglets","required":true},{"position":2,"label":"Les 3 modules intégrés + états indépendants","required":true},{"position":3,"label":"Pas de fonctons entrelacées : render séparé, états séparés","required":true},{"position":4,"label":"Écriture bilan Mois 2 : 3 acquis, 2 à revoir","required":true}]}',
    NULL,
    'html',
    '<nav>
  <button data-tab="todo">Todo</button> <button data-tab="gal">Galerie</button> <button data-tab="minu">Minuteur</button>
</nav>
<section id="tab-todo"></section> <section id="tab-gal" hidden></section> <section id="tab-minu" hidden></section>',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    56,
    2,
    '<div class="keepnote">🎯 React : le framework orienté composant. On voit aujourd''hui CE POURQUOI le ',
    'Cours détaillé du jour 56, importé depuis Shift180 personnel.',
    '{"html":"<div class=\\"keepnote\\">🎯 React : le framework orienté composant. On voit aujourd''hui CE POURQUOI le framework existe. (C''est aussi la partie où ton terminal devient ton poste de travail.)</div>\\n<h3>1. Ce que React résout</h3>\\n<p>En vanilla, tu gères l''état ET le rendu manuellement (attach/détach éléments, listeners dupliqués, sync des textes). React automatise LE RENDU déclaratif : tu décrits la vue selon l''état, React se colletine le recalcul.</p>\\n<h3>2. L''installation</h3>\\n<p>Aujourd''hui, pas d''éditeur web : le React vit hors navigateur. Deux voies :</p>\\n<ol><li><b>Vite</b> (le net outil moderne) : <code>npm create vite@latest mon-app -- --template react</code> → <code>cd mon-app && npm i && npm run dev</code>.</li>\\n<li>Un éditeur online type StackBlitz/Codesandbox pour les jours sans PC fixe.</li></ol>\\n<h3>3. JSX : l''HTML rédigé par JS</h3>\\n<pre><code>const el = &lt;h1 className=\\"titre\\"&gt;Bonjour {nom}&lt;/h1&gt;;   {/* JSX compile */}</code></pre>\\n<ul><li><code>class</code> → <code>className</code> (mot réservé JS)</li>\\n<li><code>{expr}</code> = fenêtre dynamique</li>\\n<li>Un seul élément racine par composant (fragments &lt;&gt;&lt;/&gt;).</li></ul>\\n<div class=\\"keepnote\\">💡 Garde en tête : les fichiers JSX vivent dans <code>src/components/</code>. Fais cc : d''ici 5 jours, tu rends React fichier par fichier comme les autres gens — avec composants réutilisés, pas d''innovation à inventer.</div>","glossary":[],"checklist":[{"position":1,"label":"Vite installé (Node ≥ 18) + projet env dev lancé","required":true},{"position":2,"label":"Arborescence expliquée (main.jsx, App.jsx, index.css)","required":true},{"position":3,"label":"Modifier App.jsx : 1× h1 personnalisé + 1 variable affichée","required":true},{"position":4,"label":"Créer un fichier components/Titre.jsx importé dans App","required":true},{"position":5,"label":"Sur PC : installe <b>Node.js LTS</b> (nodejs.org, installateur en 4 clics). Vérifie : <code>node -v</code> et <code>npm -v</code> dans le terminal (voir la figure).","required":true},{"position":6,"label":"À la racine de tes projets : <code>npm create vite@latest mon-app -- --template react</code>, puis <code>cd mon-app && npm install</code>.","required":true},{"position":7,"label":"<code>npm run dev</code> → ouvre <b>http://localhost:5173</b> : ta première app React tourne en local.","required":true},{"position":8,"label":"Dans un éditeur de code (<b>VS Code</b>, gratuit) à installer si besoin : modifie <code>App.jsx</code>, sauvegarde (Ctrl+S) → le navigateur se met à jour tout seul (HMR).","required":true}]}',
    NULL,
    'html',
    '// J56 : hors éditeur web — installe et observe vite create react (notes console)
console.log(''Setup note:'', [''node -v: …'',''npm create vite…'', ''dev server: port 5173'']);',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    57,
    2,
    '<h3>Composants : les briques</h3>
<p>Un composant React = une fonction qui retourne du JSX. C''est TO',
    'Cours détaillé du jour 57, importé depuis Shift180 personnel.',
    '{"html":"<h3>Composants : les briques</h3>\\n<p>Un composant React = une fonction qui retourne du JSX. C''est TOUT.</p>\\n<pre><code>function Magnet({ jour, titre }) {\\n  return &lt;div className=\\"magnet\\"&gt;&lt;b&gt;J{jour}&lt;/b&gt;&lt;span&gt;{titre}&lt;/span&gt;&lt;/div&gt;;\\n}\\nfunction Tableau() {\\n  return &lt;div&gt;\\n      &lt;Magnet jour={1} titre=\\"HTML\\" /&gt;\\n      &lt;Magnet jour={2} titre=\\"CSS\\" /&gt;\\n    &lt;/div&gt;;\\n}</code></pre>\\n<h3>Règles d''or</h3>\\n<ul><li><b>PascalCase</b> nommage (Magnet, pas magnet).</li>\\n<li>Props : les <b>paramètres</b> du composant (objet unique — déstructuring, J35).</li>\\n<li>Composant petit et pure : pas de mutation, pas de Requête hors cycle.</li></ul>\\n<h3>Le fichier App.jsx = ton morceau ROOT</h3>\\n<pre><code>export default function App() { return &lt;Tableau /&gt; }</code></pre>\\n<div class=\\"keepnote\\">💡 Garde en tête : si tu pointe vers &copy; un HTML &lt;div class&gt; — React want className. 3 sorties de vue : className, style={{…}} (camélcasé CSS), htmlFor.</div>","glossary":[],"checklist":[{"position":1,"label":"Créer 2 composants + 1 liste + 1 map props","required":true},{"position":2,"label":"Méthode pour rendre une map (keys, la réflexion J64)","required":true},{"position":3,"label":"Nesting / composition : Magnet dans Colonne dans Tableau","required":true},{"position":4,"label":"Modifier props live (vite HMR montre le re-render instant)","required":true}]}',
    NULL,
    'html',
    'function Magnet({ jour, titre }) {
  return <div className="magnet"><b>J{jour}</b> {titre}</div>;
}
function App() {
  return (
    <>
      <Magnet jour={1} titre="HTML" />
      <Magnet jour={2} titre="CSS" />
    </>
  );
}',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    58,
    2,
    '<h3>Props en profondeur : input/output de composants</h3>
<pre><code>&lt;Carte titre="Bienvenue" con',
    'Cours détaillé du jour 58, importé depuis Shift180 personnel.',
    '{"html":"<h3>Props en profondeur : input/output de composants</h3>\\n<pre><code>&lt;Carte titre=\\"Bienvenue\\" contenu=\\"…\\" estGrande /&gt;   {/* un booléen sans juste value */}\\nfunction Carte({ titre, contenu, estGrande, children }) {  ... }  /* children = l''enfant */</code></pre>\\n<ul><li>Props READ ONLY : un composant ne modifie jamais ses props (les prop utils vers parent bureaucratie callback).</li>\\n<li>children : tout le contenu entre &lt;Composant&gt;…&lt;/Composant&gt; — la composition majeurs.</li>\\n<li>defaultProps → syntaxe paramètres défaut (destructuring).</li></ul>\\n<h3>Communication remontante (règle propriétaire)</h3>\\n<pre><code>function Parent() {\\n  return &lt;Filtre onPick={v =&gt; console.log(v)} /&gt;;\\n}\\nfunction Filtre({ onPick }) { return &lt;button onClick={() =&gt; onPick(''vert'')} /&gt;; }</code></pre>\\n<div class=\\"keepnote\\">💡 Garde en tête : un flux unidirectionnel : props descendent, events remontent. Toute l''architecture React repose sur cette règle d''arrosage.</div>","glossary":[],"checklist":[{"position":1,"label":"children (du contenu injecté) + un booléen de style","required":true},{"position":2,"label":"Un callback Props (onClick down/up) qui log avec l''action","required":true},{"position":3,"label":"Aucune mutation de props : tester et noté l''erreur","required":true},{"position":4,"label":"Un composant configurable (5 props + rendu différenciés)","required":true}]}',
    NULL,
    'html',
    'function Carte({ titre, children, grande }) {
  return <div className={grande ? ''card big'' : ''card''}>
    <h3>{titre}</h3>
    {children}
  </div>;
}
function App() {
  return <Carte titre="Accueil" grande><p>Contenu injecté depuis App.</p></Carte>;
}',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    59,
    2,
    '<h3>State : la mémoire du composant</h3>
<pre><code>import { useState } from ''react'';
function Compt',
    'Cours détaillé du jour 59, importé depuis Shift180 personnel.',
    '{"html":"<h3>State : la mémoire du composant</h3>\\n<pre><code>import { useState } from ''react'';\\nfunction Compteur() {\\n  const [n, setN] = useState(0);\\n  return &lt;button onClick={() =&gt; setN(n + 1)}&gt;Cliqué {n}×&lt;/button&gt;;\\n}</code></pre>\\n<ul><li><code>useState(0)</code> renvoie un couple [valeur, setterinstanc] destructuré.</li>\\n<li>Setter = file un render. <b> onChange reçoisiValue</b> : setN(n => n + 1) est le SAFE quand n est dans une factory.</li>\\n<li>Les state locaux disparaissent avec le composant : rien ne persiste ici.</li></ul>\\n<div class=\\"keepnote\\">💡 Garde en tête : useState = LE remplacement des <code>variables du composant vanilla</code>. Deux updates sans les batchers = re-render double ; React compile ça moderne : batch par défaut.</div>","glossary":[],"checklist":[{"position":1,"label":"Une ToDO local (2 items, useState array)","required":true},{"position":2,"label":"Un toggle d''affichage de text (booléen state)","required":true},{"position":3,"label":"Un formulaire contrôlé : state + onChange sync","required":true},{"position":4,"label":"Un state par formulaire avec input + bouton reset","required":true}]}',
    NULL,
    'html',
    'import { useState } from ''react'';
function Compteur() {
  const [n, setN] = useState(0);
  return <button onClick={() => setN(n => n + 1)}>Cliqué {n} fois</button>;
}',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    60,
    2,
    '<h3>Projet J60 : Mini-app React « Tableau d''aimants » v0 (votre 1er composant d''état complet)</h3>
<',
    'Cours détaillé du jour 60, importé depuis Shift180 personnel.',
    '{"html":"<h3>Projet J60 : Mini-app React « Tableau d''aimants » v0 (votre 1er composant d''état complet)</h3>\\n<p>De la vanilla (J51) vers le composant React, en 3 étapes :</p>\\n<ol><li><code>&lt;App&gt;</code> state <code>{ jours: [...nom...] }</code> + rendu <code>Carte jour</code>.</li>\\n<li><code>Cocher(n)</code> : state immuable (<code>.map((j, i) =&gt; i === n ? { ...j, fait: true } : j</code>), jamais push direct.</li>\\n<li>Barre de progression : derive d''état (<code>jours.filter(j =&gt; j.fait).length</code> calculé au render — jamais manual sync !).</li></ol>\\n<h3>Ce que ce TP fait travailler</h3>\\n<ul><li>L''immuabilité (J36 : spread ne mute pas) — là donner d''OR React.</li>\\n<li>Derivatives state = moins de state à maintenir (principe LEAR)</li>\\n<li>Composition complète (Tableau → Carte → Badge)</li></ul>\\n<div class=\\"keepnote\\">🎉 J60 · 33 % du parcours. Tu es passer de « scripteur de page » à « constructeur d''app composants ». Les jours 61–90 font Reactogenic (hooks, routing…) — le même disc plus industrialisé. Congratulation sur ton mois : prenez une vrai pause, pose ton aimant, ouvre demain nouveau chapitre.</div>","glossary":[],"checklist":[{"position":1,"label":"Liste de 5 jours faites à cocher (check = immuable spread)","required":true},{"position":2,"label":"Barre % dérivée du state (aucun compteur séparé)","required":true},{"position":3,"label":"Un composant Carte réutilisé (props + état partagé parent)","required":true},{"position":4,"label":"Bilan J1–60 : 3 acquis / 3 projets à relire — notes console","required":true}]}',
    NULL,
    'html',
    'import { useState } from ''react'';
function App() {
  const [jours, setJours] = useState([
    { n: 1, titre: ''HTML'', fait: true },
    { n: 2, titre: ''CSS'', fait: false },
    { n: 3, titre: ''JS'', fait: false }
  ]);
  // TODO : cocher(n) immuable + barre % dérivée
}',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    61,
    3,
    'Leçon 61',
    'Cours du jour 61 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 61</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 61</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 61</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 61
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    62,
    3,
    'Leçon 62',
    'Cours du jour 62 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 62</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 62</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 62</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 62
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    63,
    3,
    'Leçon 63',
    'Cours du jour 63 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 63</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 63</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 63</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 63
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    64,
    3,
    'Leçon 64',
    'Cours du jour 64 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 64</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 64</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 64</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 64
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    65,
    3,
    'Leçon 65',
    'Cours du jour 65 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 65</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 65</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 65</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 65
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    66,
    3,
    'Leçon 66',
    'Cours du jour 66 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 66</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 66</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 66</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 66
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    67,
    3,
    'Leçon 67',
    'Cours du jour 67 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 67</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 67</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 67</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 67
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    68,
    3,
    'Leçon 68',
    'Cours du jour 68 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 68</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 68</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 68</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 68
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    69,
    3,
    'Leçon 69',
    'Cours du jour 69 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 69</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 69</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 69</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 69
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    70,
    3,
    'Leçon 70',
    'Cours du jour 70 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 70</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 70</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 70</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 70
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    71,
    3,
    'Leçon 71',
    'Cours du jour 71 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 71</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 71</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 71</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 71
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    72,
    3,
    'Leçon 72',
    'Cours du jour 72 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 72</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 72</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 72</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 72
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    73,
    3,
    'Leçon 73',
    'Cours du jour 73 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 73</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 73</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 73</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 73
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    74,
    3,
    'Leçon 74',
    'Cours du jour 74 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 74</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 74</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 74</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 74
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    75,
    3,
    'Leçon 75',
    'Cours du jour 75 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 75</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 75</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 75</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 75
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    76,
    3,
    'Leçon 76',
    'Cours du jour 76 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 76</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 76</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 76</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 76
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    77,
    3,
    'Leçon 77',
    'Cours du jour 77 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 77</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 77</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 77</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 77
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    78,
    3,
    'Leçon 78',
    'Cours du jour 78 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 78</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 78</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 78</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 78
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    79,
    3,
    'Leçon 79',
    'Cours du jour 79 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 79</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 79</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 79</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 79
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    80,
    3,
    'Leçon 80',
    'Cours du jour 80 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 80</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 80</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 80</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 80
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    81,
    3,
    'Leçon 81',
    'Cours du jour 81 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 81</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 81</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 81</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 81
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    82,
    3,
    'Leçon 82',
    'Cours du jour 82 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 82</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 82</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 82</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 82
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    83,
    3,
    'Leçon 83',
    'Cours du jour 83 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 83</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 83</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 83</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 83
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    84,
    3,
    'Leçon 84',
    'Cours du jour 84 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 84</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 84</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 84</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 84
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    85,
    3,
    'Leçon 85',
    'Cours du jour 85 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 85</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 85</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 85</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 85
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    86,
    3,
    'Leçon 86',
    'Cours du jour 86 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 86</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 86</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 86</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 86
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    87,
    3,
    'Leçon 87',
    'Cours du jour 87 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 87</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 87</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 87</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 87
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    88,
    3,
    'Leçon 88',
    'Cours du jour 88 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 88</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 88</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 88</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 88
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    89,
    3,
    'Leçon 89',
    'Cours du jour 89 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 89</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 89</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 89</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 89
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    90,
    3,
    'Leçon 90',
    'Cours du jour 90 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 90</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 90</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 90</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 90
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    91,
    4,
    'Leçon 91',
    'Cours du jour 91 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 91</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 91</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 91</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 91
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    92,
    4,
    'Leçon 92',
    'Cours du jour 92 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 92</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 92</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 92</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 92
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    93,
    4,
    'Leçon 93',
    'Cours du jour 93 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 93</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 93</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 93</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 93
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    94,
    4,
    'Leçon 94',
    'Cours du jour 94 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 94</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 94</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 94</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 94
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    95,
    4,
    'Leçon 95',
    'Cours du jour 95 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 95</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 95</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 95</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 95
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    96,
    4,
    'Leçon 96',
    'Cours du jour 96 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 96</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 96</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 96</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 96
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    97,
    4,
    'Leçon 97',
    'Cours du jour 97 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 97</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 97</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 97</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 97
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    98,
    4,
    'Leçon 98',
    'Cours du jour 98 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 98</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 98</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 98</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 98
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    99,
    4,
    'Leçon 99',
    'Cours du jour 99 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 99</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 99</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 99</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 99
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    100,
    4,
    'Leçon 100',
    'Cours du jour 100 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 100</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 100</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 100</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 100
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    101,
    4,
    'Leçon 101',
    'Cours du jour 101 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 101</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 101</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 101</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 101
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    102,
    4,
    'Leçon 102',
    'Cours du jour 102 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 102</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 102</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 102</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 102
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    103,
    4,
    'Leçon 103',
    'Cours du jour 103 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 103</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 103</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 103</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 103
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    104,
    4,
    'Leçon 104',
    'Cours du jour 104 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 104</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 104</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 104</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 104
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    105,
    4,
    'Leçon 105',
    'Cours du jour 105 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 105</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 105</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 105</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 105
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    106,
    4,
    'Leçon 106',
    'Cours du jour 106 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 106</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 106</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 106</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 106
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    107,
    4,
    'Leçon 107',
    'Cours du jour 107 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 107</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 107</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 107</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 107
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    108,
    4,
    'Leçon 108',
    'Cours du jour 108 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 108</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 108</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 108</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 108
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    109,
    4,
    'Leçon 109',
    'Cours du jour 109 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 109</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 109</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 109</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 109
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    110,
    4,
    'Leçon 110',
    'Cours du jour 110 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 110</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 110</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 110</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 110
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    111,
    4,
    'Leçon 111',
    'Cours du jour 111 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 111</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 111</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 111</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 111
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    112,
    4,
    'Leçon 112',
    'Cours du jour 112 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 112</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 112</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 112</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 112
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    113,
    4,
    'Leçon 113',
    'Cours du jour 113 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 113</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 113</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 113</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 113
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    114,
    4,
    'Leçon 114',
    'Cours du jour 114 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 114</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 114</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 114</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 114
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    115,
    4,
    'Leçon 115',
    'Cours du jour 115 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 115</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 115</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 115</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 115
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    116,
    4,
    'Leçon 116',
    'Cours du jour 116 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 116</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 116</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 116</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 116
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    117,
    4,
    'Leçon 117',
    'Cours du jour 117 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 117</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 117</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 117</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 117
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    118,
    4,
    'Leçon 118',
    'Cours du jour 118 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 118</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 118</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 118</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 118
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    119,
    4,
    'Leçon 119',
    'Cours du jour 119 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 119</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 119</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 119</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 119
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    120,
    4,
    'Leçon 120',
    'Cours du jour 120 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 120</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 120</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 120</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 120
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    121,
    5,
    'Leçon 121',
    'Cours du jour 121 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 121</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 121</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 121</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 121
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    122,
    5,
    'Leçon 122',
    'Cours du jour 122 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 122</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 122</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 122</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 122
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    123,
    5,
    'Leçon 123',
    'Cours du jour 123 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 123</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 123</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 123</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 123
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    124,
    5,
    'Leçon 124',
    'Cours du jour 124 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 124</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 124</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 124</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 124
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    125,
    5,
    'Leçon 125',
    'Cours du jour 125 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 125</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 125</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 125</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 125
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    126,
    5,
    'Leçon 126',
    'Cours du jour 126 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 126</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 126</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 126</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 126
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    127,
    5,
    'Leçon 127',
    'Cours du jour 127 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 127</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 127</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 127</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 127
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    128,
    5,
    'Leçon 128',
    'Cours du jour 128 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 128</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 128</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 128</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 128
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    129,
    5,
    'Leçon 129',
    'Cours du jour 129 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 129</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 129</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 129</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 129
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    130,
    5,
    'Leçon 130',
    'Cours du jour 130 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 130</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 130</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 130</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 130
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    131,
    5,
    'Leçon 131',
    'Cours du jour 131 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 131</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 131</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 131</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 131
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    132,
    5,
    'Leçon 132',
    'Cours du jour 132 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 132</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 132</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 132</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 132
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    133,
    5,
    'Leçon 133',
    'Cours du jour 133 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 133</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 133</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 133</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 133
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    134,
    5,
    'Leçon 134',
    'Cours du jour 134 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 134</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 134</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 134</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 134
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    135,
    5,
    'Leçon 135',
    'Cours du jour 135 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 135</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 135</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 135</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 135
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    136,
    5,
    'Leçon 136',
    'Cours du jour 136 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 136</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 136</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 136</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 136
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    137,
    5,
    'Leçon 137',
    'Cours du jour 137 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 137</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 137</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 137</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 137
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    138,
    5,
    'Leçon 138',
    'Cours du jour 138 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 138</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 138</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 138</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 138
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    139,
    5,
    'Leçon 139',
    'Cours du jour 139 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 139</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 139</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 139</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 139
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    140,
    5,
    'Leçon 140',
    'Cours du jour 140 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 140</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 140</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 140</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 140
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    141,
    5,
    'Leçon 141',
    'Cours du jour 141 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 141</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 141</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 141</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 141
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    142,
    5,
    'Leçon 142',
    'Cours du jour 142 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 142</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 142</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 142</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 142
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    143,
    5,
    'Leçon 143',
    'Cours du jour 143 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 143</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 143</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 143</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 143
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    144,
    5,
    'Leçon 144',
    'Cours du jour 144 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 144</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 144</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 144</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 144
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    145,
    5,
    'Leçon 145',
    'Cours du jour 145 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 145</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 145</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 145</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 145
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    146,
    5,
    'Leçon 146',
    'Cours du jour 146 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 146</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 146</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 146</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 146
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    147,
    5,
    'Leçon 147',
    'Cours du jour 147 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 147</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 147</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 147</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 147
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    148,
    5,
    'Leçon 148',
    'Cours du jour 148 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 148</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 148</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 148</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 148
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    149,
    5,
    'Leçon 149',
    'Cours du jour 149 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 149</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 149</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 149</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 149
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    150,
    5,
    'Leçon 150',
    'Cours du jour 150 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 150</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 150</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 150</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 150
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    151,
    6,
    'Leçon 151',
    'Cours du jour 151 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 151</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 151</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 151</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 151
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    152,
    6,
    'Leçon 152',
    'Cours du jour 152 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 152</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 152</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 152</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 152
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    153,
    6,
    'Leçon 153',
    'Cours du jour 153 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 153</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 153</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 153</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 153
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    154,
    6,
    'Leçon 154',
    'Cours du jour 154 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 154</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 154</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 154</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 154
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    155,
    6,
    'Leçon 155',
    'Cours du jour 155 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 155</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 155</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 155</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 155
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    156,
    6,
    'Leçon 156',
    'Cours du jour 156 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 156</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 156</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 156</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 156
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    157,
    6,
    'Leçon 157',
    'Cours du jour 157 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 157</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 157</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 157</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 157
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    158,
    6,
    'Leçon 158',
    'Cours du jour 158 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 158</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 158</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 158</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 158
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    159,
    6,
    'Leçon 159',
    'Cours du jour 159 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 159</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 159</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 159</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 159
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    160,
    6,
    'Leçon 160',
    'Cours du jour 160 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 160</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 160</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 160</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 160
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    161,
    6,
    'Leçon 161',
    'Cours du jour 161 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 161</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 161</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 161</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 161
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    162,
    6,
    'Leçon 162',
    'Cours du jour 162 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 162</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 162</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 162</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 162
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    163,
    6,
    'Leçon 163',
    'Cours du jour 163 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 163</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 163</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 163</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 163
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    164,
    6,
    'Leçon 164',
    'Cours du jour 164 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 164</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 164</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 164</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 164
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    165,
    6,
    'Leçon 165',
    'Cours du jour 165 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 165</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 165</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 165</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 165
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    166,
    6,
    'Leçon 166',
    'Cours du jour 166 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 166</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 166</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 166</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 166
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    167,
    6,
    'Leçon 167',
    'Cours du jour 167 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 167</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 167</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 167</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 167
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    168,
    6,
    'Leçon 168',
    'Cours du jour 168 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 168</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 168</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 168</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 168
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    169,
    6,
    'Leçon 169',
    'Cours du jour 169 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 169</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 169</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 169</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 169
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    170,
    6,
    'Leçon 170',
    'Cours du jour 170 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 170</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 170</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 170</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 170
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    171,
    6,
    'Leçon 171',
    'Cours du jour 171 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 171</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 171</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 171</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 171
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    172,
    6,
    'Leçon 172',
    'Cours du jour 172 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 172</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 172</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 172</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 172
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    173,
    6,
    'Leçon 173',
    'Cours du jour 173 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 173</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 173</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 173</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 173
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    174,
    6,
    'Leçon 174',
    'Cours du jour 174 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 174</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 174</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 174</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 174
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    175,
    6,
    'Leçon 175',
    'Cours du jour 175 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 175</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 175</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 175</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 175
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    176,
    6,
    'Leçon 176',
    'Cours du jour 176 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 176</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 176</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 176</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 176
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    177,
    6,
    'Leçon 177',
    'Cours du jour 177 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 177</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 177</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 177</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 177
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    178,
    6,
    'Leçon 178',
    'Cours du jour 178 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 178</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 178</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 178</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 178
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    179,
    6,
    'Leçon 179',
    'Cours du jour 179 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 179</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 179</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 179</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 179
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    180,
    6,
    'Leçon 180',
    'Cours du jour 180 — canevas académique (définition → mécanisme → pratique → vérification).',
    '{"html":"<div class=\\"keepnote\\">📌 Sujet du jour : <b>Leçon 180</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>\\n<h3>1. Découvrir — la définition à posséder (25 min)</h3>\\n<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>\\n<ul>\\n<li><b>Définition.</b> Qu''est-ce que <code>Leçon 180</code>, en deux phrases, avec les mots du domaine ?</li>\\n<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d''exécution.</li>\\n<li><b>Limites.</b> Dans quels cas ne PAS l''utiliser, et quelles erreurs classiques l''accompagnent.</li>\\n</ul>\\n<h3>2. Faire — 3 exemples croissants (40 min)</h3>\\n<ol>\\n<li><b>Trivial</b> : l''exemple minimum qui démontre le mécanisme.</li>\\n<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>\\n<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>\\n</ol>\\n<h3>3. Consolider — la vérification (25 min)</h3>\\n<ul>\\n<li><b>Jeu de questions</b> : quand utiliser <code>Leçon 180</code>, quand s''en abstenir, quel piège éviter ?</li>\\n<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>\\n<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>\\n</ul>\\n<h3>4. Pratique selon le jour</h3>\\n<ul>\\n<li><b>Frontend</b> : fais-le dans l''éditeur ci-dessous, aperçu à l''appui.</li>\\n<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>\\n<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>\\n</ul>\\n<p><small style=\\"color:var(--muted)\\">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>\\n<div class=\\"keepnote\\">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>","glossary":[],"checklist":[{"position":1,"label":"Écrire la définition + le mécanisme + 1 limite, avec tes mots","required":true},{"position":2,"label":"Écrire 3 exemples personnels croissants sur le sujet","required":true},{"position":3,"label":"Casser un exemple volontairement et lire l''erreur","required":true},{"position":4,"label":"Résumer la notion en 5 phrases, à voix haute","required":true},{"position":5,"label":"Consigner une source sérieuse (doc officielle) DANS les notes du jour","required":true}]}',
    NULL,
    'html',
    '// Espace d''essai — Leçon 180
console.log("Nouveau départ !");

// Décris ce que tu apprends aujourd''hui :',
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;

-- 2.5. Insérer dans l'index privé des jours (cascade supprimé par le DELETE ci-dessus)

  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 1, 1
  FROM public.learning_days
  WHERE day_number = 1;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 2, 1
  FROM public.learning_days
  WHERE day_number = 2;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 3, 1
  FROM public.learning_days
  WHERE day_number = 3;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 4, 1
  FROM public.learning_days
  WHERE day_number = 4;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 5, 1
  FROM public.learning_days
  WHERE day_number = 5;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 6, 1
  FROM public.learning_days
  WHERE day_number = 6;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 7, 1
  FROM public.learning_days
  WHERE day_number = 7;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 8, 1
  FROM public.learning_days
  WHERE day_number = 8;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 9, 1
  FROM public.learning_days
  WHERE day_number = 9;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 10, 1
  FROM public.learning_days
  WHERE day_number = 10;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 11, 1
  FROM public.learning_days
  WHERE day_number = 11;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 12, 1
  FROM public.learning_days
  WHERE day_number = 12;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 13, 1
  FROM public.learning_days
  WHERE day_number = 13;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 14, 1
  FROM public.learning_days
  WHERE day_number = 14;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 15, 1
  FROM public.learning_days
  WHERE day_number = 15;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 16, 1
  FROM public.learning_days
  WHERE day_number = 16;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 17, 1
  FROM public.learning_days
  WHERE day_number = 17;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 18, 1
  FROM public.learning_days
  WHERE day_number = 18;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 19, 1
  FROM public.learning_days
  WHERE day_number = 19;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 20, 1
  FROM public.learning_days
  WHERE day_number = 20;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 21, 1
  FROM public.learning_days
  WHERE day_number = 21;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 22, 1
  FROM public.learning_days
  WHERE day_number = 22;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 23, 1
  FROM public.learning_days
  WHERE day_number = 23;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 24, 1
  FROM public.learning_days
  WHERE day_number = 24;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 25, 1
  FROM public.learning_days
  WHERE day_number = 25;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 26, 1
  FROM public.learning_days
  WHERE day_number = 26;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 27, 1
  FROM public.learning_days
  WHERE day_number = 27;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 28, 1
  FROM public.learning_days
  WHERE day_number = 28;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 29, 1
  FROM public.learning_days
  WHERE day_number = 29;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 30, 1
  FROM public.learning_days
  WHERE day_number = 30;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 31, 2
  FROM public.learning_days
  WHERE day_number = 31;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 32, 2
  FROM public.learning_days
  WHERE day_number = 32;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 33, 2
  FROM public.learning_days
  WHERE day_number = 33;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 34, 2
  FROM public.learning_days
  WHERE day_number = 34;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 35, 2
  FROM public.learning_days
  WHERE day_number = 35;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 36, 2
  FROM public.learning_days
  WHERE day_number = 36;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 37, 2
  FROM public.learning_days
  WHERE day_number = 37;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 38, 2
  FROM public.learning_days
  WHERE day_number = 38;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 39, 2
  FROM public.learning_days
  WHERE day_number = 39;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 40, 2
  FROM public.learning_days
  WHERE day_number = 40;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 41, 2
  FROM public.learning_days
  WHERE day_number = 41;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 42, 2
  FROM public.learning_days
  WHERE day_number = 42;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 43, 2
  FROM public.learning_days
  WHERE day_number = 43;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 44, 2
  FROM public.learning_days
  WHERE day_number = 44;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 45, 2
  FROM public.learning_days
  WHERE day_number = 45;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 46, 2
  FROM public.learning_days
  WHERE day_number = 46;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 47, 2
  FROM public.learning_days
  WHERE day_number = 47;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 48, 2
  FROM public.learning_days
  WHERE day_number = 48;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 49, 2
  FROM public.learning_days
  WHERE day_number = 49;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 50, 2
  FROM public.learning_days
  WHERE day_number = 50;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 51, 2
  FROM public.learning_days
  WHERE day_number = 51;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 52, 2
  FROM public.learning_days
  WHERE day_number = 52;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 53, 2
  FROM public.learning_days
  WHERE day_number = 53;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 54, 2
  FROM public.learning_days
  WHERE day_number = 54;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 55, 2
  FROM public.learning_days
  WHERE day_number = 55;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 56, 2
  FROM public.learning_days
  WHERE day_number = 56;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 57, 2
  FROM public.learning_days
  WHERE day_number = 57;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 58, 2
  FROM public.learning_days
  WHERE day_number = 58;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 59, 2
  FROM public.learning_days
  WHERE day_number = 59;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 60, 2
  FROM public.learning_days
  WHERE day_number = 60;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 61, 3
  FROM public.learning_days
  WHERE day_number = 61;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 62, 3
  FROM public.learning_days
  WHERE day_number = 62;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 63, 3
  FROM public.learning_days
  WHERE day_number = 63;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 64, 3
  FROM public.learning_days
  WHERE day_number = 64;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 65, 3
  FROM public.learning_days
  WHERE day_number = 65;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 66, 3
  FROM public.learning_days
  WHERE day_number = 66;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 67, 3
  FROM public.learning_days
  WHERE day_number = 67;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 68, 3
  FROM public.learning_days
  WHERE day_number = 68;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 69, 3
  FROM public.learning_days
  WHERE day_number = 69;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 70, 3
  FROM public.learning_days
  WHERE day_number = 70;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 71, 3
  FROM public.learning_days
  WHERE day_number = 71;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 72, 3
  FROM public.learning_days
  WHERE day_number = 72;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 73, 3
  FROM public.learning_days
  WHERE day_number = 73;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 74, 3
  FROM public.learning_days
  WHERE day_number = 74;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 75, 3
  FROM public.learning_days
  WHERE day_number = 75;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 76, 3
  FROM public.learning_days
  WHERE day_number = 76;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 77, 3
  FROM public.learning_days
  WHERE day_number = 77;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 78, 3
  FROM public.learning_days
  WHERE day_number = 78;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 79, 3
  FROM public.learning_days
  WHERE day_number = 79;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 80, 3
  FROM public.learning_days
  WHERE day_number = 80;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 81, 3
  FROM public.learning_days
  WHERE day_number = 81;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 82, 3
  FROM public.learning_days
  WHERE day_number = 82;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 83, 3
  FROM public.learning_days
  WHERE day_number = 83;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 84, 3
  FROM public.learning_days
  WHERE day_number = 84;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 85, 3
  FROM public.learning_days
  WHERE day_number = 85;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 86, 3
  FROM public.learning_days
  WHERE day_number = 86;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 87, 3
  FROM public.learning_days
  WHERE day_number = 87;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 88, 3
  FROM public.learning_days
  WHERE day_number = 88;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 89, 3
  FROM public.learning_days
  WHERE day_number = 89;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 90, 3
  FROM public.learning_days
  WHERE day_number = 90;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 91, 4
  FROM public.learning_days
  WHERE day_number = 91;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 92, 4
  FROM public.learning_days
  WHERE day_number = 92;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 93, 4
  FROM public.learning_days
  WHERE day_number = 93;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 94, 4
  FROM public.learning_days
  WHERE day_number = 94;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 95, 4
  FROM public.learning_days
  WHERE day_number = 95;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 96, 4
  FROM public.learning_days
  WHERE day_number = 96;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 97, 4
  FROM public.learning_days
  WHERE day_number = 97;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 98, 4
  FROM public.learning_days
  WHERE day_number = 98;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 99, 4
  FROM public.learning_days
  WHERE day_number = 99;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 100, 4
  FROM public.learning_days
  WHERE day_number = 100;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 101, 4
  FROM public.learning_days
  WHERE day_number = 101;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 102, 4
  FROM public.learning_days
  WHERE day_number = 102;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 103, 4
  FROM public.learning_days
  WHERE day_number = 103;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 104, 4
  FROM public.learning_days
  WHERE day_number = 104;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 105, 4
  FROM public.learning_days
  WHERE day_number = 105;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 106, 4
  FROM public.learning_days
  WHERE day_number = 106;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 107, 4
  FROM public.learning_days
  WHERE day_number = 107;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 108, 4
  FROM public.learning_days
  WHERE day_number = 108;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 109, 4
  FROM public.learning_days
  WHERE day_number = 109;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 110, 4
  FROM public.learning_days
  WHERE day_number = 110;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 111, 4
  FROM public.learning_days
  WHERE day_number = 111;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 112, 4
  FROM public.learning_days
  WHERE day_number = 112;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 113, 4
  FROM public.learning_days
  WHERE day_number = 113;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 114, 4
  FROM public.learning_days
  WHERE day_number = 114;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 115, 4
  FROM public.learning_days
  WHERE day_number = 115;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 116, 4
  FROM public.learning_days
  WHERE day_number = 116;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 117, 4
  FROM public.learning_days
  WHERE day_number = 117;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 118, 4
  FROM public.learning_days
  WHERE day_number = 118;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 119, 4
  FROM public.learning_days
  WHERE day_number = 119;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 120, 4
  FROM public.learning_days
  WHERE day_number = 120;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 121, 5
  FROM public.learning_days
  WHERE day_number = 121;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 122, 5
  FROM public.learning_days
  WHERE day_number = 122;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 123, 5
  FROM public.learning_days
  WHERE day_number = 123;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 124, 5
  FROM public.learning_days
  WHERE day_number = 124;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 125, 5
  FROM public.learning_days
  WHERE day_number = 125;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 126, 5
  FROM public.learning_days
  WHERE day_number = 126;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 127, 5
  FROM public.learning_days
  WHERE day_number = 127;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 128, 5
  FROM public.learning_days
  WHERE day_number = 128;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 129, 5
  FROM public.learning_days
  WHERE day_number = 129;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 130, 5
  FROM public.learning_days
  WHERE day_number = 130;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 131, 5
  FROM public.learning_days
  WHERE day_number = 131;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 132, 5
  FROM public.learning_days
  WHERE day_number = 132;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 133, 5
  FROM public.learning_days
  WHERE day_number = 133;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 134, 5
  FROM public.learning_days
  WHERE day_number = 134;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 135, 5
  FROM public.learning_days
  WHERE day_number = 135;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 136, 5
  FROM public.learning_days
  WHERE day_number = 136;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 137, 5
  FROM public.learning_days
  WHERE day_number = 137;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 138, 5
  FROM public.learning_days
  WHERE day_number = 138;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 139, 5
  FROM public.learning_days
  WHERE day_number = 139;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 140, 5
  FROM public.learning_days
  WHERE day_number = 140;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 141, 5
  FROM public.learning_days
  WHERE day_number = 141;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 142, 5
  FROM public.learning_days
  WHERE day_number = 142;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 143, 5
  FROM public.learning_days
  WHERE day_number = 143;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 144, 5
  FROM public.learning_days
  WHERE day_number = 144;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 145, 5
  FROM public.learning_days
  WHERE day_number = 145;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 146, 5
  FROM public.learning_days
  WHERE day_number = 146;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 147, 5
  FROM public.learning_days
  WHERE day_number = 147;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 148, 5
  FROM public.learning_days
  WHERE day_number = 148;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 149, 5
  FROM public.learning_days
  WHERE day_number = 149;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 150, 5
  FROM public.learning_days
  WHERE day_number = 150;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 151, 6
  FROM public.learning_days
  WHERE day_number = 151;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 152, 6
  FROM public.learning_days
  WHERE day_number = 152;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 153, 6
  FROM public.learning_days
  WHERE day_number = 153;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 154, 6
  FROM public.learning_days
  WHERE day_number = 154;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 155, 6
  FROM public.learning_days
  WHERE day_number = 155;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 156, 6
  FROM public.learning_days
  WHERE day_number = 156;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 157, 6
  FROM public.learning_days
  WHERE day_number = 157;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 158, 6
  FROM public.learning_days
  WHERE day_number = 158;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 159, 6
  FROM public.learning_days
  WHERE day_number = 159;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 160, 6
  FROM public.learning_days
  WHERE day_number = 160;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 161, 6
  FROM public.learning_days
  WHERE day_number = 161;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 162, 6
  FROM public.learning_days
  WHERE day_number = 162;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 163, 6
  FROM public.learning_days
  WHERE day_number = 163;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 164, 6
  FROM public.learning_days
  WHERE day_number = 164;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 165, 6
  FROM public.learning_days
  WHERE day_number = 165;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 166, 6
  FROM public.learning_days
  WHERE day_number = 166;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 167, 6
  FROM public.learning_days
  WHERE day_number = 167;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 168, 6
  FROM public.learning_days
  WHERE day_number = 168;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 169, 6
  FROM public.learning_days
  WHERE day_number = 169;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 170, 6
  FROM public.learning_days
  WHERE day_number = 170;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 171, 6
  FROM public.learning_days
  WHERE day_number = 171;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 172, 6
  FROM public.learning_days
  WHERE day_number = 172;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 173, 6
  FROM public.learning_days
  WHERE day_number = 173;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 174, 6
  FROM public.learning_days
  WHERE day_number = 174;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 175, 6
  FROM public.learning_days
  WHERE day_number = 175;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 176, 6
  FROM public.learning_days
  WHERE day_number = 176;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 177, 6
  FROM public.learning_days
  WHERE day_number = 177;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 178, 6
  FROM public.learning_days
  WHERE day_number = 178;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 179, 6
  FROM public.learning_days
  WHERE day_number = 179;
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, 180, 6
  FROM public.learning_days
  WHERE day_number = 180;

-- 3. Insérer les items de checklist (liés par day_number)

  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Observer les requêtes d''un vrai site avec F12 → Réseau : nommer 3 requêtes et leurs statuts', true
  FROM public.learning_days
  WHERE day_number = 1;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Expliquer client / serveur / DNS / statut HTTP avec tes mots, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 1;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Modifier le starter (texte + bouton) puis Exécuter : lire la console', true
  FROM public.learning_days
  WHERE day_number = 1;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Écrire 3 exemples d''erreur : 404 (page inexistante), 500 (serveur), une faute de frappe dans l''URL', true
  FROM public.learning_days
  WHERE day_number = 1;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Sur un PC : ouvre le site <b>mdn.dev</b> dans Chrome, presse <b>F12</b> (voir la figure), ouvre l''onglet <b>Réseau</b>, recharge la page (F5).', true
  FROM public.learning_days
  WHERE day_number = 1;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 6, 'Repère 3 requêtes : leur <b>nom</b> (fichier demandé) et leur <b>statut</b> (200, 301, 404…). Note-les, c''est ce que tu reporteras plus bas.', true
  FROM public.learning_days
  WHERE day_number = 1;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 7, 'Ouvre l''onglet <b>Console</b> et tape <code>1+1</code> puis Entrée : la console calcule — c''est ton laboratoire JS.', true
  FROM public.learning_days
  WHERE day_number = 1;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire de mémoire une page complète (DOCTYPE → /html), sans copier', true
  FROM public.learning_days
  WHERE day_number = 2;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Créer une erreur d''imbrication volontaire (balises croisées), observer, corriger', true
  FROM public.learning_days
  WHERE day_number = 2;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Distinguer dans ta page une balise simple et une balise double : commenter', true
  FROM public.learning_days
  WHERE day_number = 2;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Ajouter un commentaire multi-lignes « propre » (sans double tiret, sans secret)', true
  FROM public.learning_days
  WHERE day_number = 2;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Passer la page au validateur W3C : atteindre zéro erreur', true
  FROM public.learning_days
  WHERE day_number = 2;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire une page de vraie recette (3 niveaux de titres, 2 listes)', true
  FROM public.learning_days
  WHERE day_number = 3;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Utiliser strong, em, s et sup/sub dans le contexte sémantique juste', true
  FROM public.learning_days
  WHERE day_number = 3;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Imbriquer une liste dans une liste (entrées/plats)', true
  FROM public.learning_days
  WHERE day_number = 3;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Un &lt;br&gt; dans un paragraphe légitime (adresse) et pas ailleurs', true
  FROM public.learning_days
  WHERE day_number = 3;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Changer visuellement un &lt;h6&gt; en « gros et rouge » en CSS, puis expliquer pourquoi c''est une mauvaise pratique', true
  FROM public.learning_days
  WHERE day_number = 3;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Un lien externe target="_blank" + rel="noopener" + attribut title', true
  FROM public.learning_days
  WHERE day_number = 4;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Un lien interne vers une ancre de la même page (id + href="#…")', true
  FROM public.learning_days
  WHERE day_number = 4;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Un mailto: vers ton adresse réelle', true
  FROM public.learning_days
  WHERE day_number = 4;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Une image avec alt obligatoire + width/height + loading="lazy"', true
  FROM public.learning_days
  WHERE day_number = 4;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, '(Avancé) une map/area rect + circle avec 2 destinations', true
  FROM public.learning_days
  WHERE day_number = 4;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 6, 'Sur PC : F12 → Éléments. Repère avec l''icône de sélection (flèche) une image d''un site : lis ses attributs <b>src</b> et <b>alt</b>.', true
  FROM public.learning_days
  WHERE day_number = 4;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 7, 'Colle dans ton éditeur un <code>&lt;img usemap&gt;</code> avec une <code>&lt;map&gt;</code> 2 zones (rect + circle) sur une image de ton choix, puis ouvre le fichier : passe la souris sur chaque zone.', true
  FROM public.learning_days
  WHERE day_number = 4;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 8, 'Vérifie au validateur W3C que ton document reste à zéro erreur avec map/area.', true
  FROM public.learning_days
  WHERE day_number = 4;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Un tableau à 2 colonnes avec thead / tbody / th scope', true
  FROM public.learning_days
  WHERE day_number = 5;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Un formulaire : nom (required), email type=email, sélecteur pays', true
  FROM public.learning_days
  WHERE day_number = 5;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Lier chaque input à son label (for ↔ id)', true
  FROM public.learning_days
  WHERE day_number = 5;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Tester la validation native : soumettre un email invalide et lire le message', true
  FROM public.learning_days
  WHERE day_number = 5;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Bloquer un input pattern (ex : ^[0-9]{3}$) et expliquer le message d''erreur', true
  FROM public.learning_days
  WHERE day_number = 5;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Reconstruire le squelette : header &gt; nav, main &gt; article/aside, footer', true
  FROM public.learning_days
  WHERE day_number = 6;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire en commentaire un cas où un div est légitime (et pourquoi)', true
  FROM public.learning_days
  WHERE day_number = 6;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Titrer chaque section : ajouter h2 sous peine de hiérarchie floue', true
  FROM public.learning_days
  WHERE day_number = 6;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Vérifier : un seul main, chaque section titrée', true
  FROM public.learning_days
  WHERE day_number = 6;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire d''abord l''analyse (3 questions) en commentaire, PUIS coder', true
  FROM public.learning_days
  WHERE day_number = 7;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Compléter le squelette en une page de profil complète', true
  FROM public.learning_days
  WHERE day_number = 7;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Ancres internes (Bio/Compétences/Contact) qui fonctionnent au clic', true
  FROM public.learning_days
  WHERE day_number = 7;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Formulaire complet avec labels liés, name, type=email, required', true
  FROM public.learning_days
  WHERE day_number = 7;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Auto-évaluation sur grille /10 : écrire ta note dans un commentaire', true
  FROM public.learning_days
  WHERE day_number = 7;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Créer une règle p + une classe + un id ; observer la cascade', true
  FROM public.learning_days
  WHERE day_number = 8;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Réécrire TOUTES les règles via des .classes (plus d''id en CSS)', true
  FROM public.learning_days
  WHERE day_number = 8;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Utiliser a:hover pour changer la couleur des liens', true
  FROM public.learning_days
  WHERE day_number = 8;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Déplacer le CSS dans &lt;link rel="stylesheet"&gt; : quel lien avec la portée ?', true
  FROM public.learning_days
  WHERE day_number = 8;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Expliquer en 2 lignes pourquoi une classe « gagne » sur une balise', true
  FROM public.learning_days
  WHERE day_number = 8;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Créer 3 couleurs via hsl(), 1 via hex complet, 1 via rgba (transparence)', true
  FROM public.learning_days
  WHERE day_number = 9;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Changer la base rem :root → tout le texte suit : observer', true
  FROM public.learning_days
  WHERE day_number = 9;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Écrire une font-family en vraie pile (3 familles + générique final)', true
  FROM public.learning_days
  WHERE day_number = 9;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Comparer rem vs px sur un zoom navigateur (Ctrl +) : noter la différence', true
  FROM public.learning_days
  WHERE day_number = 9;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Reproduire une carte sans/avec box-sizing : noter la largeur calculée', true
  FROM public.learning_days
  WHERE day_number = 10;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'En F12, lire l''inspecteur box model sur 2 éléments', true
  FROM public.learning_days
  WHERE day_number = 10;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Centrer un bloc via max-width + margin auto', true
  FROM public.learning_days
  WHERE day_number = 10;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Comparer les styles hérités vs recopiés : à quoi ça sert ?', true
  FROM public.learning_days
  WHERE day_number = 10;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Sur PC avec F12 : ouvre l''onglet <b>Éléments</b>, clique sur une <code>&lt;div&gt;</code> de ta page.', true
  FROM public.learning_days
  WHERE day_number = 10;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 6, 'Dans l''onglet <b>Computed</b> (ou le panneau box model), lis la largeur réelle : vérifie le calcul 300 + (20×2) + (2×2). Compare aux valeurs écrites dans le CSS.', true
  FROM public.learning_days
  WHERE day_number = 10;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 7, 'Change <code>* { box-sizing }</code> dans l''inspecteur et observe la valeur qui bouge en direct.', true
  FROM public.learning_days
  WHERE day_number = 10;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Un badge absolu sur une carte relative', true
  FROM public.learning_days
  WHERE day_number = 11;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Un fixed : bannière fixe qui reste au scroll', true
  FROM public.learning_days
  WHERE day_number = 11;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'sticky sur un titre de section', true
  FROM public.learning_days
  WHERE day_number = 11;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Comparé : display:none vs visibility:hidden — mesurer la différence', true
  FROM public.learning_days
  WHERE day_number = 11;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Aligner 3 éléments : space-between vs space-around, comparer', true
  FROM public.learning_days
  WHERE day_number = 12;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Centrer parfaitement (horizontal + vertical) une boîte dans son parent', true
  FROM public.learning_days
  WHERE day_number = 12;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Une barre nav : logo à gauche + liens à droite', true
  FROM public.learning_days
  WHERE day_number = 12;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Observer flex:1 : réduire la fenêtre, les enfants se partagent «Prompt Avec ce qui se répartit»', true
  FROM public.learning_days
  WHERE day_number = 12;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Grille 3 colonnes : 1fr 2fr 1fr, header plein sur la rangée 1', true
  FROM public.learning_days
  WHERE day_number = 13;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'auto-fill minmax : élargir la fenêtre et compter les colonnes', true
  FROM public.learning_days
  WHERE day_number = 13;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Une carte qui s''étale sur 2 lignes dans la même grille', true
  FROM public.learning_days
  WHERE day_number = 13;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Décider grid ou flex : écrire le critère en 2 phrases', true
  FROM public.learning_days
  WHERE day_number = 13;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Rétrécir la fenêtre : lister 3 défauts (espaces, colonnes, tailles…)', true
  FROM public.learning_days
  WHERE day_number = 14;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Ajouter une media (min-width) d''enrichissement, sans réécrire tout', true
  FROM public.learning_days
  WHERE day_number = 14;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Appliquer clamp() sur un padding ou la font-size de la racine', true
  FROM public.learning_days
  WHERE day_number = 14;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Comparer le rendu avec/sans meta viewport : noter l''effet', true
  FROM public.learning_days
  WHERE day_number = 14;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Nav qui s''empile sur mobile / à l''horizontal à 768px', true
  FROM public.learning_days
  WHERE day_number = 15;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Chaque lien actif ≥ 44px de haut : vérifie avec la dev tools', true
  FROM public.learning_days
  WHERE day_number = 15;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Une media query prefers-color-scheme inversée sur 3 styles', true
  FROM public.learning_days
  WHERE day_number = 15;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Remplacer 2 breakpoints par du clamp() : quels critères garde-t-on ?', true
  FROM public.learning_days
  WHERE day_number = 15;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Sur PC : presse F12, clique l''icône <b>téléphone/tablette</b> (en haut à gauche des outils, voir figure).', true
  FROM public.learning_days
  WHERE day_number = 15;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 6, 'Déroule la liste des résolutions : teste ta page à <b>390</b> (téléphone), <b>768</b> (tablette), <b>1200</b> (desktop).', true
  FROM public.learning_days
  WHERE day_number = 15;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 7, 'Note 2 défauts qui apparaissent sous 768 : menu écrasé, texte trop long, cible tactile trop petite… Tu les corrigeras en CSS.', true
  FROM public.learning_days
  WHERE day_number = 15;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Un bouton hover avec overshoot cubic-bezier (remarque le rebond)', true
  FROM public.learning_days
  WHERE day_number = 16;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Un keyframes 2 états appliqué à un badge', true
  FROM public.learning_days
  WHERE day_number = 16;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Serre le timing : 150ms vs 500ms — écris la sensation', true
  FROM public.learning_days
  WHERE day_number = 16;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Animer width vs transform : comparer la fluidité en F12 Performance', true
  FROM public.learning_days
  WHERE day_number = 16;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Sur PC : F12 → onglet <b>Performance</b>. Clique le bouton d''enregistrement (●), met ton curseur sur « Survol-moi » 3 secondes, arrête l''enregistrement.', true
  FROM public.learning_days
  WHERE day_number = 16;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 6, 'Repère les barres longues du thread principal : <b>Layout</b> / <b>Recalcul styles</b> = le navigateur recalcule à chaque frame.', true
  FROM public.learning_days
  WHERE day_number = 16;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 7, 'Relance le test en remplaçant `width` par `transform: scaleX()` dans le keyframes : la barre Layout disparaît.', true
  FROM public.learning_days
  WHERE day_number = 16;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la structure sémantique complète reproduite en mémoire', true
  FROM public.learning_days
  WHERE day_number = 17;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Définir :root avec au moins 4 couleurs + 2 tailles extraites', true
  FROM public.learning_days
  WHERE day_number = 17;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Header sticky + cartes hover animées (transform, pas top/width)', true
  FROM public.learning_days
  WHERE day_number = 17;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Comparer ton rendu au site modèle : liste 3 écarts et corrige l''un', true
  FROM public.learning_days
  WHERE day_number = 17;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Choisis un site simple sur PC, presse F12 → onglet <b>Éléments</b> : inspecte la structure (en-tête, héros, cartes).', true
  FROM public.learning_days
  WHERE day_number = 17;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 6, 'F12 → <b>Styles</b> : clique sur les couleurs clés (fond du héros, accent des boutons) puis copie leurs codes hex dans tes variables `--brand`, `--ink`…', true
  FROM public.learning_days
  WHERE day_number = 17;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 7, 'Prends aussi 2 polices : récupère-les via le panneau <b>Computed</b> → font-family.', true
  FROM public.learning_days
  WHERE day_number = 17;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Mode device : corriger 3 défauts par palier (390, 768)', true
  FROM public.learning_days
  WHERE day_number = 18;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Lighthouse : Accessibilité ≥ 90, enregistrer le score', true
  FROM public.learning_days
  WHERE day_number = 18;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Lighthouse : Performance ≥ 80, corriger le top rapport', true
  FROM public.learning_days
  WHERE day_number = 18;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Pousser sur GitHub (commit « clone J18 ») + journal de bord 2 lignes', true
  FROM public.learning_days
  WHERE day_number = 18;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Ouvre ton clone en local (double-clic sur <code>index.html</code>) — ou via un mini-serveur : dans le terminal du dossier, <code>npx serve</code>.', true
  FROM public.learning_days
  WHERE day_number = 18;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 6, 'F12 → mode appareil (figure) : 390, 768, 1200. Note 1 défaut par taille puis corrige le CSS en mobile-first.', true
  FROM public.learning_days
  WHERE day_number = 18;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 7, 'F12 → onglet <b>Lighthouse</b> (si absent : rien à installer, il est dans les outils) → Analyser → note Accessibilité et Performance, corrige le haut des rapports.', true
  FROM public.learning_days
  WHERE day_number = 18;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Initialiser git dans un dossier test (git init + status)', true
  FROM public.learning_days
  WHERE day_number = 19;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Faire un add + commit correctement formulé (impératif, 1 intention)', true
  FROM public.learning_days
  WHERE day_number = 19;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Lire git log --oneline et recopier ton historique ici', true
  FROM public.learning_days
  WHERE day_number = 19;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Écrire les 3 règles de message de commit dans ma tête : test récitation', true
  FROM public.learning_days
  WHERE day_number = 19;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Sur PC : ouvre un <b>terminal</b> (Windows : recherche « PowerShell » ou installe <b>Git Bash</b> ; macOS/Linux : Terminal). Voir la figure.', true
  FROM public.learning_days
  WHERE day_number = 19;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 6, '<code>git --version</code> : si la commande échoue, installe git-scm.com (5 minutes).', true
  FROM public.learning_days
  WHERE day_number = 19;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 7, 'Crée un dossier test : <code>mkdir petit-tests && cd petit-tests && git init</code>, puis <code>echo "v1" &gt; carnet.txt</code>.', true
  FROM public.learning_days
  WHERE day_number = 19;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 8, 'Rejoue le rituel complet : <code>git status → git add .</code> → <code>git commit -m "premier carnet"</code> → <code>git log --oneline</code>, puis modifie le fichier et recommence.', true
  FROM public.learning_days
  WHERE day_number = 19;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 9, 'Recopie dans ta console (ci-dessous) le journal des commandes passées et de ce que tu as vu s''afficher.', true
  FROM public.learning_days
  WHERE day_number = 19;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Créer un repo GitHub + remote + premier push (ssh -T testé)', true
  FROM public.learning_days
  WHERE day_number = 20;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire un README : description, install, usage, licence', true
  FROM public.learning_days
  WHERE day_number = 20;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Écrire un .gitignore complet et vérifier qu''il protège un faux .env', true
  FROM public.learning_days
  WHERE day_number = 20;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Pousser une 2e commit : modifier le README et re-push', true
  FROM public.learning_days
  WHERE day_number = 20;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Crée un compte sur <b>github.com</b> (email + pseudo pro : il restera).', true
  FROM public.learning_days
  WHERE day_number = 20;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 6, 'Génère ta clé SSH : dans le terminal, <code>ssh-keygen -t ed25519 -C "ton@email"</code> (Entrée x3), puis <code>cat ~/.ssh/id_ed25519.pub</code> et copie la ligne entière.', true
  FROM public.learning_days
  WHERE day_number = 20;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 7, 'GitHub → Settings → SSH and GPG keys → <b>New SSH key</b>, colle. Vérifie : <code>ssh -T git@github.com</code> → « Hi &lt;pseudo&gt;! ».', true
  FROM public.learning_days
  WHERE day_number = 20;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 8, 'Crée un repo <code>shift-tests</code> sur github.com (bouton NEW), puis dans le terminal : <code>git remote add origin git@github.com:&lt;pseudo&gt;/shift-tests.git</code> et <code>git push -u origin main</code>.', true
  FROM public.learning_days
  WHERE day_number = 20;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Créer + basculer sur une branche, y committer, fusionner dans main', true
  FROM public.learning_days
  WHERE day_number = 21;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Provoquer un vrai conflit (modifier la même ligne des 2 côtés) et le résoudre', true
  FROM public.learning_days
  WHERE day_number = 21;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'branch --graph (git log --graph --oneline) : recopier ton arbre', true
  FROM public.learning_days
  WHERE day_number = 21;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Écrire merge vs rebase avec tes mots : disparition ? sécurité ?', true
  FROM public.learning_days
  WHERE day_number = 21;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Dans ton dossier test (J19) : <code>git switch -c feature-carnet</code>, modifie <code>carnet.txt</code>, <code>git add . && git commit -m "ajoute ligne 2"</code>', true
  FROM public.learning_days
  WHERE day_number = 21;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 6, 'Crée un vrai conflit : modifie LA MÊME ligne depuis <code>main</code> ET depuis la branche, puis tente le <code>git merge</code>.', true
  FROM public.learning_days
  WHERE day_number = 21;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 7, 'Ouvre <code>carnet.txt</code> : lis les marqueurs `<<<<<<<`, décide, supprime-les, <code>git add . && git commit</code> — premier conflit résolu.', true
  FROM public.learning_days
  WHERE day_number = 21;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Refaire le cycle complet sur un vrai projet (branche → PR → merge)', true
  FROM public.learning_days
  WHERE day_number = 22;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Paramétrer le profil GitHub (bio, photo, pin repos)', true
  FROM public.learning_days
  WHERE day_number = 22;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Construire un profile README (présentation + stack en cours)', true
  FROM public.learning_days
  WHERE day_number = 22;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Réciter le workflow 6 étapes de mémoire, journaliser ici', true
  FROM public.learning_days
  WHERE day_number = 22;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Rejoue le workflow 6 étapes en vrai sur un projet réel (clone de J18 ou autre) : branche → commit → push → Pull Request → merge.', true
  FROM public.learning_days
  WHERE day_number = 22;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 6, 'GitHub → ton profil : photo (silhouette ok), bio 1 ligne, lien de ton site Pages.', true
  FROM public.learning_days
  WHERE day_number = 22;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 7, 'Crée le repo spécial <code>&lt;pseudo&gt;.github.io</code> ou un <code>profile</code> README : il s''affichera sur ta page de profil après push.', true
  FROM public.learning_days
  WHERE day_number = 22;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Créer 2 const et 2 let, prouver la différence avec une erreur intentée', true
  FROM public.learning_days
  WHERE day_number = 23;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Math de base : incrémenter un compteur de 5 en 5 (10 lignes)', true
  FROM public.learning_days
  WHERE day_number = 23;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'console.table sur une vraie liste d''objets', true
  FROM public.learning_days
  WHERE day_number = 23;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Renommer 3 variables mal nommées en camelCase porteur de sens', true
  FROM public.learning_days
  WHERE day_number = 23;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Tester == vs === sur 4 cas (0/false, "", 0)', true
  FROM public.learning_days
  WHERE day_number = 24;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, '% pour pair/impair sur 10 nombres', true
  FROM public.learning_days
  WHERE day_number = 24;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Version ( ?? vs || ) avec 0 et '''' — écrire la différence', true
  FROM public.learning_days
  WHERE day_number = 24;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'typeof sur 6 valeurs dont null : noter l''anomalie', true
  FROM public.learning_days
  WHERE day_number = 24;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Note → mention via if/else if (3 branches), tester 5 valeurs', true
  FROM public.learning_days
  WHERE day_number = 25;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Même logique en ternaire chaîné — écrire sa limite de lisibilité', true
  FROM public.learning_days
  WHERE day_number = 25;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'switch sur type de jour : week-end/semaine/vacances', true
  FROM public.learning_days
  WHERE day_number = 25;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Exercice FizzBuzz préparer : condition &amp;&amp; sur 15', true
  FROM public.learning_days
  WHERE day_number = 25;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Table de multiplication 7 (for classique) 1→10', true
  FROM public.learning_days
  WHERE day_number = 26;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Somme des 100 premiers nombres avec while (règle de Gauss pour vérifier)', true
  FROM public.learning_days
  WHERE day_number = 26;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'for…of sur une vraie liste de sujets', true
  FROM public.learning_days
  WHERE day_number = 26;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Un break + continue dans la même boucle : expliquer le comportement', true
  FROM public.learning_days
  WHERE day_number = 26;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Fonction isPrime : test sur 6 nombres', true
  FROM public.learning_days
  WHERE day_number = 27;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Fonction max2(a, b) puis max3 via 2 appels', true
  FROM public.learning_days
  WHERE day_number = 27;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Fonction salue avec défaut : 2 appels dont 1 vide', true
  FROM public.learning_days
  WHERE day_number = 27;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Écrire une fonction qu''on a volontairement trop grosse (15+ lignes) puis la découper en 2', true
  FROM public.learning_days
  WHERE day_number = 27;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Construire une pile : push 3, pop 1, log length', true
  FROM public.learning_days
  WHERE day_number = 28;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Dernier élément via length-1 (jamais de magie)', true
  FROM public.learning_days
  WHERE day_number = 28;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'includes + indexOf sur une liste', true
  FROM public.learning_days
  WHERE day_number = 28;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Un tableau dans un tableau : lire un double index [1][0]', true
  FROM public.learning_days
  WHERE day_number = 28;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Créer un objet profil (5 clés), lire via point ET via crochets', true
  FROM public.learning_days
  WHERE day_number = 29;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Méthode déposer/retirer sur un compte avec this', true
  FROM public.learning_days
  WHERE day_number = 29;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'JSON.stringify / parse sur cet objet : aller-retour complet', true
  FROM public.learning_days
  WHERE day_number = 29;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Écrire un objet "utilisateur" au format JSON : que signifie une clé manquante ?', true
  FROM public.learning_days
  WHERE day_number = 29;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Exercice 1 panier (total + plus cher)', true
  FROM public.learning_days
  WHERE day_number = 30;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Exercice 2 stats sur 6 nombres', true
  FROM public.learning_days
  WHERE day_number = 30;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Exercice 3 grille 5×5 (pair = ■, impair = ·)', true
  FROM public.learning_days
  WHERE day_number = 30;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Exercice 4 compteWords + capitalise', true
  FROM public.learning_days
  WHERE day_number = 30;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Démo var vs let dans un if (fuite vs TDZ)', true
  FROM public.learning_days
  WHERE day_number = 31;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Reproduire hoisting : fonction appelée avant sa déclaration', true
  FROM public.learning_days
  WHERE day_number = 31;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Une closure compteur utilisée 2 fois (2 compteurs indépendants)', true
  FROM public.learning_days
  WHERE day_number = 31;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Expliquer pourquoi next garde n : une phrase', true
  FROM public.learning_days
  WHERE day_number = 31;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Réécrire 3 fonctions classiques en arrow (1-liner)', true
  FROM public.learning_days
  WHERE day_number = 32;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Un objet littéral retourné dans une arrow : parenthèses', true
  FROM public.learning_days
  WHERE day_number = 32;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Comparer this dans function vs arrow sur objet', true
  FROM public.learning_days
  WHERE day_number = 32;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Une arrow multi-lignes : oublie le return puis corrige-le', true
  FROM public.learning_days
  WHERE day_number = 32;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'map sur des noms totaux filtrés (filter) puis total (reduce)', true
  FROM public.learning_days
  WHERE day_number = 33;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Refaire sans map : la version forEach — comparaison de style', true
  FROM public.learning_days
  WHERE day_number = 33;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Un sort copié (pas muté) sur 5 nombres', true
  FROM public.learning_days
  WHERE day_number = 33;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'every/some : « est-ce que tous/au moins un… » sur le panier', true
  FROM public.learning_days
  WHERE day_number = 33;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'trim/toLowerCase avant de comparer 2 inputs', true
  FROM public.learning_days
  WHERE day_number = 34;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Un template multiligne complet + interpolation d''un calcul', true
  FROM public.learning_days
  WHERE day_number = 34;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'split → traiter → join : reconstruire une phrase', true
  FROM public.learning_days
  WHERE day_number = 34;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'padStart : afficher un chronomètre 01:05:09', true
  FROM public.learning_days
  WHERE day_number = 34;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Exercice 1 : valider un format "12h55" (2 chiffres + h + 2 chiffres)', true
  FROM public.learning_days
  WHERE day_number = 34;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 6, 'Exercice 3 : palindrome (kayak, radar) O/N', true
  FROM public.learning_days
  WHERE day_number = 34;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 7, 'Exercice 4 : conjuguer un verbe du 1er groupe (6 personnes)', true
  FROM public.learning_days
  WHERE day_number = 34;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Extraire 3 props d''un objet + une avec défaut', true
  FROM public.learning_days
  WHERE day_number = 35;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Tableau : 1er et 3e éléments (trou au milieu)', true
  FROM public.learning_days
  WHERE day_number = 35;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Une fonction recevant 1 objet → déstructuring dans la signature', true
  FROM public.learning_days
  WHERE day_number = 35;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Swap a/b sans tmp (deconstucturer)', true
  FROM public.learning_days
  WHERE day_number = 35;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Copie defensive d''un tableau, changer la copie, l''original intact', true
  FROM public.learning_days
  WHERE day_number = 36;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Fusionner global par défaut + options utilisateur (options || defaut)', true
  FROM public.learning_days
  WHERE day_number = 36;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Une fonction (...args) qui log chaque arg', true
  FROM public.learning_days
  WHERE day_number = 36;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Nettoyer documenté { motDePasse, ...public } : reste exactly', true
  FROM public.learning_days
  WHERE day_number = 36;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Un callback simple synchrone via map', true
  FROM public.learning_days
  WHERE day_number = 37;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'setTimeout chainés : 3 messages successifs', true
  FROM public.learning_days
  WHERE day_number = 37;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'setInterval + clear via un setTimeout externe', true
  FROM public.learning_days
  WHERE day_number = 37;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Réécrire un bloc imbré « pyramide » : compter le nombre de niveaux', true
  FROM public.learning_days
  WHERE day_number = 37;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Une promise resolve après 800ms puis chainée 2×', true
  FROM public.learning_days
  WHERE day_number = 38;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Un reject attrapé via catch (erreurs async)', true
  FROM public.learning_days
  WHERE day_number = 38;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Promise.all sur 2 settle simultanés', true
  FROM public.learning_days
  WHERE day_number = 38;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Sans catch : lever l''erreur et noter le unhandledrejection en console', true
  FROM public.learning_days
  WHERE day_number = 38;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'async fetch simple + erreurs via try/catch', true
  FROM public.learning_days
  WHERE day_number = 39;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Promise.all sur 2 fetches : comparer les temps', true
  FROM public.learning_days
  WHERE day_number = 39;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Un await sans try : observer unhandledrejection', true
  FROM public.learning_days
  WHERE day_number = 39;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Écrire une async fonction qui échoue et autorise une valeur par défaut', true
  FROM public.learning_days
  WHERE day_number = 39;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'throw + try/catch sur une donnée invalide', true
  FROM public.learning_days
  WHERE day_number = 40;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Personnaliser une erreur (class extends Error)', true
  FROM public.learning_days
  WHERE day_number = 40;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'finally : un compteur de tentatives qui trace toujours', true
  FROM public.learning_days
  WHERE day_number = 40;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, '2 branches catch (instanceof) + fallback message', true
  FROM public.learning_days
  WHERE day_number = 40;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Fonction joursRestants(iso) exacte (à la seconde près !)', true
  FROM public.learning_days
  WHERE day_number = 41;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Edge cases : hier, aujourd''hui, dans 365 jours', true
  FROM public.learning_days
  WHERE day_number = 41;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Le formatage : "il reste X jours" / "c''est demain!" / "c''est passé !"', true
  FROM public.learning_days
  WHERE day_number = 41;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'console.table sur 4 dates de test', true
  FROM public.learning_days
  WHERE day_number = 41;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Classe Banque complet (creer/deposer/retirer/historique)', true
  FROM public.learning_days
  WHERE day_number = 42;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Le retrait de trop : throw SoldeError + catch au-dessus', true
  FROM public.learning_days
  WHERE day_number = 42;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'historique = tableau de date/type/montant (toute transaction tracée)', true
  FROM public.learning_days
  WHERE day_number = 42;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'console.table de l''historique final', true
  FROM public.learning_days
  WHERE day_number = 42;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, '5 questions minimum data-driven', true
  FROM public.learning_days
  WHERE day_number = 43;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Random réponse correcte/incorrecte (70 %)', true
  FROM public.learning_days
  WHERE day_number = 43;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Score final + message de niveau', true
  FROM public.learning_days
  WHERE day_number = 43;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Réussir un quiz en rejouant : toutes les questions successives', true
  FROM public.learning_days
  WHERE day_number = 43;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'ajouter/list groupé par rayon (objet aggrégé)', true
  FROM public.learning_days
  WHERE day_number = 44;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'chercher insensible à la casse + budget max', true
  FROM public.learning_days
  WHERE day_number = 44;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Total panier + article le plus cher', true
  FROM public.learning_days
  WHERE day_number = 44;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Interdire les doublons (Set) avec message console.err', true
  FROM public.learning_days
  WHERE day_number = 44;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'charger() qui répond après un setTimeout (async promise)', true
  FROM public.learning_days
  WHERE day_number = 45;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'ajouterNote + horodatage ISO', true
  FROM public.learning_days
  WHERE day_number = 45;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'assertEquals utilisé sur 3 assertions', true
  FROM public.learning_days
  WHERE day_number = 45;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Bilan de la semaine projets : 3 acquis / 3 à revoir', true
  FROM public.learning_days
  WHERE day_number = 45;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'La différence textContent vs innerHTML sur un &lt;script&gt; injecté', true
  FROM public.learning_days
  WHERE day_number = 46;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Créer une carte complète (createElement + append) en 1 clic', true
  FROM public.learning_days
  WHERE day_number = 46;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'closest() : un clic qui trouve son parent bouton', true
  FROM public.learning_days
  WHERE day_number = 46;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'querySelectorAll + for…of sur ce même panneau', true
  FROM public.learning_days
  WHERE day_number = 46;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'La délégation sur une liste (tous éléments par 1 listener)', true
  FROM public.learning_days
  WHERE day_number = 47;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Un formulaire qui refuse le submit natif (preventDefault + log)', true
  FROM public.learning_days
  WHERE day_number = 47;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'keydown Enter → Focus/anne', true
  FROM public.learning_days
  WHERE day_number = 47;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Un compteur de clics sur un bouton (mutation du texte)', true
  FROM public.learning_days
  WHERE day_number = 47;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Form 3 champs → FormData → affiché dans la page', true
  FROM public.learning_days
  WHERE day_number = 48;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Validation longue : minimum 3 caractères + message', true
  FROM public.learning_days
  WHERE day_number = 48;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Un placeholder + label liés (rappel du jour 5)', true
  FROM public.learning_days
  WHERE day_number = 48;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'reset() après success + toast console', true
  FROM public.learning_days
  WHERE day_number = 48;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'setItem / getItem sur un champ de note (persistance après refresh)', true
  FROM public.learning_days
  WHERE day_number = 49;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'JSON round-trip d''un objet à 3 clés', true
  FROM public.learning_days
  WHERE day_number = 49;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Un JSON corrompu : try/catch + fallback {}', true
  FROM public.learning_days
  WHERE day_number = 49;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'fetch GET + check r.ok + json sur une API publique', true
  FROM public.learning_days
  WHERE day_number = 50;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'POST sur jsonplaceholder + log du résultat', true
  FROM public.learning_days
  WHERE day_number = 50;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Un r.status vérifié une erreur 404 intentionnelle', true
  FROM public.learning_days
  WHERE day_number = 50;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, '2 fetches parallèles (Promise.all) — rappel du J39', true
  FROM public.learning_days
  WHERE day_number = 50;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Form → ajoute au state → render attends le DOM', true
  FROM public.learning_days
  WHERE day_number = 51;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Le toggle checkbox → state sync (coche persiste)', true
  FROM public.learning_days
  WHERE day_number = 51;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Suppression ✕ (délégation d''événement J47)', true
  FROM public.learning_days
  WHERE day_number = 51;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Persistance localStorage complète au refresh', true
  FROM public.learning_days
  WHERE day_number = 51;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Grille 4×4 généré par JS (for + createElement)', true
  FROM public.learning_days
  WHERE day_number = 52;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Inputs → number accéléroire courant + opérateur stocked', true
  FROM public.learning_days
  WHERE day_number = 52;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, '= calcule sans eval (2 opérandes max)', true
  FROM public.learning_days
  WHERE day_number = 52;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'C reset + division par 0 message interessante', true
  FROM public.learning_days
  WHERE day_number = 52;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Le compteur performance.now LIVE', true
  FROM public.learning_days
  WHERE day_number = 53;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Pause/resume propre (jamais de double intervalle)', true
  FROM public.learning_days
  WHERE day_number = 53;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'fmt via padStart : 2 chiffres partout (01:05.3)', true
  FROM public.learning_days
  WHERE day_number = 53;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Lap push + liste historique', true
  FROM public.learning_days
  WHERE day_number = 53;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'fetch + render cards (figure / figcaption / alt)', true
  FROM public.learning_days
  WHERE day_number = 54;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Page-suivant cumulatif + bouton disabled pendant la load', true
  FROM public.learning_days
  WHERE day_number = 54;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Modal ouvert/fermé (clic extérieur + Escape)', true
  FROM public.learning_days
  WHERE day_number = 54;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Un état erreur GET (page inexistante) affiché en page', true
  FROM public.learning_days
  WHERE day_number = 54;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Délégation nav → show/hide des onglets', true
  FROM public.learning_days
  WHERE day_number = 55;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Les 3 modules intégrés + états indépendants', true
  FROM public.learning_days
  WHERE day_number = 55;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Pas de fonctons entrelacées : render séparé, états séparés', true
  FROM public.learning_days
  WHERE day_number = 55;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Écriture bilan Mois 2 : 3 acquis, 2 à revoir', true
  FROM public.learning_days
  WHERE day_number = 55;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Vite installé (Node ≥ 18) + projet env dev lancé', true
  FROM public.learning_days
  WHERE day_number = 56;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Arborescence expliquée (main.jsx, App.jsx, index.css)', true
  FROM public.learning_days
  WHERE day_number = 56;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Modifier App.jsx : 1× h1 personnalisé + 1 variable affichée', true
  FROM public.learning_days
  WHERE day_number = 56;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Créer un fichier components/Titre.jsx importé dans App', true
  FROM public.learning_days
  WHERE day_number = 56;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Sur PC : installe <b>Node.js LTS</b> (nodejs.org, installateur en 4 clics). Vérifie : <code>node -v</code> et <code>npm -v</code> dans le terminal (voir la figure).', true
  FROM public.learning_days
  WHERE day_number = 56;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 6, 'À la racine de tes projets : <code>npm create vite@latest mon-app -- --template react</code>, puis <code>cd mon-app && npm install</code>.', true
  FROM public.learning_days
  WHERE day_number = 56;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 7, '<code>npm run dev</code> → ouvre <b>http://localhost:5173</b> : ta première app React tourne en local.', true
  FROM public.learning_days
  WHERE day_number = 56;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 8, 'Dans un éditeur de code (<b>VS Code</b>, gratuit) à installer si besoin : modifie <code>App.jsx</code>, sauvegarde (Ctrl+S) → le navigateur se met à jour tout seul (HMR).', true
  FROM public.learning_days
  WHERE day_number = 56;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Créer 2 composants + 1 liste + 1 map props', true
  FROM public.learning_days
  WHERE day_number = 57;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Méthode pour rendre une map (keys, la réflexion J64)', true
  FROM public.learning_days
  WHERE day_number = 57;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Nesting / composition : Magnet dans Colonne dans Tableau', true
  FROM public.learning_days
  WHERE day_number = 57;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Modifier props live (vite HMR montre le re-render instant)', true
  FROM public.learning_days
  WHERE day_number = 57;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'children (du contenu injecté) + un booléen de style', true
  FROM public.learning_days
  WHERE day_number = 58;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Un callback Props (onClick down/up) qui log avec l''action', true
  FROM public.learning_days
  WHERE day_number = 58;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Aucune mutation de props : tester et noté l''erreur', true
  FROM public.learning_days
  WHERE day_number = 58;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Un composant configurable (5 props + rendu différenciés)', true
  FROM public.learning_days
  WHERE day_number = 58;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Une ToDO local (2 items, useState array)', true
  FROM public.learning_days
  WHERE day_number = 59;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Un toggle d''affichage de text (booléen state)', true
  FROM public.learning_days
  WHERE day_number = 59;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Un formulaire contrôlé : state + onChange sync', true
  FROM public.learning_days
  WHERE day_number = 59;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Un state par formulaire avec input + bouton reset', true
  FROM public.learning_days
  WHERE day_number = 59;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Liste de 5 jours faites à cocher (check = immuable spread)', true
  FROM public.learning_days
  WHERE day_number = 60;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Barre % dérivée du state (aucun compteur séparé)', true
  FROM public.learning_days
  WHERE day_number = 60;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Un composant Carte réutilisé (props + état partagé parent)', true
  FROM public.learning_days
  WHERE day_number = 60;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Bilan J1–60 : 3 acquis / 3 projets à relire — notes console', true
  FROM public.learning_days
  WHERE day_number = 60;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 61;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 61;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 61;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 61;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 61;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 62;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 62;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 62;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 62;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 62;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 63;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 63;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 63;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 63;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 63;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 64;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 64;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 64;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 64;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 64;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 65;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 65;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 65;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 65;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 65;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 66;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 66;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 66;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 66;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 66;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 67;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 67;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 67;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 67;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 67;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 68;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 68;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 68;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 68;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 68;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 69;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 69;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 69;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 69;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 69;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 70;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 70;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 70;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 70;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 70;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 71;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 71;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 71;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 71;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 71;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 72;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 72;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 72;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 72;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 72;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 73;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 73;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 73;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 73;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 73;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 74;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 74;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 74;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 74;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 74;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 75;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 75;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 75;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 75;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 75;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 76;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 76;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 76;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 76;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 76;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 77;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 77;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 77;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 77;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 77;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 78;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 78;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 78;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 78;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 78;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 79;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 79;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 79;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 79;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 79;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 80;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 80;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 80;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 80;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 80;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 81;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 81;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 81;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 81;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 81;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 82;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 82;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 82;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 82;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 82;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 83;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 83;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 83;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 83;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 83;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 84;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 84;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 84;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 84;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 84;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 85;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 85;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 85;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 85;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 85;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 86;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 86;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 86;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 86;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 86;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 87;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 87;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 87;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 87;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 87;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 88;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 88;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 88;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 88;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 88;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 89;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 89;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 89;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 89;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 89;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 90;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 90;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 90;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 90;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 90;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 91;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 91;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 91;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 91;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 91;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 92;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 92;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 92;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 92;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 92;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 93;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 93;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 93;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 93;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 93;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 94;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 94;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 94;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 94;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 94;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 95;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 95;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 95;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 95;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 95;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 96;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 96;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 96;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 96;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 96;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 97;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 97;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 97;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 97;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 97;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 98;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 98;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 98;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 98;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 98;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 99;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 99;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 99;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 99;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 99;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 100;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 100;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 100;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 100;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 100;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 101;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 101;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 101;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 101;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 101;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 102;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 102;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 102;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 102;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 102;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 103;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 103;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 103;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 103;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 103;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 104;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 104;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 104;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 104;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 104;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 105;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 105;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 105;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 105;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 105;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 106;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 106;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 106;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 106;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 106;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 107;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 107;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 107;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 107;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 107;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 108;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 108;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 108;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 108;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 108;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 109;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 109;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 109;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 109;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 109;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 110;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 110;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 110;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 110;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 110;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 111;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 111;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 111;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 111;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 111;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 112;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 112;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 112;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 112;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 112;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 113;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 113;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 113;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 113;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 113;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 114;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 114;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 114;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 114;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 114;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 115;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 115;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 115;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 115;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 115;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 116;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 116;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 116;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 116;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 116;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 117;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 117;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 117;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 117;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 117;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 118;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 118;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 118;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 118;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 118;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 119;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 119;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 119;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 119;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 119;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 120;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 120;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 120;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 120;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 120;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 121;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 121;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 121;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 121;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 121;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 122;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 122;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 122;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 122;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 122;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 123;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 123;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 123;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 123;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 123;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 124;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 124;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 124;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 124;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 124;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 125;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 125;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 125;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 125;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 125;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 126;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 126;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 126;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 126;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 126;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 127;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 127;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 127;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 127;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 127;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 128;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 128;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 128;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 128;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 128;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 129;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 129;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 129;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 129;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 129;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 130;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 130;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 130;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 130;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 130;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 131;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 131;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 131;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 131;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 131;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 132;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 132;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 132;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 132;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 132;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 133;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 133;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 133;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 133;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 133;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 134;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 134;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 134;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 134;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 134;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 135;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 135;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 135;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 135;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 135;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 136;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 136;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 136;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 136;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 136;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 137;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 137;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 137;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 137;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 137;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 138;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 138;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 138;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 138;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 138;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 139;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 139;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 139;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 139;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 139;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 140;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 140;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 140;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 140;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 140;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 141;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 141;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 141;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 141;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 141;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 142;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 142;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 142;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 142;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 142;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 143;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 143;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 143;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 143;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 143;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 144;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 144;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 144;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 144;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 144;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 145;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 145;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 145;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 145;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 145;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 146;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 146;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 146;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 146;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 146;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 147;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 147;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 147;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 147;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 147;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 148;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 148;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 148;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 148;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 148;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 149;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 149;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 149;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 149;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 149;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 150;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 150;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 150;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 150;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 150;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 151;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 151;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 151;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 151;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 151;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 152;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 152;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 152;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 152;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 152;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 153;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 153;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 153;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 153;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 153;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 154;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 154;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 154;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 154;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 154;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 155;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 155;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 155;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 155;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 155;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 156;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 156;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 156;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 156;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 156;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 157;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 157;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 157;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 157;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 157;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 158;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 158;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 158;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 158;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 158;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 159;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 159;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 159;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 159;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 159;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 160;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 160;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 160;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 160;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 160;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 161;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 161;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 161;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 161;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 161;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 162;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 162;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 162;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 162;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 162;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 163;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 163;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 163;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 163;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 163;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 164;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 164;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 164;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 164;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 164;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 165;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 165;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 165;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 165;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 165;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 166;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 166;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 166;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 166;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 166;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 167;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 167;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 167;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 167;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 167;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 168;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 168;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 168;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 168;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 168;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 169;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 169;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 169;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 169;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 169;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 170;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 170;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 170;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 170;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 170;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 171;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 171;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 171;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 171;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 171;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 172;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 172;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 172;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 172;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 172;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 173;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 173;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 173;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 173;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 173;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 174;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 174;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 174;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 174;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 174;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 175;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 175;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 175;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 175;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 175;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 176;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 176;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 176;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 176;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 176;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 177;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 177;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 177;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 177;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 177;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 178;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 178;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 178;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 178;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 178;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 179;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 179;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 179;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 179;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 179;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 1, 'Écrire la définition + le mécanisme + 1 limite, avec tes mots', true
  FROM public.learning_days
  WHERE day_number = 180;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 2, 'Écrire 3 exemples personnels croissants sur le sujet', true
  FROM public.learning_days
  WHERE day_number = 180;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 3, 'Casser un exemple volontairement et lire l''erreur', true
  FROM public.learning_days
  WHERE day_number = 180;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 4, 'Résumer la notion en 5 phrases, à voix haute', true
  FROM public.learning_days
  WHERE day_number = 180;
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, 5, 'Consigner une source sérieuse (doc officielle) DANS les notes du jour', true
  FROM public.learning_days
  WHERE day_number = 180;

-- 4. Vérification
SELECT day_number, title, month_number, published FROM public.learning_days ORDER BY day_number;
SELECT COUNT(*) as total_jours FROM public.learning_days;
SELECT COUNT(*) as total_index FROM public.learning_day_index;
SELECT COUNT(*) as total_checklist FROM public.learning_checklist_items;
