-- Cours facultatif « Architecture des ordinateurs » : 12 chapitres, une vidéo et une leçon par chapitre.
-- Contenu publié, indépendant du parcours 180 jours.
insert into public.optional_courses (id, slug, title, subtitle, description, level, estimated_minutes, position, published)
values (
  'architecture-ordinateurs',
  'architecture-ordinateurs',
  'Architecture des ordinateurs',
  'Comprendre ce qui se passe entre ton code et la machine',
  'Un cours facultatif en 12 petits chapitres pour développer l’outil informatique : processeur, mémoire, stockage, système d’exploitation, encodage et exécution. Chaque chapitre combine une vidéo YouTube et une leçon écrite, sans verrouillage et sans impact sur le parcours de 180 jours.',
  'Débutant', 195, 1, true
)
on conflict (id) do update set
  slug = excluded.slug, title = excluded.title, subtitle = excluded.subtitle,
  description = excluded.description, level = excluded.level,
  estimated_minutes = excluded.estimated_minutes, position = excluded.position,
  published = excluded.published, updated_at = now();

insert into public.optional_chapters (course_id, chapter_number, slug, title, summary, lesson_content, video_resources, estimated_minutes, published)
values
(
  'architecture-ordinateurs', 1, 'vue-ensemble-transistor-programme', 'Vue d’ensemble : du transistor au programme',
  'Comprendre les couches qui séparent ton code du matériel et suivre ce qui se passe quand tu lances un programme.',
  $json${
  "html": "<h3>Un ordinateur, plusieurs couches superposées</h3>\n<p>Quand tu écris <code>console.log('Bonjour')</code>, une longue chaîne d’outils transforme cette intention en signaux électriques. On peut représenter cette chaîne comme des couches :</p>\n<pre><code>Application (ton code)\n    ↓\nBibliothèques et exécutable\n    ↓\nSystème d’exploitation (noyau)\n    ↓\nMicrologiciel (BIOS/UEFI)\n    ↓\nMatériel : processeur, mémoire, stockage, périphériques</code></pre>\n<p>Le <strong>matériel</strong> est la partie physique : circuits, processeur, mémoire, disques. Le <strong>logiciel</strong> est l’ensemble des instructions qui pilotent ce matériel. Chaque couche s’appuie sur la précédente sans avoir besoin de connaître tous ses détails : ton code n’a pas à savoir comment un transistor commute, et le processeur n’a pas besoin de savoir qu’il exécute une page web.</p>\n<h3>Ce qui se passe quand tu lances un programme</h3>\n<ol>\n<li>Le système d’exploitation trouve le fichier exécutable sur le stockage.</li>\n<li>Il crée un <strong>processus</strong> et lui alloue de la mémoire.</li>\n<li>Le chargeur place le code et les données en RAM.</li>\n<li>Le processeur commence à exécuter les instructions à partir du point d’entrée.</li>\n<li>Les appels au système d’exploitation permettent d’afficher, lire un fichier ou ouvrir une connexion réseau.</li>\n</ol>\n<p>Quand tu cliques sur un bouton dans une interface, le navigateur traduit cet événement en code JavaScript, puis en opérations sur la mémoire et sur le système. Comprendre ces relais t’aide à diagnostiquer un bug : est-ce un problème de logique dans ton code, d’accès disque, de permissions ou de réseau ?</p>\n<h3>Pourquoi un développeur doit connaître ces bases</h3>\n<p>Savoir ce qu’est une instruction, une adresse mémoire ou un appel système change la façon dont tu lis une erreur. Tu comprends pourquoi une boucle qui parcourt un million d’éléments peut être lente, pourquoi un fichier mal fermé bloque une ressource, ou pourquoi deux machines n’interprètent pas les mêmes octets de la même manière.</p>\n<p>Ce cours facultatif ne remplace pas la pratique : il te donne la carte du terrain. Chaque chapitre ajoute une pièce — processeur, mémoire, stockage, système d’exploitation — puis montre comment elle concerne concrètement ton travail de développeur.</p>",
  "glossary": [
    {
      "term": "Matériel",
      "definition": "Ensemble des composants physiques d’un ordinateur : processeur, mémoire, carte mère, stockage, périphériques."
    },
    {
      "term": "Logiciel",
      "definition": "Ensemble des programmes et instructions exécutés par le matériel."
    },
    {
      "term": "Instruction",
      "definition": "Opération élémentaire comprise par le processeur, par exemple additionner deux nombres ou déplacer une valeur en mémoire."
    },
    {
      "term": "Processus",
      "definition": "Programme en cours d’exécution, avec son espace mémoire et ses ressources propres."
    },
    {
      "term": "Système d’exploitation",
      "definition": "Logiciel central qui gère le matériel et fournit des services aux applications."
    }
  ],
  "checklist": [
    {
      "position": 1,
      "label": "Je sais citer les grandes couches entre mon code et le matériel.",
      "required": true
    },
    {
      "position": 2,
      "label": "Je peux décrire les étapes du lancement d’un programme.",
      "required": true
    },
    {
      "position": 3,
      "label": "Je comprends la différence entre matériel, système d’exploitation et application.",
      "required": true
    },
    {
      "position": 4,
      "label": "Je sais pourquoi ces notions aident à diagnostiquer un bug.",
      "required": true
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "channel": "yt",
    "channelLabel": "codeur-pro",
    "title": "Comment fonctionne un ordinateur ? [Bases de l’informatique]",
    "videoId": "85XUJXHbjBo"
  }
]$json$::jsonb,
  16, true
),
(
  'architecture-ordinateurs', 2, 'modele-von-neumann', 'Le modèle de von Neumann et le cycle d’exécution',
  'Les cinq composants d’un ordinateur, le programme stocké en mémoire et le cycle chercher-décoder-exécuter.',
  $json${
  "html": "<h3>Le programme est une donnée comme une autre</h3>\n<p>L’idée fondatrice de l’architecture de von Neumann est simple mais révolutionnaire : les <strong>instructions</strong> et les <strong>données</strong> sont stockées dans la même mémoire. Le processeur lit une instruction, l’exécute, puis passe à la suivante. C’est ce qui permet à un ordinateur généraliste de faire n’importe quelle tâche en changeant simplement le programme chargé en mémoire.</p>\n<p>On représente classiquement la machine avec cinq ensembles :</p>\n<ul>\n<li><strong>L’unité de commande</strong> : séquence les instructions, décode les opérations et coordonne le reste.</li>\n<li><strong>L’unité arithmétique et logique (UAL)</strong> : effectue les calculs et les comparaisons.</li>\n<li><strong>Les registres</strong> : petites mémoires ultra-rapides internes au processeur.</li>\n<li><strong>La mémoire principale</strong> : la RAM, qui contient code et données pendant l’exécution.</li>\n<li><strong>Les entrées/sorties</strong> : clavier, écran, disque, réseau, capteurs.</li>\n</ul>\n<h3>Le cycle d’instruction</h3>\n<p>Le processeur répète sans cesse trois étapes :</p>\n<ol>\n<li><strong>Chercher</strong> l’instruction dont l’adresse est dans le compteur de programme.</li>\n<li><strong>Décoder</strong> cette instruction pour savoir quelle opération effectuer et quels opérandes utiliser.</li>\n<li><strong>Exécuter</strong> l’opération, puis mettre à jour les registres et le compteur de programme.</li>\n</ol>\n<pre><code>adresse  instruction\n0x1000   charger R1, [0x2000]\n0x1004   charger R2, [0x2004]\n0x1008   additionner R1, R2\n0x100C   écrire R1, [0x2008]</code></pre>\n<p>Ce petit programme charge deux nombres, les additionne et range le résultat. Le processeur ne voit ni variables ni fonctions : il voit des octets interprétés comme des instructions ou comme des valeurs selon l’endroit d’où ils viennent et le moment où ils sont lus.</p>\n<h3>Le goulot d’étranglement mémoire</h3>\n<p>Parce que instructions et données partagent le même chemin vers la mémoire, le processeur passe beaucoup de temps à attendre des données : c’est le <strong>goulot d’étranglement de von Neumann</strong>. Les processeurs modernes atténuent ce problème avec plusieurs niveaux de cache, l’exécution dans le désordre et parfois des mémoires séparées. Mais le modèle reste la base mentale pour comprendre comment un programme s’exécute.</p>\n<p>Pour un développeur, retenir ceci suffit : chaque ligne de code finit en instructions et en accès mémoire. Une fonction coûteuse est souvent une fonction qui lit et écrit beaucoup plus de mémoire que nécessaire.</p>",
  "glossary": [
    {
      "term": "Architecture de von Neumann",
      "definition": "Modèle d’ordinateur où instructions et données partagent la même mémoire et transitent par les mêmes bus."
    },
    {
      "term": "Unité de commande",
      "definition": "Partie du processeur qui recherche, décode et séquence les instructions."
    },
    {
      "term": "UAL",
      "definition": "Unité arithmétique et logique : partie du processeur qui effectue calculs et comparaisons."
    },
    {
      "term": "Registre",
      "definition": "Emplacement mémoire très rapide situé à l’intérieur du processeur."
    },
    {
      "term": "Bus",
      "definition": "Ensemble de liaisons qui transportent données, adresses et signaux de commande."
    },
    {
      "term": "Cycle d’instruction",
      "definition": "Suite chercher, décoder, exécuter répétée par le processeur pour chaque instruction."
    }
  ],
  "checklist": [
    {
      "position": 1,
      "label": "Je peux nommer les composants du modèle de von Neumann.",
      "required": true
    },
    {
      "position": 2,
      "label": "Je comprends que code et données partagent la même mémoire.",
      "required": true
    },
    {
      "position": 3,
      "label": "Je sais décrire les trois étapes du cycle d’instruction.",
      "required": true
    },
    {
      "position": 4,
      "label": "Je comprends pourquoi la mémoire limite souvent les performances.",
      "required": true
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "channel": "yt",
    "channelLabel": "Mon Prof IA",
    "title": "L’architecture des ordinateurs : le modèle de von Neumann",
    "videoId": "e6xyN5ZKfhI"
  }
]$json$::jsonb,
  14, true
),
(
  'architecture-ordinateurs', 3, 'processeur-registres-alu-instructions', 'Le processeur : registres, ALU, horloge et instructions',
  'Comment le processeur enchaîne les instructions, ce qu’est une horloge, un pipeline et pourquoi les cœurs ne rendent pas tout parallèle.',
  $json${
  "html": "<h3>À l’intérieur du processeur</h3>\n<p>Le processeur, ou CPU, exécute les instructions. Son cœur contient quelques blocs essentiels :</p>\n<ul>\n<li>Le <strong>compteur de programme</strong> (PC) contient l’adresse de la prochaine instruction.</li>\n<li>Le <strong>registre d’instruction</strong> (IR) garde l’instruction en cours de décodage.</li>\n<li>Les <strong>registres généraux</strong> servent à manipuler temporairement des valeurs.</li>\n<li>L’<strong>ALU</strong> effectue additions, soustractions, comparaisons et opérations logiques.</li>\n<li>Les <strong>unités d’écriture</strong> chargent et stockent les résultats en mémoire.</li>\n</ul>\n<p>L’<strong>horloge</strong> cadence le travail : à chaque impulsion, une partie des circuits avance d’une étape. Une fréquence de 3 GHz signifie trois milliards de cycles par seconde. Ce n’est pas une garantie qu’une instruction est terminée en un cycle : la latence de la mémoire et la complexité de l’opération interviennent.</p>\n<h3>Jeu d’instructions et pipeline</h3>\n<p>Chaque famille de processeurs comprend un <strong>jeu d’instructions</strong> : son vocabulaire machine. Un compilateur traduit ton code vers ces instructions. Un <strong>pipeline</strong> découpe le traitement en étapes successives et commence l’instruction suivante pendant que la précédente finit : on augmente le débit, pas la vitesse d’une instruction isolée.</p>\n<pre><code>; exemple simplifié\nMOV R1, 10\nMOV R2, 20\nADD R3, R1, R2\nCMP R3, 30\nJNE  etape_suivante</code></pre>\n<p>Les processeurs modernes ajoutent des exécutions spéculatives, plusieurs ALU et des caches. Tout cela reste invisible depuis JavaScript ou Python, sauf quand tu observes une boucle très serrée : les accès mémoire prévisibles et les opérations simples se pipeline bien, les sauts imprévisibles et les verrouillages coûtent cher.</p>\n<h3>Fréquence, cœurs et threads</h3>\n<p>Augmenter la fréquence se heurte à la chaleur et à la consommation. Les fabricants ont donc multiplié les <strong>cœurs</strong> physiques. Deux cœurs peuvent exécuter deux flux d’instructions en parallèle, mais ton programme ne profite du parallélisme que s’il est découpé en tâches indépendantes. Un serveur web traite plusieurs requêtes en parallèle ; un script qui calcule une somme unique reste souvent limité par un seul cœur.</p>\n<p>Pour écrire du code efficace, retiens trois réflexes : limiter les opérations inutiles, accéder aux données de façon prévisible et découper le travail uniquement lorsqu’il est réellement indépendant.</p>",
  "glossary": [
    {
      "term": "Processeur",
      "definition": "Circuit intégré qui lit, décode et exécute les instructions d’un programme."
    },
    {
      "term": "ALU",
      "definition": "Unité arithmétique et logique qui réalise les calculs et comparaisons."
    },
    {
      "term": "Horloge",
      "definition": "Signal périodique qui cadence les opérations du processeur, mesuré en hertz."
    },
    {
      "term": "Jeu d’instructions",
      "definition": "Ensemble des instructions machine qu’un processeur sait exécuter."
    },
    {
      "term": "Pipeline",
      "definition": "Organisation du processeur en étapes qui traitent plusieurs instructions en parallèle."
    },
    {
      "term": "Cœur",
      "definition": "Unité de calcul complète d’un processeur ; un processeur peut en contenir plusieurs."
    }
  ],
  "checklist": [
    {
      "position": 1,
      "label": "Je sais expliquer le rôle du compteur de programme, des registres et de l’ALU.",
      "required": true
    },
    {
      "position": 2,
      "label": "Je comprends ce que mesure la fréquence d’un processeur.",
      "required": true
    },
    {
      "position": 3,
      "label": "Je peux différencier débit du pipeline et vitesse d’une instruction.",
      "required": true
    },
    {
      "position": 4,
      "label": "Je sais pourquoi tous les programmes ne profitent pas automatiquement de plusieurs cœurs.",
      "required": true
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "channel": "yt",
    "channelLabel": "Techno",
    "title": "Comment fonctionne réellement un PROCESSEUR ?",
    "videoId": "Fs9WVyb2Ols"
  }
]$json$::jsonb,
  14, true
),
(
  'architecture-ordinateurs', 4, 'hierarchie-memoire-cache', 'La hiérarchie mémoire et le cache',
  'Registres, cache L1/L2/L3, RAM et stockage : des vitesses très différentes, des stratégies de localité et un impact direct sur tes performances.',
  $json${
  "html": "<h3>Pourquoi plusieurs mémoires ?</h3>\n<p>Une mémoire idéale serait à la fois immense, instantanée et bon marché. En pratique, on ne peut pas tout avoir : plus une mémoire est rapide, plus elle est chère et petite. L’ordinateur empile donc plusieurs niveaux :</p>\n<table>\n<thead><tr><th>Niveau</th><th>Rôle</th><th>Ordre de grandeur de latence</th></tr></thead>\n<tbody>\n<tr><td>Registres</td><td>Valeurs en cours de calcul</td><td>Quelques cycles</td></tr>\n<tr><td>Cache L1/L2/L3</td><td>Copies des données fréquemment utilisées</td><td>Quelques cycles à quelques dizaines</td></tr>\n<tr><td>RAM</td><td>Programme et données en cours d’exécution</td><td>Dizaines à centaines de cycles</td></tr>\n<tr><td>SSD / disque</td><td>Stockage persistant</td><td>Des milliers à des millions de cycles</td></tr>\n</tbody>\n</table>\n<p>Le <strong>cache</strong> contient des copies temporaires de blocs de mémoire appelés <strong>lignes de cache</strong>. Quand le processeur demande une donnée présente dans le cache, c’est un <em>hit</em> ; sinon c’est un <em>miss</em> et il faut descendre d’un niveau, ce qui coûte beaucoup plus cher.</p>\n<h3>Localité spatiale et temporelle</h3>\n<p>Les programmes réels ont tendance à réutiliser les mêmes données (localité <strong>temporelle</strong>) et à accéder à des adresses voisines (localité <strong>spatiale</strong>). C’est pourquoi un tableau parcouru dans l’ordre est bien plus rapide qu’un parcours qui saute au hasard.</p>\n<pre><code>// Bonne localité : on lit des adresses voisines\nfor (let i = 0; i &lt; n; i++) {\n  total += valeurs[i]\n}\n\n// Mauvaise localité : accès dispersés\nfor (let i = 0; i &lt; n; i++) {\n  total += valeurs[indicesAleatoires[i]]\n}</code></pre>\n<p>Les deux boucles font le même nombre d’additions, mais la première récupère souvent une ligne de cache entière qui servira aux itérations suivantes. La seconde attend la RAM presque à chaque fois.</p>\n<h3>Conséquences pour ton code</h3>\n<p>Tu n’as pas à gérer le cache à la main, mais tu peux l’aider : parcourir les structures de façon contiguë, éviter les objets inutilement énormes et dispersés, regrouper les traitements par lot, et réutiliser les résultats récents. En base de données, la même idée existe sous forme de pages et de cache applicatif : des accès localisés valent mieux que des allers-retours constants.</p>",
  "glossary": [
    {
      "term": "Cache",
      "definition": "Mémoire rapide et réduite qui conserve une copie des données récemment ou fréquemment utilisées."
    },
    {
      "term": "Ligne de cache",
      "definition": "Bloc de mémoire contigu chargé d’un seul coup dans le cache."
    },
    {
      "term": "Localité spatiale",
      "definition": "Tendance d’un programme à accéder à des adresses proches les unes des autres."
    },
    {
      "term": "Localité temporelle",
      "definition": "Tendance d’un programme à réutiliser peu après une même donnée."
    },
    {
      "term": "RAM",
      "definition": "Mémoire principale volatile où sont chargés le programme et ses données pendant l’exécution."
    },
    {
      "term": "Latence",
      "definition": "Délai écoulé entre une demande et la disponibilité de la réponse."
    }
  ],
  "checklist": [
    {
      "position": 1,
      "label": "Je peux classer registres, cache, RAM et stockage du plus rapide au plus lent.",
      "required": true
    },
    {
      "position": 2,
      "label": "Je comprends ce qu’est un hit et un miss de cache.",
      "required": true
    },
    {
      "position": 3,
      "label": "Je sais expliquer localité spatiale et localité temporelle.",
      "required": true
    },
    {
      "position": 4,
      "label": "Je peux améliorer un parcours de données en le rendant plus contigu.",
      "required": true
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "channel": "yt",
    "channelLabel": "Wandida, EPFL",
    "title": "La notion de cache en informatique",
    "videoId": "bcBOyAlU2m4"
  }
]$json$::jsonb,
  19, true
),
(
  'architecture-ordinateurs', 5, 'carte-mere-bus-peripheriques', 'Carte mère, bus et périphériques',
  'Comment le processeur communique avec les cartes, le stockage et les périphériques grâce aux bus, aux interruptions et au DMA.',
  $json${
  "html": "<h3>La carte mère comme plaque tournante</h3>\n<p>La <strong>carte mère</strong> relie le processeur, la mémoire, le stockage et les périphériques. Elle porte des connecteurs physiques et des circuits de communication appelés <strong>bus</strong>. Un bus transporte trois types d’informations : des données, des adresses et des signaux de commande.</p>\n<pre><code>        ┌──────────────┐\n        │     CPU      │\n        └──────┬───────┘\n               │ liaison rapide\n        ┌──────┴───────┐\n        │    RAM       │\n        └──────┬───────┘\n               │\n        ┌──────┴───────┐\n        │   Chipset    │\n        └──┬────┬──────┘\n      PCIe │    │ USB\n      GPU  SSD  clavier, souris, webcam</code></pre>\n<p>Les lignes <strong>PCI Express</strong> (PCIe) relient les cartes qui ont besoin de beaucoup de bande passante : carte graphique, SSD NVMe, carte réseau. Les ports USB, plus universels, accueillent les périphériques lents ou rapides selon leur version. Le débit affiché est une valeur théorique : le partage des lignes et le protocole réduisent ce que chaque appareil obtient réellement.</p>\n<h3>Interruptions et DMA</h3>\n<p>Le processeur ne peut pas rester à surveiller le clavier ou la fin d’une lecture disque. Le périphérique envoie une <strong>interruption</strong> : un signal qui fait exécuter au processeur une routine de traitement dédiée. Pour les transferts volumineux, le <strong>DMA</strong> (accès direct à la mémoire) permet à un contrôleur de copier des données entre un périphérique et la RAM sans faire passer chaque octet par le processeur.</p>\n<p>Le <strong>pilote</strong> est le logiciel qui apprend au système d’exploitation à parler à un matériel précis. Quand un pilote est instable, tout le système peut ralentir ou planter, même si ton application est correcte.</p>\n<h3>Ce que ça change pour un développeur</h3>\n<p>Les débits et les temps d’attente des entrées/sorties varient énormément selon le bus et le périphérique. Écrire 10 000 petits fichiers sur un disque réseau n’a rien à voir avec écrire un gros bloc. De même, une application qui interroge le matériel en boucle consomme du CPU et de l’énergie : les systèmes bien conçus utilisent des événements asynchrones ou des files d’attente plutôt que du sondage permanent.</p>",
  "glossary": [
    {
      "term": "Carte mère",
      "definition": "Circuit imprimé principal qui relie le processeur, la mémoire et les périphériques."
    },
    {
      "term": "Bus",
      "definition": "Ensemble de pistes et de protocoles transportant données, adresses et commandes entre composants."
    },
    {
      "term": "PCI Express",
      "definition": "Bus rapide et point à point utilisé par les cartes graphiques, SSD NVMe et cartes réseau."
    },
    {
      "term": "Interruption",
      "definition": "Signal envoyé par un périphérique pour demander l’attention du processeur."
    },
    {
      "term": "DMA",
      "definition": "Mécanisme permettant à un périphérique de transférer des données en mémoire sans intervention du processeur pour chaque octet."
    },
    {
      "term": "Pilote",
      "definition": "Logiciel qui permet au système d’exploitation de piloter un matériel donné."
    }
  ],
  "checklist": [
    {
      "position": 1,
      "label": "Je sais à quoi servent un bus et une ligne PCIe.",
      "required": true
    },
    {
      "position": 2,
      "label": "Je comprends le rôle d’une interruption et du DMA.",
      "required": true
    },
    {
      "position": 3,
      "label": "Je peux expliquer pourquoi un pilote défectueux affecte tout le système.",
      "required": true
    },
    {
      "position": 4,
      "label": "Je relie les débits réels aux limites du bus et du périphérique.",
      "required": true
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "channel": "yt",
    "channelLabel": "Formip",
    "title": "À quoi servent tous ces connecteurs sur ta carte mère ?",
    "videoId": "sq27xrR6_G4"
  }
]$json$::jsonb,
  13, true
),
(
  'architecture-ordinateurs', 6, 'stockage-hdd-ssd-nvme', 'Stockage : HDD, SSD et NVMe',
  'Plateaux magnétiques contre mémoire flash : comprendre les écarts de latence, de débit et de comportement des disques.',
  $json${
  "html": "<h3>Disque dur (HDD) : la mécanique</h3>\n<p>Un <strong>HDD</strong> contient des plateaux magnétiques qui tournent et une tête de lecture qui se déplace pour trouver les données. Pour accéder à une donnée, il faut attendre que le bon secteur passe sous la tête : le temps d’accès est dominé par la mécanique, de l’ordre de quelques millisecondes. Les accès aléatoires sur de petits blocs sont donc lents, même si le débit séquentiel d’un gros fichier peut être correct.</p>\n<h3>SSD : la mémoire flash</h3>\n<p>Un <strong>SSD</strong> stocke les données dans des cellules de mémoire flash, sans pièce mobile. L’accès à un bloc ne dépend pas d’une position physique : les temps de réponse tombent à quelques dizaines de microsecondes. On gagne surtout en accès aléatoires et en réactivité du système.</p>\n<p>Mais la mémoire flash a ses contraintes : les cellules s’usent après un nombre limité d’écritures, et on ne peut pas réécrire un octet isolé sans effacer un bloc plus grand. Le contrôleur du SSD s’en charge avec la <strong>gestion d’usure</strong> et la commande <strong>TRIM</strong>, qui signale au disque les blocs devenus inutiles.</p>\n<h3>NVMe et interface</h3>\n<p><strong>NVMe</strong> n’est pas un type de mémoire mais un protocole conçu pour la flash, relié directement au bus PCIe. Il permet de nombreuses files de commandes en parallèle, là où l’ancien protocole SATA était pensé pour les disques mécaniques. Un SSD NVMe peut donc traiter beaucoup plus d’opérations simultanées.</p>\n<table>\n<thead><tr><th>Critère</th><th>HDD</th><th>SSD SATA</th><th>SSD NVMe</th></tr></thead>\n<tbody>\n<tr><td>Accès aléatoire</td><td>Lent</td><td>Rapide</td><td>Très rapide</td></tr>\n<tr><td>Débit séquentiel</td><td>Moyen</td><td>Bon</td><td>Très élevé</td></tr>\n<tr><td>Parallélisme</td><td>Faible</td><td>Limité par SATA</td><td>Élevé</td></tr>\n<tr><td>Sensibilité aux chocs</td><td>Élevée</td><td>Faible</td><td>Faible</td></tr>\n</tbody>\n</table>\n<h3>Ce que ça change pour ton code</h3>\n<p>Regrouper les écritures en gros fichiers, mettre en cache les lectures fréquentes et éviter les milliers de petites opérations synchronisées améliore le débit sur tous les supports. Sur un HDD, l’écart entre séquentiel et aléatoire est spectaculaire ; sur SSD, le coût vient surtout du nombre d’opérations et de la synchronisation.</p>",
  "glossary": [
    {
      "term": "HDD",
      "definition": "Disque dur mécanique à plateaux magnétiques, plus lent en accès aléatoire."
    },
    {
      "term": "SSD",
      "definition": "Disque à mémoire flash sans pièce mobile, rapide en accès aléatoire."
    },
    {
      "term": "NVMe",
      "definition": "Protocole de stockage conçu pour la mémoire flash et relié au bus PCIe."
    },
    {
      "term": "IOPS",
      "definition": "Nombre d’opérations d’entrée/sortie par seconde qu’un stockage peut traiter."
    },
    {
      "term": "TRIM",
      "definition": "Commande qui informe un SSD que des blocs ne sont plus utilisés, pour optimiser l’usure et les performances."
    },
    {
      "term": "Gestion d’usure",
      "definition": "Techniques du contrôleur SSD pour répartir les écritures sur les cellules."
    }
  ],
  "checklist": [
    {
      "position": 1,
      "label": "Je peux expliquer pourquoi un HDD est lent en accès aléatoire.",
      "required": true
    },
    {
      "position": 2,
      "label": "Je comprends ce qui distingue un SSD SATA d’un SSD NVMe.",
      "required": true
    },
    {
      "position": 3,
      "label": "Je sais pourquoi regrouper les écritures améliore les performances.",
      "required": true
    },
    {
      "position": 4,
      "label": "Je connais le rôle de TRIM et de la gestion d’usure.",
      "required": true
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "channel": "yt",
    "channelLabel": "SJ Abgrall",
    "title": "Différences entre un disque dur (HDD) et un SSD",
    "videoId": "k73sQ5dlzcY"
  }
]$json$::jsonb,
  13, true
),
(
  'architecture-ordinateurs', 7, 'systemes-de-fichiers', 'Systèmes de fichiers : blocs, inodes et chemins',
  'Comment le stockage brut devient des fichiers et des dossiers, et pourquoi FAT32, NTFS, ext4 et APFS ne se comportent pas pareil.',
  $json${
  "html": "<h3>Du disque brut aux fichiers</h3>\n<p>Un disque est une suite de blocs numérotés. Un <strong>système de fichiers</strong> organise ces blocs en fichiers, dossiers et <strong>métadonnées</strong> : nom, taille, dates, droits, emplacement des données. Sans lui, il faudrait connaître manuellement le numéro de chaque bloc occupé.</p>\n<p>Un fichier est découpé en <strong>blocs</strong>. Un fichier de 1 octet occupe quand même au moins un bloc, souvent 4 Ko. C’est pour cela que des millions de tout petits fichiers consomment beaucoup plus d’espace que leur taille cumulée.</p>\n<h3>Inodes, répertoires et chemins</h3>\n<p>Sur les systèmes de type Unix (ext4, APFS…), l’<strong>inode</strong> est une structure de métadonnées qui décrit un fichier : taille, droits, dates, pointeurs vers les blocs de données. Un répertoire est lui-même un fichier particulier qui associe des noms à des numéros d’inode. Un chemin comme <code>/projets/site/index.html</code> parcourt ces associations.</p>\n<pre><code>nom du fichier  →  inode  →  blocs de données\nindex.html      →  1842   →  [bloc 91, bloc 92]</code></pre>\n<p>Un lien symbolique pointe vers un chemin, alors qu’un lien physique référence le même inode. Renommer un fichier dans le même système modifie l’entrée du répertoire ; déplacer un fichier vers un autre disque implique une copie puis une suppression.</p>\n<h3>Comparaison rapide</h3>\n<table>\n<thead><tr><th>Système</th><th>Points clefs</th></tr></thead>\n<tbody>\n<tr><td>FAT32</td><td>Très compatible, mais fichiers limités à 4 Go et pas de journalisation.</td></tr>\n<tr><td>NTFS</td><td>Windows, droits avancés, journalisation, grandes tailles.</td></tr>\n<tr><td>ext4</td><td>Linux, robuste, inodes, journalisation.</td></tr>\n<tr><td>APFS</td><td>Apple, copie sur écriture, instantanés, chiffrement intégré.</td></tr>\n</tbody>\n</table>\n<p>La <strong>journalisation</strong> enregistre les opérations en cours dans un journal avant de modifier les structures. Après une coupure de courant, le système rejoue ou annule ce qui n’a pas été terminé, ce qui limite la corruption.</p>\n<h3>Ce que ça change pour ton code</h3>\n<p>Les noms de fichiers peuvent être sensibles à la casse selon le système : <code>Image.png</code> et <code>image.png</code> coexistent sous Linux, pas sous Windows ou macOS par défaut. Les écritures atomiques passent souvent par un fichier temporaire puis un renommage. Et les chemins doivent toujours être construits avec les fonctions du langage, pas concaténés à la main.</p>",
  "glossary": [
    {
      "term": "Système de fichiers",
      "definition": "Organisation logique qui transforme des blocs de stockage en fichiers et répertoires."
    },
    {
      "term": "Bloc",
      "definition": "Plus petite unité d’allocation du stockage, par exemple 4 Ko."
    },
    {
      "term": "Inode",
      "definition": "Structure de métadonnées décrivant un fichier et l’emplacement de ses données."
    },
    {
      "term": "Métadonnées",
      "definition": "Informations sur un fichier : nom, taille, dates, droits, propriétaire."
    },
    {
      "term": "Journalisation",
      "definition": "Technique qui enregistre les modifications avant de les appliquer pour résister aux coupures."
    },
    {
      "term": "Lien symbolique",
      "definition": "Fichier spécial contenant un chemin vers un autre fichier."
    }
  ],
  "checklist": [
    {
      "position": 1,
      "label": "Je comprends qu’un fichier occupe toujours un nombre entier de blocs.",
      "required": true
    },
    {
      "position": 2,
      "label": "Je peux expliquer le rôle d’un inode et d’un répertoire.",
      "required": true
    },
    {
      "position": 3,
      "label": "Je sais citer une différence concrète entre FAT32, NTFS, ext4 et APFS.",
      "required": true
    },
    {
      "position": 4,
      "label": "Je fais attention à la casse des noms et aux chemins dans mon code.",
      "required": true
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "channel": "yt",
    "channelLabel": "Formations avec Renaud",
    "title": "FAT32 ou NTFS : quel système de fichiers choisir ?",
    "videoId": "HEqYbDwJNqU"
  }
]$json$::jsonb,
  17, true
),
(
  'architecture-ordinateurs', 8, 'systeme-exploitation', 'Le système d’exploitation',
  'Noyau, processus, threads, appels système et pilotes : le chef d’orchestre qui partage la machine entre les programmes.',
  $json${
  "html": "<h3>Le chef d’orchestre</h3>\n<p>Le <strong>système d’exploitation</strong> (OS) gère le matériel au nom des applications. Sans lui, chaque programme devrait connaître le modèle exact du disque, de l’écran et de la carte réseau, et rien n’empêcherait un programme d’écraser la mémoire d’un autre.</p>\n<p>L’OS remplit trois rôles majeurs : partager le processeur et la mémoire entre les programmes, fournir une interface stable aux périphériques, et protéger les données et les utilisateurs.</p>\n<h3>Noyau et espace utilisateur</h3>\n<p>Le <strong>noyau</strong> (kernel) est la partie centrale exécutée avec les privilèges les plus élevés. Les applications vivent dans l’espace utilisateur et ne peuvent pas accéder directement au matériel. Pour lire un fichier ou envoyer des données sur le réseau, elles passent par des <strong>appels système</strong>, c’est-à-dire des demandes contrôlées vers le noyau.</p>\n<pre><code>// Image simplifiée d’un appel système\nint fd = open('/tmp/donnees.txt', O_RDONLY);\nread(fd, buffer, 1024);\nclose(fd);</code></pre>\n<p>Le <strong>descripteur de fichier</strong> <code>fd</code> est un petit entier qui identifie la ressource ouverte pour le processus. Les sockets réseau, les tubes et les fichiers passent par le même mécanisme de descripteurs.</p>\n<h3>Processus, threads et ordonnancement</h3>\n<p>Un <strong>processus</strong> possède son espace mémoire et ses ressources. Un <strong>thread</strong> est un flux d’exécution à l’intérieur d’un processus : plusieurs threads partagent la même mémoire, ce qui facilite la communication mais crée des risques de conditions de course.</p>\n<p>Le processeur ne peut exécuter qu’un nombre limité de threads à la fois. L’<strong>ordonnanceur</strong> décide qui s’exécute, pendant combien de temps, et sur quel cœur. Il crée l’illusion que tout tourne simultanément en réalisant des commutations très rapides.</p>\n<h3>Ce que ça change pour ton code</h3>\n<p>Chaque processus a un coût de création supérieur à celui d’un thread, mais il est mieux isolé. Les opérations disque ou réseau bloquent souvent un thread : les API asynchrones évitent d’immobiliser tout un serveur. Et une erreur dans un pilote ou un noyau peut faire tomber la machine entière, alors qu’un plantage d’application reste limité à son processus.</p>",
  "glossary": [
    {
      "term": "Noyau",
      "definition": "Partie centrale du système d’exploitation qui gère le matériel et les ressources avec les privilèges élevés."
    },
    {
      "term": "Processus",
      "definition": "Instance d’un programme en exécution avec son propre espace mémoire."
    },
    {
      "term": "Thread",
      "definition": "Flux d’exécution au sein d’un processus, partageant sa mémoire."
    },
    {
      "term": "Appel système",
      "definition": "Interface contrôlée par laquelle une application demande un service au noyau."
    },
    {
      "term": "Ordonnanceur",
      "definition": "Composant du noyau qui choisit quel thread s’exécute et quand."
    },
    {
      "term": "Descripteur de fichier",
      "definition": "Identifiant entier d’une ressource ouverte dans un processus."
    }
  ],
  "checklist": [
    {
      "position": 1,
      "label": "Je sais expliquer le rôle du noyau et de l’espace utilisateur.",
      "required": true
    },
    {
      "position": 2,
      "label": "Je comprends ce qu’est un appel système et un descripteur de fichier.",
      "required": true
    },
    {
      "position": 3,
      "label": "Je peux distinguer processus et thread.",
      "required": true
    },
    {
      "position": 4,
      "label": "Je comprends pourquoi l’ordonnanceur rend le multitâche possible.",
      "required": true
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "channel": "yt",
    "channelLabel": "codeur-pro",
    "title": "Un système d’exploitation c’est quoi ? [Bases Informatique]",
    "videoId": "YScMI8lsy9s"
  }
]$json$::jsonb,
  14, true
),
(
  'architecture-ordinateurs', 9, 'memoire-virtuelle-execution', 'Mémoire virtuelle et exécution d’un programme',
  'Adresses virtuelles, pages, MMU, pile et tas : comment un programme croit disposer de toute la mémoire alors qu’il la partage.',
  $json${
  "html": "<h3>L’illusion d’une mémoire à soi</h3>\n<p>Deux programmes peuvent utiliser la même adresse, par exemple <code>0x7ffc1200</code>, sans se marcher dessus. Chaque processus reçoit un <strong>espace d’adressage virtuel</strong> : les adresses manipulées par le code ne désignent pas directement des cases physiques de RAM.</p>\n<p>La <strong>MMU</strong> (unité de gestion mémoire) du processeur traduit chaque adresse virtuelle en adresse physique en consultant une <strong>table des pages</strong>. La mémoire est découpée en <strong>pages</strong> de taille fixe, généralement 4 Ko, et en cadres physiques de même taille.</p>\n<pre><code>adresse virtuelle du processus A\n        │  table des pages A\n        ▼\ncadre physique 17  →  RAM\n\nadresse virtuelle du processus B\n        │  table des pages B\n        ▼\ncadre physique 42  →  RAM</code></pre>\n<h3>Pages, swap et protection</h3>\n<p>Quand une page demandée n’est pas en RAM, le processeur déclenche un défaut de page. Le système la charge depuis le stockage ou alloue une page vide. Si la RAM manque, le noyau peut déplacer des pages peu utilisées vers un espace sur disque appelé <strong>swap</strong>. Un excès de swap ralentit fortement la machine, car le stockage est bien plus lent que la RAM.</p>\n<p>La table des pages porte aussi des droits : lecture, écriture, exécution. C’est elle qui empêche un processus d’écrire dans le code d’un autre ou d’exécuter une zone de données.</p>\n<h3>Pile, tas et sections d’un exécutable</h3>\n<p>Un programme chargé comporte généralement des segments : le code, les données initialisées, les données non initialisées, la <strong>pile</strong> et le <strong>tas</strong>. La pile stocke les appels de fonctions et les variables locales, elle grandit et rétrécit de façon ordonnée. Le tas contient les allocations dynamiques (<code>malloc</code>, <code>new</code>), gérées par le programme ou son ramasse-miettes.</p>\n<p>Débordement de pile, fuite mémoire, accès après libération : ces bugs viennent précisément de la gestion de ces zones. Les langages modernes ajoutent des protections, mais comprendre la séparation aide à interpréter une trace d’appels et à écrire du code sûr.</p>",
  "glossary": [
    {
      "term": "Mémoire virtuelle",
      "definition": "Abstraction qui donne à chaque processus un espace d’adressage propre, traduit vers la mémoire physique."
    },
    {
      "term": "Page",
      "definition": "Bloc de taille fixe dans lequel la mémoire virtuelle est découpée."
    },
    {
      "term": "MMU",
      "definition": "Unité du processeur qui traduit les adresses virtuelles en adresses physiques."
    },
    {
      "term": "Table des pages",
      "definition": "Structure qui associe chaque page virtuelle à un cadre physique et à des droits d’accès."
    },
    {
      "term": "Swap",
      "definition": "Espace de stockage utilisé pour déplacer temporairement des pages peu utilisées quand la RAM manque."
    },
    {
      "term": "Pile",
      "definition": "Zone mémoire qui stocke les appels de fonction et les variables locales."
    },
    {
      "term": "Tas",
      "definition": "Zone mémoire utilisée pour les allocations dynamiques."
    }
  ],
  "checklist": [
    {
      "position": 1,
      "label": "Je comprends pourquoi deux processus peuvent utiliser les mêmes adresses virtuelles.",
      "required": true
    },
    {
      "position": 2,
      "label": "Je peux expliquer le rôle de la MMU et de la table des pages.",
      "required": true
    },
    {
      "position": 3,
      "label": "Je sais ce qu’est un défaut de page et l’effet du swap.",
      "required": true
    },
    {
      "position": 4,
      "label": "Je distingue pile et tas et je relie chaque bug classique à sa zone.",
      "required": true
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "channel": "yt",
    "channelLabel": "Wandida, EPFL",
    "title": "Utilité de la mémoire virtuelle",
    "videoId": "dsvP0xOg7is"
  }
]$json$::jsonb,
  16, true
),
(
  'architecture-ordinateurs', 10, 'binaire-octets-texte-utf8', 'Du bit au texte : binaire, octets, ASCII et UTF-8',
  'Bit, octet, hexadécimal et encodage du texte : pourquoi une lettre accentuée ne pèse pas toujours un seul octet.',
  $json${
  "html": "<h3>Bits, octets et bases</h3>\n<p>Un ordinateur ne manipule que deux états électriques : 0 et 1. Un <strong>bit</strong> est l’un de ces états. Huit bits forment un <strong>octet</strong>, qui peut représenter 256 valeurs différentes (0 à 255).</p>\n<p>On écrit souvent les octets en hexadécimal, plus compact que le binaire : chaque chiffre hexadécimal correspond exactement à quatre bits.</p>\n<pre><code>binaire      hexadécimal   décimal\n0000 0000    0x00          0\n0000 1010    0x0A          10\n1111 1111    0xFF          255\n0100 0001    0x41          65  → « A » en ASCII</code></pre>\n<h3>Du code au caractère : ASCII et Unicode</h3>\n<p>Pour afficher du texte, il faut une convention qui associe un nombre à un caractère : c’est un <strong>encodage</strong>. L’<strong>ASCII</strong> attribue par exemple 65 à « A », 97 à « a » et 32 à l’espace. Il ne couvre que l’anglais et quelques symboles.</p>\n<p><strong>Unicode</strong> étend la table à presque tous les systèmes d’écriture et symboles. Chaque caractère possède un point de code, par exemple U+00E9 pour « é » ou U+1F600 pour le visage souriant. Attention : un point de code n’est pas encore un nombre d’octets en mémoire.</p>\n<h3>UTF-8 : des octets de longueur variable</h3>\n<p><strong>UTF-8</strong> est le format le plus utilisé sur le web. Il encode chaque point de code en 1 à 4 octets :</p>\n<table>\n<thead><tr><th>Plage de points de code</th><th>Octets UTF-8</th><th>Exemple</th></tr></thead>\n<tbody>\n<tr><td>U+0000 à U+007F</td><td>1 octet</td><td>A → 0x41</td></tr>\n<tr><td>U+0080 à U+07FF</td><td>2 octets</td><td>é → 0xC3 0xA9</td></tr>\n<tr><td>U+0800 à U+FFFF</td><td>3 octets</td><td>€ → 0xE2 0x82 0xAC</td></tr>\n<tr><td>U+10000 à U+10FFFF</td><td>4 octets</td><td>😀 → 0xF0 0x9F 0x98 0x80</td></tr>\n</tbody>\n</table>\n<p>D’où une confusion classique : en JavaScript, <code>'é'.length</code> vaut 1 en unités UTF-16, mais le texte encodé en UTF-8 occupe 2 octets. Un emoji peut même compter pour 2 unités JavaScript tout en pesant 4 octets.</p>\n<h3>Ce que ça change pour ton code</h3>\n<p>Toujours préciser l’encodage UTF-8 lors d’une lecture ou écriture de fichier et dans les en-têtes HTTP. Pour mesurer la taille réelle envoyée sur le réseau, utiliser <code>TextEncoder</code> ou la longueur en octets plutôt que la longueur en caractères. Et ne jamais trier ou couper une chaîne UTF-8 au milieu d’un octet : on obtiendrait un caractère invalide.</p>",
  "glossary": [
    {
      "term": "Bit",
      "definition": "Plus petite unité d’information, valant 0 ou 1."
    },
    {
      "term": "Octet",
      "definition": "Groupe de 8 bits pouvant représenter 256 valeurs."
    },
    {
      "term": "Encodage",
      "definition": "Convention qui transforme des caractères en nombres puis en octets, et inversement."
    },
    {
      "term": "ASCII",
      "definition": "Ancien encodage sur 7 bits couvrant l’anglais et quelques symboles."
    },
    {
      "term": "Unicode",
      "definition": "Standard universel attribuant un point de code à chaque caractère."
    },
    {
      "term": "UTF-8",
      "definition": "Encodage Unicode à longueur variable de 1 à 4 octets par caractère."
    }
  ],
  "checklist": [
    {
      "position": 1,
      "label": "Je sais convertir une petite valeur entre binaire, hexadécimal et décimal.",
      "required": true
    },
    {
      "position": 2,
      "label": "Je comprends la différence entre point de code Unicode et octets UTF-8.",
      "required": true
    },
    {
      "position": 3,
      "label": "Je sais qu’un caractère accentué ou un emoji occupe plusieurs octets.",
      "required": true
    },
    {
      "position": 4,
      "label": "Je pense à préciser UTF-8 lors des lectures et écritures de fichiers.",
      "required": true
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "channel": "yt",
    "channelLabel": "codeur-pro",
    "title": "Le binaire c’est quoi ? [Bases Informatique]",
    "videoId": "ysoWgx186DM"
  }
]$json$::jsonb,
  23, true
),
(
  'architecture-ordinateurs', 11, 'nombres-entiers-flottants', 'Nombres entiers et flottants (IEEE 754)',
  'Complément à deux, débordement et précision des flottants : pourquoi 0.1 + 0.2 ne fait pas exactement 0.3.',
  $json${
  "html": "<h3>Entiers signés et complément à deux</h3>\n<p>Un entier non signé sur 8 bits va de 0 à 255. Pour représenter des nombres négatifs, la plupart des processeurs utilisent le <strong>complément à deux</strong> : le bit de poids fort indique le signe, et les valeurs négatives sont obtenues en inversant les bits puis en ajoutant 1.</p>\n<pre><code>8 bits non signés : 0 .. 255\n8 bits signés     : -128 .. 127\n\n 5  = 0000 0101\n-5  = 1111 1011  (inversion de 5 + 1)</code></pre>\n<p>Cette représentation simplifie les circuits d’addition, mais elle impose une limite : dépasser la capacité provoque un <strong>débordement</strong>. En 8 bits signés, 127 + 1 devient -128. En JavaScript, les nombres sont des flottants doubles, mais les opérations bit à bit travaillent sur 32 bits signés, ce qui surprend parfois.</p>\n<h3>Virgule fixe et virgule flottante</h3>\n<p>Pour les nombres à décimales, deux approches existent. La <strong>virgule fixe</strong> réserve un nombre constant de chiffres après la virgule, par exemple des centimes stockés en entiers. La <strong>virgule flottante</strong> représente un nombre sous la forme signe × mantisse × 2 exposant, ce qui permet des valeurs très grandes ou très petites avec une précision relative à peu près constante.</p>\n<p>La norme <strong>IEEE 754</strong> définit les formats simple précision (32 bits) et double précision (64 bits). Un double consacre 1 bit au signe, 11 bits à l’exposant et 52 bits à la mantisse. Certains nombres décimaux, comme 0.1, n’ont pas de représentation exacte en base 2.</p>\n<pre><code>console.log(0.1 + 0.2)        // 0.30000000000000004\nconsole.log(0.1 + 0.2 === 0.3) // false\nconsole.log(Number.isInteger(0.3 / 0.1)) // false</code></pre>\n<p>La norme prévoit aussi des valeurs spéciales : l’infini, <code>NaN</code> (pas un nombre), et le zéro signé. Toute comparaison avec <code>NaN</code> renvoie <code>false</code> ; il faut utiliser <code>Number.isNaN()</code>.</p>\n<h3>Ce que ça change pour ton code</h3>\n<p>Pour comparer deux flottants, on vérifie qu’ils sont proches à une tolérance près plutôt que strictement égaux. Pour l’argent, on calcule en centimes entiers ou avec une bibliothèque décimale, jamais en flottants. Et avant d’écrire un calcul critique, on se demande toujours si le résultat peut dépasser la capacité du type.</p>",
  "glossary": [
    {
      "term": "Complément à deux",
      "definition": "Mode de représentation des entiers signés en binaire, où l’on inverse les bits puis ajoute 1 pour obtenir l’opposé."
    },
    {
      "term": "Débordement",
      "definition": "Situation où un calcul dépasse la capacité du type et produit une valeur incorrecte."
    },
    {
      "term": "Virgule flottante",
      "definition": "Représentation d’un nombre sous forme signe × mantisse × puissance de 2."
    },
    {
      "term": "IEEE 754",
      "definition": "Norme définissant les formats et règles de calcul des nombres à virgule flottante."
    },
    {
      "term": "Mantisse",
      "definition": "Partie significative des chiffres d’un nombre en virgule flottante."
    },
    {
      "term": "NaN",
      "definition": "Valeur spéciale signifiant « pas un nombre », produite par certaines opérations invalides."
    }
  ],
  "checklist": [
    {
      "position": 1,
      "label": "Je comprends pourquoi un entier signé sur 8 bits s’arrête à 127.",
      "required": true
    },
    {
      "position": 2,
      "label": "Je sais expliquer le complément à deux avec un petit exemple.",
      "required": true
    },
    {
      "position": 3,
      "label": "Je peux expliquer pourquoi 0.1 + 0.2 ne vaut pas exactement 0.3.",
      "required": true
    },
    {
      "position": 4,
      "label": "Je sais choisir entre flottant, entier en centimes et type décimal selon le contexte.",
      "required": true
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "channel": "yt",
    "channelLabel": "Mohamed Chiny",
    "title": "Norme IEEE 754 — nombres binaires à virgule flottante",
    "videoId": "PtFa7LhV96E"
  }
]$json$::jsonb,
  18, true
),
(
  'architecture-ordinateurs', 12, 'compilation-interpretation-execution', 'Compilation, interprétation et exécution',
  'Du code source au programme : compilateur, assembleur, éditeur de liens, interpréteur, bytecode et JIT.',
  $json${
  "html": "<h3>Du texte lisible à la machine</h3>\n<p>Ton code source est un texte. Le processeur, lui, ne comprend que ses instructions machine. Plusieurs outils peuvent faire la traduction :</p>\n<ol>\n<li>Le <strong>préprocesseur</strong> ou la première phase du compilateur traite les imports et certaines directives.</li>\n<li>Le <strong>compilateur</strong> analyse la syntaxe et le sens du programme, puis produit du code assembleur ou un fichier objet.</li>\n<li>L’<strong>assembleur</strong> traduit les instructions symboliques en code machine binaire.</li>\n<li>L’<strong>éditeur de liens</strong> rassemble les fichiers objets et les bibliothèques pour produire un exécutable.</li>\n</ol>\n<pre><code>main.c  ──compilation──▶  main.o\nutils.c ──compilation──▶  utils.o\n                              │\n                    éditeur de liens\n                              ▼\n                         programme</code></pre>\n<p>Avec un langage interprété, la traduction se fait à l’exécution : un programme appelé <strong>interpréteur</strong> lit le code source et exécute les opérations correspondantes. Le navigateur fait cela avec JavaScript grâce à un moteur qui compile aussi une partie du code en code machine par la technique dite <strong>JIT</strong> (compilation juste-à-temps).</p>\n<h3>Bytecode et machine virtuelle</h3>\n<p>Certains langages utilisent une étape intermédiaire : le code source est compilé en <strong>bytecode</strong>, un format plus simple que le texte mais indépendant du processeur. Une machine virtuelle interprète ou compile ce bytecode à l’exécution. C’est ce que font Java avec la JVM ou Python avec son bytecode <code>.pyc</code>.</p>\n<table>\n<thead><tr><th>Approche</th><th>Avantages</th><th>Limites</th></tr></thead>\n<tbody>\n<tr><td>Compilation anticipée</td><td>Démarrage rapide, erreurs détectées avant l’exécution</td><td>Exécutable spécifique à une plateforme</td></tr>\n<tr><td>Interprétation</td><td>Portabilité, cycle de développement court</td><td>Démarrage et recherche d’erreurs parfois plus tardifs</td></tr>\n<tr><td>Bytecode + JIT</td><td>Bon compromis portabilité et performance</td><td>Complexité du moteur, temps de chauffe</td></tr>\n</tbody>\n</table>\n<h3>Erreurs de compilation et d’exécution</h3>\n<p>Une erreur de compilation signale que le programme ne peut pas être traduit : syntaxe invalide, type incompatible, variable inconnue. Une erreur d’exécution arrive alors que le programme tourne : division par zéro, accès hors limites, fichier introuvable. Les langages à typage dynamique déplacent souvent ce contrôle au moment de l’exécution ; les tests automatisés deviennent alors un filet de sécurité essentiel.</p>\n<p>Savoir dans quelle phase se situe une erreur accélère énormément le débogage : lire le premier message d’un compilateur ou d’un linter, puis isoler le cas reproductible, vaut mieux que corriger au hasard.</p>",
  "glossary": [
    {
      "term": "Compilation",
      "definition": "Traduction d’un code source vers un autre format, généralement du code machine, avant exécution."
    },
    {
      "term": "Interpréteur",
      "definition": "Programme qui lit le code source et exécute ses instructions au moment de l’exécution."
    },
    {
      "term": "Assembleur",
      "definition": "Outil qui traduit les instructions symboliques du langage d’assemblage en code machine."
    },
    {
      "term": "Éditeur de liens",
      "definition": "Outil qui assemble fichiers objets et bibliothèques en un exécutable."
    },
    {
      "term": "Bytecode",
      "definition": "Code intermédiaire portable exécuté par une machine virtuelle."
    },
    {
      "term": "JIT",
      "definition": "Compilation juste-à-temps d’une portion de code pendant l’exécution."
    }
  ],
  "checklist": [
    {
      "position": 1,
      "label": "Je peux décrire la chaîne entre code source et exécutable.",
      "required": true
    },
    {
      "position": 2,
      "label": "Je différencie compilation anticipée, interprétation et JIT.",
      "required": true
    },
    {
      "position": 3,
      "label": "Je sais ce qu’est le bytecode et à quoi sert une machine virtuelle.",
      "required": true
    },
    {
      "position": 4,
      "label": "Je distingue une erreur de compilation d’une erreur d’exécution.",
      "required": true
    }
  ]
}$json$::jsonb,
  $json$[
  {
    "channel": "yt",
    "channelLabel": "Imad Barghach",
    "title": "S1-3 Compilation et interprétation",
    "videoId": "QhW8E-QY0yI"
  }
]$json$::jsonb,
  17, true
)
on conflict (course_id, chapter_number) do update set
  slug = excluded.slug, title = excluded.title, summary = excluded.summary,
  lesson_content = excluded.lesson_content, video_resources = excluded.video_resources,
  estimated_minutes = excluded.estimated_minutes, published = excluded.published, updated_at = now();
