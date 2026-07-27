# Rapport — arrêt à la passe 0

## Passe 0 — Provenance

SHA du dépôt : `cdfe899203488b0c26225984e62ff0a30ec7f5d1`

Fichiers lus, et aucun autre :

| Fichier | Lignes | Premier titre de section |
|---|---:|---|
| [godel.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/godel.mdx:1) | 176 | « Faire des mathématiques *sur* les mathématiques » |
| [methode-axiomatique.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-i/methode-axiomatique.mdx:1) | 218 | « Pourquoi commencer par poser des règles du jeu » |
| [arithmetique.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:1) | 219 | « Le plus vieux chapitre, et le plus vivant » |
| [denombrables.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iii/denombrables.mdx:1) | 170 | « Dénombrable : l'infini que l'on peut mettre en file » |
| [diagonale-cantor.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iii/diagonale-cantor.mdx:1) | 163 | « Tout serait-il dénombrable ? » |
| [hypothese-continu.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iii/hypothese-continu.mdx:1) | 122 | « La question laissée ouverte » |
| [methodologie.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/methodologie.mdx:1) | 54 | « Les quatre niveaux » |
| [comment-lire.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/comment-lire.mdx:1) | 100 | « Les encadrés “Hypothèses de départ” » |
| [glossary.ts](/home/sfaurite/projets/cqfd/src/data/maths/glossary.ts:1) | 99 | Aucun titre de section ; premier regroupement commenté : « Partie I : méthode axiomatique et ensembles » |

Les six occurrences de `<Prereq>` de la page visent cinq routes distinctes. Toutes les cibles existent et contiennent bien le résultat annoncé : définition d’une démonstration, factorisation unique, dénombrabilité des suites finies, diagonale de Cantor et indécidabilité de CH.

Le contrôle des renvois retour et de leur portée échoue toutefois sur trois incohérences.

1. « la partie VI […] citera précisément les théorèmes employés ici » ([hypothese-continu.mdx, ligne 54](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iii/hypothese-continu.mdx:54)) → La page relue ne cite ni le méta-théorème de Gödel sur CH ni celui de Cohen. Sa seule reprise de CH est l’analogie « Exactement le statut de CH dans ZFC » ([godel.mdx, lignes 166–168](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/godel.mdx:166)). La dette annoncée n’est donc pas soldée → Proposition minimale à ajouter après cette analogie : « **Dette du chapitre sur CH, soldée :** son indépendance repose sur deux méta-théorèmes distincts, cités là-bas — Gödel, *The Consistency of the Continuum Hypothesis* (1940), puis Cohen, *Set Theory and the Continuum Hypothesis* (1966) — et non sur le premier théorème d’incomplétude. »

2. « Si \(T\) est cohérent […], alors \(T\) ne démontre pas […] \(\mathrm{Coh}(T)\) » ([godel.mdx, ligne 126](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/godel.mdx:126)) → Deux paragraphes plus bas, la condition disparaît : « **ZF ne démontre pas Con(ZF)** », puis « le méta-théorème “ZF ⊬ Con(ZF)” […] est parfaitement démontré » ([godel.mdx, lignes 132–138](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/godel.mdx:132)). Le chapitre 1 conservait pourtant correctement l’antécédent : « **Si ZF est cohérent**, alors… » ([methode-axiomatique.mdx, ligne 200](/home/sfaurite/projets/cqfd/src/pages/maths/partie-i/methode-axiomatique.mdx:200)) → Proposition minimale : « ZF est récursivement axiomatisable et contient l’arithmétique : **si ZF est cohérent**, le second théorème s’y applique et donne \(ZF\nvdash\mathrm{Con}(ZF)\). » Puis, ligne 138 : « le méta-théorème conditionnel “si ZF est cohérent, \(ZF\nvdash\mathrm{Con}(ZF)\)” ».

3. « l’énoncé \(G\) […] se trouve être vrai […] si le système est cohérent » ([methode-axiomatique.mdx, ligne 174](/home/sfaurite/projets/cqfd/src/pages/maths/partie-i/methode-axiomatique.mdx:174)) et « tout système cohérent […] contient des énoncés vrais indémontrables » ([glossary.ts, ligne 92](/home/sfaurite/projets/cqfd/src/data/maths/glossary.ts:92)) → La page relue affirme au contraire qu’il faut ajouter la **correction vis-à-vis de \(\mathbb N\)** pour conclure à la vérité, et que sans elle « on garde l’indémontrabilité, mais plus la vérité » ([godel.mdx, lignes 110–116](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/godel.mdx:110)). Le corpus donne donc deux portées incompatibles → Proposition minimale d’harmonisation : « Tout système cohérent, récursivement axiomatisable et assez riche est incomplet ; **s’il est en outre correct vis-à-vis de \(\mathbb N\)**, la construction fournit un énoncé vrai dans \(\mathbb N\) mais indémontrable. »

**Passe 0 : 3 incohérences.**

Conformément à « la moindre incohérence = tu t’arrêtes », les passes A, B, C, D et E n’ont pas été ouvertes. Aucun point de style n’a été relevé et aucune modification n’a été apportée.

Priorité : corriger d’abord la disparition de l’hypothèse de cohérence, puis harmoniser la portée sémantique de « vrai mais indémontrable », enfin solder explicitement le renvoi retour du chapitre sur CH.