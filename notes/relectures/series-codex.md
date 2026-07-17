## Passe 0 — provenance

SHA : `2330a69723d903d1a4b48e2871bb4980e58bb811`

Fichiers lus intégralement :

1. `src/pages/maths/partie-v/series.mdx` — 247 lignes — « Sommer une infinité de termes sans rien inventer ».
2. `src/pages/maths/partie-ii/arithmetique-de-n.mdx` — 255 lignes — « Qu'est-ce que 2 + 2 ? ».
3. `src/pages/maths/partie-v/suites-limites.mdx` — 310 lignes — « L'analyse commence — et elle ne coûte aucun axiome ».
4. `src/pages/maths/methodologie.mdx` — 54 lignes — « Les quatre niveaux ».
5. `src/pages/maths/comment-lire.mdx` — 100 lignes — « Les encadrés “Hypothèses de départ” ».
6. `src/data/maths/glossary.ts` — 99 lignes — aucun titre Markdown ; première rubrique interne : « Partie I : méthode axiomatique et ensembles ».

Je n’ai consulté ni le web, ni l’historique Git, ni aucun fichier extérieur au corpus.

Les `<Prereq>` de `series.mdx` résolvent bien vers les deux dépendances annoncées. Le renvoi inverse existe notamment lorsque `suites-limites.mdx` annonce les séries comme chapitre suivant. Le contrôle sémantique bidirectionnel révèle toutefois une incohérence bloquante.

1. « `alors |a_n b_n| \le M |b_n|` » ([suites-limites.mdx:172](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:172)) et « `|\ell' - v_n|/(|v_n|\,|\ell'|)` » ([suites-limites.mdx:182](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:182)) → ces deux étapes utilisent tacitement la multiplicativité `|xy|=|x||y|`. Or le chapitre relu présente ensuite celle-ci comme « un fait de plus […] à ajouter aux trois du chapitre précédent » ([series.mdx:64](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/series.mdx:64)), puis invoque les opérations sur les limites issues de ce chapitre précédent ([series.mdx:68](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/series.mdx:68)). La dépendance est donc circulaire : le chapitre 18 emploie un fait que le chapitre 19 prétend établir pour la première fois, tandis que le chapitre 19 réutilise les théorèmes du chapitre 18.

   Proposition minimale : ajouter au passage définissant la valeur absolue dans `suites-limites.mdx` :

   > La valeur absolue est aussi multiplicative. Si \(x,y\geq0\), alors \(|xy|=xy=|x||y|\). Si \(x\geq0>y\), alors \(|xy|=-xy=x(-y)=|x||y|\) ; le cas \(y\geq0>x\) est symétrique. Enfin, si \(x,y<0\), alors \(xy>0\) et \(|xy|=xy=(-x)(-y)=|x||y|\).

   Puis remplacer dans `series.mdx` « Un fait de plus […] à ajouter » par :

   > Rappelons enfin un quatrième fait, démontré au chapitre précédent : la valeur absolue est multiplicative, \(|xy|=|x|\,|y|\).

**Passe 0 : 1 incohérence bloquante.**

Conformément à la consigne « la moindre incohérence = tu t’arrêtes », les passes A à E, les points de style et la hiérarchisation finale n’ont pas été engagés. Priorité unique : rompre cette dépendance circulaire, puis reprendre la relecture depuis la passe 0.