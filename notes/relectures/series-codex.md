## Rapport interrompu — passe 0

SHA annoncé puis revérifié : `cdfe899203488b0c26225984e62ff0a30ec7f5d1`.

### Fichiers lus

1. [series.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/series.mdx:15) — 247 lignes — premier titre : « Sommer une infinité de termes sans rien inventer ».
2. [arithmetique-de-n.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-ii/arithmetique-de-n.mdx:16) — 255 lignes — premier titre : « Qu'est-ce que 2 + 2 ? ».
3. [suites-limites.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:16) — 310 lignes — premier titre : « L'analyse commence — et elle ne coûte aucun axiome ».
4. [methodologie.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/methodologie.mdx:17) — 54 lignes — premier titre : « Les quatre niveaux ».
5. [comment-lire.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/comment-lire.mdx:25) — 100 lignes — premier titre : « Les encadrés “Hypothèses de départ” ».
6. [glossary.ts](/home/sfaurite/projets/cqfd/src/data/maths/glossary.ts) — 99 lignes — aucun titre de section Markdown.

Les `<Prereq>` du chapitre cible se résolvaient correctement vers les deux dépendances annoncées ; le renvoi retour de `suites-limites.mdx` vers les séries et les entrées « Série » et « Nombre e » du glossaire étaient cohérents.

### Constat bloquant

1. Citation observée initialement dans `glossary.ts:66` : « Pour a et b > 0 » → lors du contrôle final, [la même ligne](/home/sfaurite/projets/cqfd/src/data/maths/glossary.ts:66) disait « Pour a ∈ ℤ et b > 0 ». La ligne 92 a également changé, tandis que `git rev-parse HEAD` est resté identique → le corpus a été modifié sans nouveau commit pendant la relecture ; les constats établis sur le premier état ne peuvent donc pas être certifiés sur l’état courant → proposition minimale : figer les modifications du dépôt, puis relancer intégralement l’audit depuis la passe 0.

**Passe 0 : 1 incohérence bloquante. Arrêt obligatoire.**

Les passes A à E ne sont pas rapportées : conformément à la consigne, elles ne peuvent pas être validées après une incohérence de provenance. Aucun fichier n’a été modifié, et ni le web ni l’historique Git n’ont été consultés.

Points de style : aucun examen émis.

Priorité unique : **P0 — stabiliser le corpus, puis recommencer la relecture.**