/**
 * import-content.js
 * Génère un fichier SQL d'insertion du contenu pédagogique Shift180.
 *
 * Usage:
 *   node scripts/import-content.js
 *
 * Ce script lit les fichiers JS de `content/shift180-source` (ou du dossier
 * passé en argument) et génère un fichier `import-content.sql` contenant les
 * INSERT pour les 180 jours et leurs items de checklist.
 *
 * Ensuite, exécute ce fichier dans l'éditeur SQL de ton dashboard Supabase.
 */

import { readFileSync, writeFileSync } from 'fs'
import path from 'path'

const PERSONNEL_DIR = path.resolve(process.argv[2] || 'content/shift180-source')

// ── Lecture des fichiers JS du contenu pédagogique ──────────────────────────

function readJsObject(filePath, varName) {
  const content = readFileSync(filePath, 'utf-8')
  const match = content.match(new RegExp(`window\\.${varName}\\s*=\\s*(\\{[\\s\\S]*\\});?`))
  if (!match) {
    throw new Error(`Impossible de parser ${varName} depuis ${filePath}`)
  }
  return eval(`(${match[1]})`)
}

// ── Échappement SQL (dollar-quoted strings : tout littéral, pas d'échappement) ─

function sqlStr(v) {
  const s = String(v)
  // Délimiteur dollar unique pour éviter les collisions avec le contenu
  return '$s$' + s + '$s$'
}

function sqlJson(v) {
  return sqlStr(JSON.stringify(v))
}

// ── Parsing du plan des 180 jours (data.js) ─────────────────────────────────

function parsePlan() {
  const content = readFileSync(path.join(PERSONNEL_DIR, 'data.js'), 'utf-8')
  const RAW = content.match(/const RAW = `([\s\S]*?)`;/)[1]
  const DAYS = []
  RAW.split('\n').forEach(l => {
    if (!l.trim()) return
    const [r, t] = l.split('|')
    const [a, b = a] = r.split('-').map(Number)
    for (let d = a; d <= b; d++) {
      DAYS.push({
        n: d,
        title: a === b ? t : `${t} (${d - a + 1}/${b - a + 1})`,
        month: Math.floor((d - 1) / 30) + 1
      })
    }
  })
  return DAYS
}

// ── Fonction generic() du data.js ───────────────────────────────────────────

function genericFn(D) {
  const q = encodeURIComponent(D.title)
  return {
    t: `<div class="keepnote">📌 Sujet du jour : <b>${D.title}</b> — fiche au canevas académique (définition → mécanisme → pratique → vérification).</div>
<h3>1. Découvrir — la définition à posséder (25 min)</h3>
<p>Cherche la référence officielle (MDN, doc Node.js, MongoDB Manual, docs Git) et prends tes notes sous ce triplet :</p>
<ul>
<li><b>Définition.</b> Qu'est-ce que <code>${D.title}</code>, en deux phrases, avec les mots du domaine ?</li>
<li><b>Mécanisme.</b> Comment ça marche sous le capot — entrées, traitement, sorties, ordre d'exécution.</li>
<li><b>Limites.</b> Dans quels cas ne PAS l'utiliser, et quelles erreurs classiques l'accompagnent.</li>
</ul>
<h3>2. Faire — 3 exemples croissants (40 min)</h3>
<ol>
<li><b>Trivial</b> : l'exemple minimum qui démontre le mécanisme.</li>
<li><b>Instrumenté</b> : le même, avec options/conditions et une erreur déclenchée volontairement pour lire le message.</li>
<li><b>Personnel</b> : un exemple de ta propre invention, connecté aux jours précédents.</li>
</ol>
<h3>3. Consolider — la vérification (25 min)</h3>
<ul>
<li><b>Jeu de questions</b> : quand utiliser <code>${D.title}</code>, quand s'en abstenir, quel piège éviter ?</li>
<li><b>Oral</b> : explique la notion à voix haute en 5 phrases.</li>
<li><b>Bilan</b> : note 1 acquis + 1 point à revoir dans le journal de bord.</li>
</ul>
<h3>4. Pratique selon le jour</h3>
<ul>
<li><b>Frontend</b> : fais-le dans l'éditeur ci-dessous, aperçu à l'appui.</li>
<li><b>Node, Git, MongoDB</b> : fais-le en local dans un terminal.</li>
<li><b>Jours « projet »</b> : découpe en 3-4 étapes, valide un fichier/déploiement fonctionnel à chaque étape.</li>
</ul>
<p><small style="color:var(--muted)">📚 Sources recommandées : doc officielle du sujet · MDN · OpenClassrooms · Cisco NetAcad.</small></p>
<div class="keepnote">🙂 Ce jour sans cours pré-écrit attend son enrichissement : complète-le au fil de ta progression.</div>`,
    s: `// Espace d'essai — ${D.title}\nconsole.log("Nouveau départ !");\n\n// Décris ce que tu apprends aujourd'hui :`,
    x: [
      'Écrire la définition + le mécanisme + 1 limite, avec tes mots',
      'Écrire 3 exemples personnels croissants sur le sujet',
      'Casser un exemple volontairement et lire l\'erreur',
      'Résumer la notion en 5 phrases, à voix haute',
      'Consigner une source sérieuse (doc officielle) DANS les notes du jour'
    ]
  }
}

// ── Construction du contenu de leçon ────────────────────────────────────────

function buildLessonContent(dayNum, dayTitle, lessons, genericFn) {
  const lesson = lessons[dayNum]
  if (lesson) {
    const checklistItems = []
    if (lesson.x) {
      lesson.x.forEach((item, i) => {
        checklistItems.push({ position: i + 1, label: item, required: true })
      })
    }
    if (lesson.pc && lesson.pc.steps) {
      lesson.pc.steps.forEach((step, i) => {
        checklistItems.push({ position: checklistItems.length + 1, label: step, required: true })
      })
    }
    return {
      title: dayTitle || `Leçon ${dayNum}`,
      summary: `Cours détaillé du jour ${dayNum}, importé depuis Shift180 personnel.`,
      html: lesson.t || '',
      starter_code: lesson.s || `// Ton espace de pratique\n`,
      code_language: 'html',
      checklist_items: checklistItems,
      published: true
    }
  } else {
    const D = { n: dayNum, title: `Leçon ${dayNum}`, month: Math.floor((dayNum - 1) / 30) + 1 }
    const gen = genericFn(D)
    return {
      title: D.title,
      summary: `Cours du jour ${dayNum} — canevas académique (définition → mécanisme → pratique → vérification).`,
      html: gen.t,
      starter_code: gen.s,
      code_language: 'html',
      checklist_items: gen.x.map((item, i) => ({ position: i + 1, label: item, required: true })),
      published: true
    }
  }
}

// ── Main ────────────────────────────────────────────────────────────────────

async function main() {
  console.log('🚀 Génération du fichier SQL d\'import Shift180...')

  const days = parsePlan()
  console.log(`📚 ${days.length} jours trouvés dans le plan`)

  // Charger les leçons détaillées
  const lessonFileMap = {
    'lessons-d1-15': 'LESSONS_D1',
    'lessons-d16-30': 'LESSONS_D2',
    'lessons-d31-45': 'LESSONS_D3',
    'lessons-d46-60': 'LESSONS_D4'
  }
  const allLessons = {}
  for (const [f, varName] of Object.entries(lessonFileMap)) {
    try {
      const lessons = readJsObject(path.join(PERSONNEL_DIR, `${f}.js`), varName)
      Object.assign(allLessons, lessons)
      console.log(`   ✓ ${f}.js chargé (${varName})`)
    } catch (e) {
      console.warn(`   ⚠️  ${f}.js non trouvé ou non parsable: ${e.message}`)
    }
  }

  // Générer le SQL
  let sql = `-- Shift180 — Import du contenu pédagogique (180 jours)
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
`

  const dayInserts = []
  const checklistInserts = []

  for (const day of days) {
    const lesson = buildLessonContent(day.n, day.title, allLessons, genericFn)

    // Générer un UUID déterministe pour chaque jour
    const dayId = `gen_random_uuid()` // sera généré par PostgreSQL

    dayInserts.push(`
  INSERT INTO public.learning_days (day_number, month_number, title, summary, lesson_content, video_url, code_language, starter_code, expected_output, published, created_at, updated_at)
  VALUES (
    ${day.n},
    ${day.month},
    ${sqlStr(lesson.title)},
    ${sqlStr(lesson.summary)},
    ${sqlJson({ html: lesson.html, glossary: [], checklist: lesson.checklist_items.map(c => ({ position: c.position, label: c.label, required: c.required })) })},
    NULL,
    ${sqlStr(lesson.code_language)},
    ${sqlStr(lesson.starter_code)},
    NULL,
    true,
    now(),
    now()
  ) RETURNING id, day_number;`)

    // Collecter les checklist items avec l'id du jour (sera résolu par RETURNING)
    // On utilise une approche avec CTE pour lier les checklist au jour inséré
  }

  sql += dayInserts.join('\n')

  // 2.5. Remplir l'index privé des jours (nécessaire pour syncProgress)
  sql += `

-- 2.5. Insérer dans l'index privé des jours (cascade supprimé par le DELETE ci-dessus)
`
  for (const day of days) {
    sql += `
  INSERT INTO public.learning_day_index (id, day_number, month_number)
  SELECT id, ${day.n}, ${day.month}
  FROM public.learning_days
  WHERE day_number = ${day.n};`
  }

  // 3. Insérer les items de checklist (liés par day_number)
  sql += `

-- 3. Insérer les items de checklist (liés par day_number)
`
  for (const day of days) {
    const lesson = buildLessonContent(day.n, day.title, allLessons, genericFn)
    for (const item of lesson.checklist_items) {
      sql += `
  INSERT INTO public.learning_checklist_items (learning_day_id, position, label, required)
  SELECT id, ${item.position}, ${sqlStr(item.label)}, ${item.required}
  FROM public.learning_days
  WHERE day_number = ${day.n};`
    }
  }

  sql += `

-- 4. Vérification
SELECT day_number, title, month_number, published FROM public.learning_days ORDER BY day_number;
SELECT COUNT(*) as total_jours FROM public.learning_days;
SELECT COUNT(*) as total_index FROM public.learning_day_index;
SELECT COUNT(*) as total_checklist FROM public.learning_checklist_items;
`

  const outPath = path.resolve('import-content.sql')
  writeFileSync(outPath, sql, 'utf-8')
  console.log(`\n✅ Fichier SQL généré: ${outPath}`)
  console.log(`   → ${days.length} jours et leurs items de checklist`)
  console.log(`\n📋 Ensuite : exécute ce fichier dans l'éditeur SQL de ton dashboard Supabase.`)
}

main().catch(err => {
  console.error('❌ Erreur fatale:', err)
  process.exit(1)
})