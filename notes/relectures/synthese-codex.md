# Rapport — arrêt en passe 0

SHA du dépôt : `cdfe899203488b0c26225984e62ff0a30ec7f5d1`.

Aucun recours au Web, à l’historique Git ou à une autre source.

## Provenance des fichiers lus

| Fichier | Lignes | Premier titre de section |
|---|---:|---|
| `src/pages/maths/partie-vi/synthese.mdx` | 120 | Le chapitre-miroir |
| `src/pages/maths/partie-i/methode-axiomatique.mdx` | 218 | Pourquoi commencer par poser des règles du jeu |
| `src/pages/maths/partie-i/ensembles-zf.mdx` | 183 | Le sol de tout l'édifice |
| `src/pages/maths/partie-ii/entiers-naturels.mdx` | 208 | L'idée : chaque nombre est l'ensemble de ceux d'avant |
| `src/pages/maths/partie-ii/arithmetique-de-n.mdx` | 255 | Qu'est-ce que 2 + 2 ? |
| `src/pages/maths/partie-ii/entiers-relatifs.mdx` | 258 | Une soustraction qui n'existe pas encore |
| `src/pages/maths/partie-ii/rationnels.mdx` | 215 | La division en attente |
| `src/pages/maths/partie-ii/reels-dedekind.mdx` | 395 | Le dernier pas : combler les trous de ℚ |
| `src/pages/maths/partie-ii/complexes.mdx` | 206 | Le scandale des « imaginaires » |
| `src/pages/maths/partie-iii/equipotence.mdx` | 154 | Peut-on compter l'infini ? |
| `src/pages/maths/partie-iii/denombrables.mdx` | 170 | Dénombrable : l'infini que l'on peut mettre en file |
| `src/pages/maths/partie-iii/diagonale-cantor.mdx` | 163 | Tout serait-il dénombrable ? |
| `src/pages/maths/partie-iii/hypothese-continu.mdx` | 122 | La question laissée ouverte |
| `src/pages/maths/partie-iv/groupes.mdx` | 257 | L'algèbre, ou l'art de ne démontrer qu'une fois |
| `src/pages/maths/partie-iv/arithmetique.mdx` | 219 | Le plus vieux chapitre, et le plus vivant |
| `src/pages/maths/partie-iv/anneaux-corps.mdx` | 172 | Deux fils qui se rejoignent |
| `src/pages/maths/partie-iv/polynomes.mdx` | 194 | Un polynôme n'est pas une expression |
| `src/pages/maths/partie-v/suites-limites.mdx` | 310 | L'analyse commence — et elle ne coûte aucun axiome |
| `src/pages/maths/partie-v/continuite.mdx` | 259 | Une fonction n'est pas un dessin |
| `src/pages/maths/partie-v/derivation.mdx` | 234 | La pente d'un instant |
| `src/pages/maths/partie-v/integrale.mdx` | 255 | L'aire : la construire, pas la supposer |
| `src/pages/maths/partie-v/series.mdx` | 247 | Sommer une infinité de termes sans rien inventer |
| `src/pages/maths/partie-v/exponentielle.mdx` | 253 | La définition qui contient tout |
| `src/pages/maths/partie-vi/godel.mdx` | 176 | Faire des mathématiques *sur* les mathématiques |
| `src/pages/maths/partie-vi/axiome-du-choix.mdx` | 137 | Le neuvième axiome |
| `src/pages/maths/partie-vi/grandes-conjectures.mdx` | 103 | Le chapitre du badge jaune |
| `src/pages/maths/methodologie.mdx` | 54 | Les quatre niveaux |
| `src/pages/maths/comment-lire.mdx` | 100 | Les encadrés « Hypothèses de départ » |
| `src/data/maths/glossary.ts` | 99 | Aucun titre de section Markdown |

Les 26 cibles distinctes de `<Prereq>` existent. La vérification sémantique dans le sens retour échoue toutefois.

## Incohérence bloquante

1. [synthese.mdx:78](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/synthese.mdx:78) — « Gödel (1938) et Cohen (1963) : ni CH ni sa négation ne se démontrent dans ZFC. »

   → Le théorème source porte explicitement l’hypothèse : « **Si ZF est cohérente**, CH n’est ni démontrable ni réfutable à partir de ZFC » ([hypothese-continu.mdx:97](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iii/hypothese-continu.mdx:97)). La même page précise que cette clause est « essentielle », puisqu’une théorie incohérente démontre tout ([hypothese-continu.mdx:105](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iii/hypothese-continu.mdx:105)). La synthèse a donc perdu une hypothèse et affirme un résultat plus fort que sa dépendance. Ce n’est pas un constat-frontière.

   → Proposition minimale :

   > <Prereq href="/maths/partie-iii/hypothese-continu">Chapitre 13</Prereq> — Gödel (1938) et Cohen (1963) : **si ZF est cohérente**, ni CH ni sa négation ne se démontrent dans ZFC.

**Passe 0 : 1 incohérence bloquante.**

Conformément à « la moindre incohérence = tu t’arrêtes », les passes A, B, C, D et E n’ont pas été ouvertes. Aucun point de style ni aucune priorité secondaire n’a été recherché.

**Priorité unique : P0 — rétablir l’hypothèse de cohérence à la ligne 78, puis recommencer la relecture depuis la passe 0.**