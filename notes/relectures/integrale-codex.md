## Passe 0 — Provenance

SHA du dépôt : `2330a69723d903d1a4b48e2871bb4980e58bb811`

| Fichier lu | Lignes | Premier titre de section |
|---|---:|---|
| `src/pages/maths/partie-v/integrale.mdx` | 255 | « L'aire : la construire, pas la supposer » |
| `src/pages/maths/partie-ii/reels-dedekind.mdx` | 395 | « Le dernier pas : combler les trous de ℚ » |
| `src/pages/maths/partie-ii/arithmetique-de-n.mdx` | 255 | « Qu'est-ce que 2 + 2 ? » |
| `src/pages/maths/partie-v/suites-limites.mdx` | 310 | « L'analyse commence — et elle ne coûte aucun axiome » |
| `src/pages/maths/partie-v/continuite.mdx` | 259 | « Une fonction n'est pas un dessin » |
| `src/pages/maths/partie-v/derivation.mdx` | 234 | « La pente d'un instant » |
| `src/pages/maths/methodologie.mdx` | 54 | « Les quatre niveaux » |
| `src/pages/maths/comment-lire.mdx` | 100 | « Les encadrés “Hypothèses de départ” » |
| `src/data/maths/glossary.ts` | 99 | Aucun titre de section : module TypeScript de données |

Les cinq destinations de `<Prereq>` existent. Les renvois vers les bornes supérieure et inférieure, les deux densités, le passage à la limite dans les inégalités, Bolzano–Weierstrass, les bornes atteintes et le corollaire du TAF correspondent bien à des passages présents dans leurs pages respectives.

Dans le sens entrant, le chapitre de dérivation annonce l’intégrale comme chapitre suivant à la ligne 234, et le glossaire renvoie vers la page relue pour « Intégrale de Riemann » et « Théorème fondamental de l’analyse » aux lignes 86–87. Ces renvois sont cohérents.

1. « On utilise \(\sum_{k=1}^{n} k = \frac{n(n+1)}2\), **démontrée par récurrence au chapitre sur l’arithmétique de \(\mathbb N\)** » ([integrale.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:76)) → Le fichier visé ne contient ni cette formule, ni une démonstration de la somme des premiers entiers. La recherche exhaustive de `\sum`, `∑`, « somme », « premiers entiers » et des formes algébriques correspondantes ne trouve rien ; ses sections portent sur la récursion, les opérations, l’ordre et le bon ordre. Le renvoi existe physiquement, mais son attribution mathématique est fausse. La cohérence de provenance échoue donc. → Proposition minimale, en remplacement de la phrase fautive :

   > On utilise \(\displaystyle\sum_{k=1}^{n}k=\frac{n(n+1)}2\). Vérifions-la par récurrence : elle vaut pour \(n=1\) ; et, si elle vaut au rang \(n\),
   > \[
   > \sum_{k=1}^{n+1}k=\frac{n(n+1)}2+(n+1)=\frac{(n+1)(n+2)}2.
   > \]
   > Donc \(\displaystyle\sum_{j=0}^{n-1}j=\frac{(n-1)n}{2}\).

**Passe 0 : 1 constat bloquant.**

Conformément à l’instruction « la moindre incohérence = tu t’arrêtes », les passes A à E n’ont pas été ouvertes. Aucun bilan de fond, de badges, de formations ensemblistes, de vocabulaire ou de style ne peut être honnêtement déclaré avant correction de ce renvoi.

## Priorité

**P0 — bloquant :** corriger la ligne 76, idéalement en insérant la micro-preuve ci-dessus. Relancer ensuite la relecture depuis la passe 0.