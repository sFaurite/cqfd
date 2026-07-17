# Passe 0 — provenance

SHA du dépôt : `2330a69723d903d1a4b48e2871bb4980e58bb811`

Fichiers lus ou inspectés avant l’arrêt :

1. `src/pages/maths/partie-vi/axiome-du-choix.mdx` — 137 lignes — « Le neuvième axiome »
2. `src/pages/maths/partie-v/suites-limites.mdx` — 310 lignes — « L'analyse commence — et elle ne coûte aucun axiome »
3. `src/pages/maths/partie-i/methode-axiomatique.mdx` — 218 lignes — « Pourquoi commencer par poser des règles du jeu »
4. `src/pages/maths/partie-ii/entiers-naturels.mdx` — 208 lignes — « L'idée : chaque nombre est l'ensemble de ceux d'avant »
5. `src/pages/maths/partie-iii/denombrables.mdx` — 170 lignes — « Dénombrable : l'infini que l'on peut mettre en file »
6. `src/pages/maths/partie-v/continuite.mdx` — 259 lignes — « Une fonction n'est pas un dessin »
7. `src/pages/maths/partie-v/integrale.mdx` — 255 lignes — « L'aire : la construire, pas la supposer »
8. `src/pages/maths/partie-iii/equipotence.mdx` — 154 lignes — « Peut-on compter l'infini ? »
9. `src/pages/maths/partie-i/relations-fonctions.mdx` — 150 lignes — « Relier les objets entre eux »
10. `src/pages/maths/partie-i/ensembles-zf.mdx` — 183 lignes — « Le sol de tout l'édifice »
11. `src/pages/maths/partie-iii/hypothese-continu.mdx` — 122 lignes — « La question laissée ouverte »
12. `src/pages/maths/methodologie.mdx` — 54 lignes — « Les quatre niveaux »
13. `src/pages/maths/comment-lire.mdx` — 100 lignes — « Les encadrés “Hypothèses de départ” »
14. `src/data/maths/glossary.ts` — 99 lignes — aucun titre de section Markdown

## Incohérence bloquante

1. `src/pages/maths/methodologie.mdx`, ligne 53 : « `cf. <a href="/maths/partie-i/methode-axiomatique">Gödel</a>` » → le libellé « Gödel » renvoie vers le chapitre de méthode axiomatique, alors que le glossaire dirige dans l’autre sens les entrées relatives à Gödel vers `/maths/partie-vi/godel` (`glossary.ts`, lignes 17 et 92). Le renvoi interne n’est donc pas cohérent dans les deux sens. → Correction minimale proposée :

   > `cohérence — cf. <a href="/maths/partie-vi/godel">Gödel</a>).`

**Passe 0 : 1 incohérence.**

Conformément à la consigne « la moindre incohérence = tu t’arrêtes », les passes A à E et les boucles de contrôle n’ont pas été entreprises. Aucun diagnostic mathématique sur le chapitre n’est donc émis.