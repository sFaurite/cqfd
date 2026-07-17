## Passe 0 — provenance

SHA du dépôt : `2330a69723d903d1a4b48e2871bb4980e58bb811`.

Aucun accès au Web ni à l’historique Git. Tous les `<Prereq>` de la synthèse correspondent à un fichier existant du corpus autorisé.

| Fichier lu | Lignes | Premier titre de section |
|---|---:|---|
| `src/pages/maths/partie-vi/synthese.mdx` | 120 | `## Le chapitre-miroir` |
| `src/pages/maths/partie-i/ensembles-zf.mdx` | 183 | `## Le sol de tout l'édifice` |
| `src/pages/maths/partie-i/methode-axiomatique.mdx` | 218 | `## Pourquoi commencer par poser des règles du jeu` |
| `src/pages/maths/partie-ii/arithmetique-de-n.mdx` | 255 | `## Qu'est-ce que 2 + 2 ?` |
| `src/pages/maths/partie-ii/complexes.mdx` | 206 | `## Le scandale des « imaginaires »` |
| `src/pages/maths/partie-ii/entiers-naturels.mdx` | 208 | `## L'idée : chaque nombre est l'ensemble de ceux d'avant` |
| `src/pages/maths/partie-ii/entiers-relatifs.mdx` | 258 | `## Une soustraction qui n'existe pas encore` |
| `src/pages/maths/partie-ii/rationnels.mdx` | 215 | `## La division en attente` |
| `src/pages/maths/partie-ii/reels-dedekind.mdx` | 395 | `## Le dernier pas : combler les trous de ℚ` |
| `src/pages/maths/partie-iii/denombrables.mdx` | 170 | `## Dénombrable : l'infini que l'on peut mettre en file` |
| `src/pages/maths/partie-iii/diagonale-cantor.mdx` | 163 | `## Tout serait-il dénombrable ?` |
| `src/pages/maths/partie-iii/equipotence.mdx` | 154 | `## Peut-on compter l'infini ?` |
| `src/pages/maths/partie-iii/hypothese-continu.mdx` | 122 | `## La question laissée ouverte` |
| `src/pages/maths/partie-iv/anneaux-corps.mdx` | 172 | `## Deux fils qui se rejoignent` |
| `src/pages/maths/partie-iv/arithmetique.mdx` | 219 | `## Le plus vieux chapitre, et le plus vivant` |
| `src/pages/maths/partie-iv/groupes.mdx` | 257 | `## L'algèbre, ou l'art de ne démontrer qu'une fois` |
| `src/pages/maths/partie-iv/polynomes.mdx` | 194 | `## Un polynôme n'est pas une expression` |
| `src/pages/maths/partie-v/continuite.mdx` | 259 | `## Une fonction n'est pas un dessin` |
| `src/pages/maths/partie-v/derivation.mdx` | 234 | `## La pente d'un instant` |
| `src/pages/maths/partie-v/exponentielle.mdx` | 253 | `## La définition qui contient tout` |
| `src/pages/maths/partie-v/integrale.mdx` | 255 | `## L'aire : la construire, pas la supposer` |
| `src/pages/maths/partie-v/series.mdx` | 247 | `## Sommer une infinité de termes sans rien inventer` |
| `src/pages/maths/partie-v/suites-limites.mdx` | 310 | `## L'analyse commence — et elle ne coûte aucun axiome` |
| `src/pages/maths/partie-vi/axiome-du-choix.mdx` | 137 | `## Le neuvième axiome` |
| `src/pages/maths/partie-vi/godel.mdx` | 176 | `## Faire des mathématiques *sur* les mathématiques` |
| `src/pages/maths/partie-vi/grandes-conjectures.mdx` | 103 | `## Le chapitre du badge jaune` |
| `src/pages/maths/methodologie.mdx` | 54 | `## Les quatre niveaux` |
| `src/pages/maths/comment-lire.mdx` | 100 | `## Les encadrés « Hypothèses de départ »` |
| `src/data/maths/glossary.ts` | 99 | Aucun titre de section : module TypeScript |

### Incohérence bloquante

1. « **“Rien utilisé sans être posé ou déduit.” C'est exactement la partition des colonnes 1 et 2 : tout énoncé du cours est, ou bien dans la petite pile des admis, ou bien dans le continent des démontrés. Aucun troisième tiroir.** » ([synthese.mdx:111](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/synthese.mdx:111))  
→ Le renvoi inverse au chapitre 1 échoue par changement de quantificateur. La promesse originale porte sur ce qui est **utilisé** : « rien ne sera jamais utilisé sans être […] posé […] ou […] déduit » ([methode-axiomatique.mdx:24](/home/sfaurite/projets/cqfd/src/pages/maths/partie-i/methode-axiomatique.mdx:24)). La synthèse la transforme en une assertion sur **tout énoncé du cours**. Cette assertion contredit immédiatement les colonnes 3 et 4, qui contiennent précisément des énoncés ni admis comme vrais ni démontrés dans le cadre considéré — notamment les sept indécidables annoncés ligne 74 et les conjectures ligne 99.  
→ Proposition minimale : « **“Rien utilisé sans être posé ou déduit.” Tout ingrédient employé dans une déduction du cours appartient à l’une des deux premières colonnes : il est soit posé au grand jour, soit démontré. Les colonnes 3 et 4 recensent au contraire ce que le cadre ne tranche pas, ou ce que personne n’a encore tranché.** »

**Passe 0 : 1 incohérence bloquante.**

Conformément à l’instruction « la moindre incohérence = tu t’arrêtes », les passes A à E n’ont pas été ouvertes. Aucun constat de fond, de badge, de formation ensembliste, de vocabulaire ou de style n’est donc émis, et aucune priorité secondaire n’est proposée avant correction de ce blocage.