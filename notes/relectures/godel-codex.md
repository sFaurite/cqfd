## Passe 0 — provenance

SHA du dépôt : `2330a69723d903d1a4b48e2871bb4980e58bb811`

Fichiers lus intégralement :

- [godel.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/godel.mdx:1) — 176 lignes — premier titre : `## Faire des mathématiques *sur* les mathématiques`
- [methode-axiomatique.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-i/methode-axiomatique.mdx:1) — 218 lignes — premier titre : `## Pourquoi commencer par poser des règles du jeu`
- [arithmetique.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:1) — 219 lignes — premier titre : `## Le plus vieux chapitre, et le plus vivant`
- [denombrables.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iii/denombrables.mdx:1) — 170 lignes — premier titre : `## Dénombrable : l'infini que l'on peut mettre en file`
- [diagonale-cantor.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iii/diagonale-cantor.mdx:1) — 163 lignes — premier titre : `## Tout serait-il dénombrable ?`
- [hypothese-continu.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iii/hypothese-continu.mdx:1) — 122 lignes — premier titre : `## La question laissée ouverte`
- [methodologie.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/methodologie.mdx:1) — 54 lignes — premier titre : `## Les quatre niveaux`
- [comment-lire.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/comment-lire.mdx:1) — 100 lignes — premier titre : `## Les encadrés « Hypothèses de départ »`
- [glossary.ts](/home/sfaurite/projets/cqfd/src/data/maths/glossary.ts:1) — 99 lignes — aucun titre de section Markdown : module TypeScript.

Les cinq chemins `<Prereq>` distincts de `godel.mdx` existent. Les renvois sortants vers la définition d’une démonstration, la factorisation unique, les suites finies, la diagonale de Cantor et CH atteignent bien les passages annoncés. Le contrôle inverse révèle toutefois une incohérence bloquante.

1. « **Dette métamathématique, assumée :** donner un sens précis à “théorie”, “preuve”, “satisfaction” exigerait un langage formel que ce cours n'a pas construit — la partie VI le bâtira. » ([hypothese-continu.mdx, ligne 54](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iii/hypothese-continu.mdx:54))  
   → Le renvoi promet une construction précise du langage formel et des notions de théorie, preuve et satisfaction. Or la page d’arrivée introduit seulement le codage et `Dem` informellement ([godel.mdx, lignes 44–50](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/godel.mdx:44)), puis donne explicitement une « esquisse honnête » de la substitution ([ligne 74](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/godel.mdx:74)). Elle ne définit ni langage formel, ni théorie, ni satisfaction. La dette annoncée n’est donc pas soldée au lieu indiqué.  
   → Proposition minimale, dans `hypothese-continu.mdx` :  
   « **Dette métamathématique, assumée :** donner un sens entièrement formel à “théorie”, “preuve” et “satisfaction” exigerait un appareil que ce cours ne construira pas. La partie VI en donnera les ressorts arithmétiques et citera précisément les théorèmes employés ici. »

**Passe 0 : 1 incohérence bloquante.**

Conformément à la consigne « la moindre incohérence = tu t’arrêtes », les passes A à E n’ont pas été ouvertes. Aucun constat mathématique, de badge, de formation ensembliste, de vocabulaire ou de style n’est donc émis.

Priorité unique : réparer ce renvoi, puis reprendre la relecture depuis la passe 0.