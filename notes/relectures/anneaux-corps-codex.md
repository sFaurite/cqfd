# Rapport de relecture

## Passe 0 — provenance

SHA du dépôt : `2330a69723d903d1a4b48e2871bb4980e58bb811`.

Fichiers lus intégralement :

- `src/pages/maths/partie-iv/anneaux-corps.mdx` — 172 lignes — premier titre : « Deux fils qui se rejoignent ».
- `src/pages/maths/partie-i/relations-fonctions.mdx` — 150 lignes — « Relier les objets entre eux ».
- `src/pages/maths/partie-ii/entiers-relatifs.mdx` — 258 lignes — « Une soustraction qui n'existe pas encore ».
- `src/pages/maths/partie-ii/rationnels.mdx` — 215 lignes — « La division en attente ».
- `src/pages/maths/partie-ii/reels-dedekind.mdx` — 395 lignes — « Le dernier pas : combler les trous de ℚ ».
- `src/pages/maths/partie-ii/complexes.mdx` — 206 lignes — « Le scandale des “imaginaires” ».
- `src/pages/maths/partie-iii/equipotence.mdx` — 154 lignes — « Peut-on compter l'infini ? ».
- `src/pages/maths/partie-iv/groupes.mdx` — 257 lignes — « L'algèbre, ou l'art de ne démontrer qu'une fois ».
- `src/pages/maths/partie-iv/arithmetique.mdx` — 219 lignes — « Le plus vieux chapitre, et le plus vivant ».
- `src/pages/maths/methodologie.mdx` — 54 lignes — « Les quatre niveaux ».
- `src/pages/maths/comment-lire.mdx` — 100 lignes — « Les encadrés “Hypothèses de départ” ».
- `src/data/maths/glossary.ts` — 99 lignes — aucun titre Markdown ; premier repère : « Partie I : méthode axiomatique et ensembles ».

Les huit liens `<Prereq>` de la page résolvent et les résultats appelés existent avec la force requise. En sens retour :

- le chapitre des relations annonce explicitement ℤ/nℤ comme troisième quotient ;
- le chapitre des entiers relatifs annonce que sa charpente des opérations quotientées vaudra pour ℤ/nℤ ;
- les chapitres sur ℚ, ℝ et ℂ reportent la définition officielle de « corps » à la partie IV ;
- le chapitre des groupes annonce Fermat dans ℤ/pℤ ;
- le chapitre d’arithmétique annonce le chapitre suivant sur ℤ/nℤ ;
- le glossaire renvoie « Anneau », « Arithmétique modulaire » et « Petit théorème de Fermat » vers la page relue.

Aucune incohérence de provenance ou de renvoi réciproque.

---

## Passe A — trace des dépendances

Trace exhaustive des preuves :

- [ligne 38](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:38>) — ℤ anneau non corps : lois et non-trivialité de ℤ, totalité de son ordre, compatibilité multiplicative et fait « entier positif ⇒ ≥1 » sont démontrés au chapitre des relatifs. Les structures de corps de ℚ, ℝ et ℂ sont établies dans leurs chapitres respectifs.
- [ligne 44](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:44>) — équivalence modulo \(n\) : définition de la divisibilité, \(n\mid0\), opposé dans ℤ, linéarité de la divisibilité et associativité de l’addition. La formation de la relation manque toutefois, constatée en B.
- [lignes 52–67](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:52>) — bien-définition : caractérisation de l’égalité de classes par l’équivalence, distributivité et lois additives de ℤ. Les calculs sont corrects.
- [ligne 70](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:70>) — nombre des classes : division euclidienne avec \(n\in\mathbb N^*\), borne des diviseurs, totalité de l’ordre et égalité de classes. Deux sous-pas manquent, ci-dessous.
- [ligne 72](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:72>) — structure d’anneau : bien-définition des opérations et toutes les identités de ℤ. Les faits sont disponibles, mais le modèle exigé par le badge vert n’est pas déroulé ; constat majeur en C.
- [lignes 83–91](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:83>) — diviseurs de zéro : factorisation du composé, borne des diviseurs, définition des classes, lemme d’Euclide et alternative premier/composé.
- [ligne 96](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:96>) — échec de la simplification : calcul des produits et distinction des résidus déjà établie.
- [lignes 110–127](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:110>) — critère de corps : résultat précédent, associativité, élément absorbant calculable sur représentants, définition d’un inverse, caractérisation du pgcd d’un premier et Bézout. Trace complète.
- [lignes 133–137](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:133>) — caractéristique : addition répétée et plongements successifs de ℤ dans ℚ, ℝ et ℂ. Le vocabulaire reste insuffisamment défini, constaté en D.
- [ligne 150](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:150>) — Fermat : corps \(\mathbb F_p\), stabilité des non-nuls, axiomes de groupe, compte des classes, Lagrange, ordre d’un élément et loi des exposants. Il manque le raccord entre puissances dans le quotient et puissances dans ℤ.
- [lignes 154–159](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:154>) — preuve directe : application de multiplication, absence de diviseurs de zéro, injection d’un fini donc surjection, invariance du produit sous permutation et simplification par un produit non nul. Les deux derniers raccords sont seulement implicites.
- [ligne 163](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:163>) — correction de RSA : citation externe précise déclarée, donc troisième abri du vert. La formulation de la sécurité est traitée séparément.

### Constats A

1. « *si \([r]=[r']\) avec \(0\le r'\le r<n\)* » ([ligne 70](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:70>)) → la preuve de distinction ne traite que l’ordre \(r'\le r\), sans effectuer la dichotomie préalable exigée pour deux résidus quelconques → proposition minimale :

   > Si \(r\neq r'\), la totalité de l’ordre permet, quitte à échanger \(r\) et \(r'\), de supposer \(0\le r'<r<n\).

2. « *Comme tout entier \(n\ge2\) est premier ou composé* » ([ligne 89](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:89>)) → **frontière** : l’alternative est sobrement déductible de la définition de premier, mais le passage à la factorisation caractérisant « composé » n’est pas déroulé → proposition minimale :

   > Tout \(n\ge2\) est premier ou composé : s’il n’est pas premier, il possède un diviseur \(a\) avec \(1<a<n\) ; en écrivant \(n=ab\), on obtient aussi \(1<b<n\).

3. « *c’est-à-dire \(a^{p-1}\equiv1\pmod p\)* » ([ligne 150](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:150>)) → \([a]^{p-1}=[1]\) ne devient cette congruence qu’après avoir prouvé \([a]^k=[a^k]\) ; ce sous-pas n’est ni cité ni déroulé → proposition minimale :

   > Une récurrence sur \(k\), depuis \([a][b]=[ab]\), donne \([a]^k=[a^k]\). L’égalité \([a]^{p-1}=[1]\) se lit donc \(a^{p-1}\equiv1\pmod p\).

4. « *Ainsi \([a],[2a],\dots\) sont exactement […] dans un autre ordre. En multipliant le tout* » ([lignes 155–159](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:155>)) → la conservation du produit sous permutation et la non-nullité du produit à simplifier sont tacites → proposition minimale :

   > La bijection ne fait que permuter les facteurs ; associativité et commutativité conservent donc leur produit. Et ce produit est non nul, par stabilité du produit des classes non nulles : il est inversible et se simplifie.

**passe A : 4 constats.**

---

## Passe B — formations ensemblistes

5. « *Pour \(n\ge1\) […] on dit que \(a\) est congru à \(b\)* » ([ligne 42](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:42>)) → une condition n’est pas encore une relation-ensemble ; aucun ambiant ni séparation n’est donné → proposition minimale :

   > Fixons \(n\in\mathbb N^*\). La congruence modulo \(n\) est la relation
   > \[
   > R_n:=\{(a,b)\in\mathbb Z\times\mathbb Z:\exists k\in\mathbb Z,\ a-b=nk\},
   > \]
   > formée par séparation dans \(\mathbb Z\times\mathbb Z\).

6. « *Posons \([a]+[b]:=[a+b]\) et \([a]\times[b]:=[ab]\)* » ([ligne 53](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:53>)) → **frontière** : le chapitre des relatifs, lignes 97–104, déroule le moule des graphes et annonce expressément son réemploi pour ℤ/nℤ ; la page actuelle ne réclame toutefois pas localement cette charpente → proposition minimale :

   > Comme au chapitre des relatifs, leurs graphes se forment par séparation dans \(((\mathbb Z/n\mathbb Z)^2)\times(\mathbb Z/n\mathbb Z)\) ; la totalité vient de l’existence des représentants, l’univocité de la bien-définition démontrée ci-dessus.

7. « *Combien de classes ? Exactement \(n\)* » ([ligne 70](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:70>)) → « exactement \(n\) » signifie une bijection avec l’entier de von Neumann \(n\), mais cette fonction n’est pas formée → proposition minimale :

   > La fonction \(\rho_n:n\to\mathbb Z/n\mathbb Z,\ r\mapsto[r]\), de graphe formé par séparation dans \(n\times(\mathbb Z/n\mathbb Z)\), est surjective par division euclidienne et injective par l’encadrement précédent. Le quotient a donc exactement \(n\) éléments.

8. « *elles forment un groupe […] noté \((\mathbb Z/p\mathbb Z)^*\)* » et « *multiplier par \([a]\) est une bijection* » ([lignes 150 et 155](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:150>)) → le sous-ensemble des non-nuls, la restriction de la multiplication et l’application de multiplication ne sont pas formés → proposition minimale :

   > Posons \(G_p:=(\mathbb Z/p\mathbb Z)\setminus\{[0]\}\), par séparation. La multiplication restreinte a pour graphe la partie des \((x,y,z)\in G_p^3\) vérifiant \(z=xy\). Pour \([a]\in G_p\), l’application \(M_{[a]}:G_p\to G_p,\ x\mapsto[a]x\), a pour graphe \(\{(x,y)\in G_p^2:y=[a]x\}\).

9. « *la puissance itérée […] s’obtient par récurrence immédiate* » ([ligne 150](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:150>)) et la définition des puissances dans le prérequis ([groupes, ligne 205](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/groupes.mdx:205>)) → le pas de récursion \(u\mapsto u[a]\) n’est jamais explicitement formé comme fonction → proposition minimale locale :

   > Pour \([a]\) fixé, le pas \(S_{[a]}:u\mapsto u[a]\) a pour graphe \(\{(u,v)\in G_p^2:v=u[a]\}\), formé par séparation ; la récursion des puissances s’applique donc en bonne et due forme.

10. Les affichages « \(\mathbb Z/n\mathbb Z\) est un corps \(\iff n\) premier » et « \(p\) premier, \(p\nmid a\Rightarrow\cdots\) » ([lignes 104 et 144](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:104>)) → domaines et quantificateurs restent implicites → proposition minimale :

   > \[
   > \forall n\in\mathbb N^*,\quad \mathbb Z/n\mathbb Z\text{ est un corps}\iff n\text{ est premier},
   > \]
   > puis
   > \[
   > \forall p\in\mathbb N,\ \forall a\in\mathbb Z,\quad
   > p\text{ premier et }p\nmid a\Longrightarrow a^{p-1}\equiv1\pmod p.
   > \]

**passe B : 6 constats.**

---

## Passe C — contrat des badges

11. « **Définition (anneau)** » suivi du badge « *Convention de vocabulaire […] nos anneaux sont commutatifs et unitaires* » ([lignes 28–32](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:28>)) → le bleu ne couvre que la convention ajoutée, pas toute la définition qui le précède → proposition minimale :

   > `<Badge niveau="admis">Définition officielle : groupe abélien pour l’addition, multiplication associative et distributive ; convention du cours : commutative, unitaire et non triviale.</Badge>`

12. Les définitions de la congruence, du quotient, des opérations et des diviseurs de zéro ([lignes 42, 50, 53 et 80](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:42>)) → elles ne portent aucun badge bleu, contrairement au contrat explicite → proposition minimale : ajouter après chacune un bleu disant respectivement « définition de la congruence », « définition du quotient », « définition des deux opérations » et « définition d’un diviseur de zéro ».

13. « *Nous notons ces corps finis \(\mathbb F_p\)* » et « *On dit que \(\mathbb F_p\) est de caractéristique \(p\)* » ([lignes 130 et 137](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:130>)) → conventions de notation et de vocabulaire sans bleu → proposition minimale :

   > `<Badge niveau="admis">Notation : pour p premier, nous écrivons \(\mathbb F_p:=\mathbb Z/p\mathbb Z\) ; « caractéristique » est le vocabulaire défini ci-dessus.</Badge>`

14. Badge vert « *Trois vérifications d’une ligne* » ([ligne 44](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:44>)) → tant que la relation n’est pas formée, le vert affirme en ZF qu’un objet est une relation d’équivalence sans que cet objet ait été construit. C’est une violation verte, à solder par le constat B5.

15. Badge vert « *Existence du représentant […] unicité par encadrement* » couvrant « exactement \(n\) » ([ligne 70](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:70>)) → la portée excède la preuve formelle tant que la bijection \(\rho_n\) n’est pas formée. Violation verte, à solder par B7 et A1.

16. « *Chaque identité d’anneau se lit sur les représentants […]* » avec badge vert « *Structure d’anneau héritée de ℤ, classe par classe* » ([ligne 72](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:72>)) → **violation la plus grave** : aucune identité représentative n’est déroulée, et le badge ne nomme pas un modèle de même nature. « Classe par classe » n’est pas l’un des trois abris → proposition minimale :

   > Par exemple,
   > \[
   > [a]\bigl([b]+[c]\bigr)=[a][b+c]=[a(b+c)]=[ab+ac]=[a][b]+[a][c].
   > \]
   > Les autres identités se transmettent par le même calcul sur représentants ; \([0]\), \([1]\) et \([-a]\) donnent les deux neutres et l’opposé.
   >
   > `<Badge niveau="demontre">Distributivité déroulée ci-dessus ; les autres identités suivent sur ce même modèle de calcul sur représentants.</Badge>`

17. Badge vert « *Trois lignes via le théorème de Lagrange* » ([ligne 146](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:146>)) → violation verte tant que le raccord \([a]^k=[a^k]\) et la charpente du groupe des non-nuls ne sont pas soldés. Les corrections A3, B8 et B9 suffisent.

18. « *ℤ est un anneau mais pas un corps […] ℚ, ℝ et ℂ sont des corps* » ([ligne 38](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:38>)) → affirmation notable démontrée/citée sans badge → proposition minimale :

   > `<Badge niveau="demontre">Lois de ℤ et obstruction \(2m=1\) vérifiée ici ; structures de corps de ℚ, ℝ et ℂ établies dans les trois chapitres liés.</Badge>`

19. « *La sécurité […] repose sur la difficulté — crue mais non démontrée — de retrouver les deux premiers* » ([ligne 163](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:163>)) → l’énoncé se déclare lui-même conjectural mais ne porte pas de jaune → proposition minimale :

   > `<Badge niveau="conjecture">La sécurité pratique repose sur des hypothèses de difficulté algorithmique ; ce n’est pas un théorème de correction de RSA.</Badge>`

**passe C : 9 constats.**

---

## Passe D — vocabulaire et cohérence

20. « *il existe \(a^{-1}\) avec \(aa^{-1}=1\)* » ([ligne 34](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:34>)) → la notation fonctionnelle \(a^{-1}\) précède l’unicité. Celle-ci est démontrable avec les lois d’anneau, mais n’est ni réclamée ni prouvée → proposition minimale :

   > Un corps est un anneau tel que, pour tout \(a\neq0\), il existe \(b\) avec \(ab=1\). Cet inverse est unique : si \(ab=ac=1\), alors \(b=b(ac)=(ba)c=c\). Nous pouvons donc le noter \(a^{-1}\).

21. « *Soit \(n\ge2\) composé* » ([ligne 83](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:83>)) → « composé » n’est défini ni dans les prérequis lus ni dans le glossaire → proposition minimale, en bleu avant l’encart :

   > **Définition.** Un entier \(n\ge2\) est **composé** s’il existe \(a,b\in\mathbb N\) tels que \(n=ab\) avec \(1<a<n\) et \(1<b<n\).

22. « *caractéristique \(p\)* » puis « *caractéristique nulle* » ([ligne 137](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:137>)) → l’exemple ne définit pas le terme général ni ne garantit l’unicité du nombre annoncé → proposition minimale :

   > **Définition.** La caractéristique d’un anneau est le plus petit entier \(m\ge1\) tel que \(m\) fois \(1\) vaille \(0\), s’il en existe un ; elle est dite nulle sinon. Dans \(\mathbb F_p\), ce plus petit entier est \(p\).

   La minimalité dans \(\mathbb F_p\) se déduit de la distinction de \([0],\ldots,[p-1]\).

23. « *\([(p-1)!]\)* » ([ligne 159](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:159>)) → la factorielle n’est ni définie sur cette page ni liée par un `<Prereq>` précis ; le glossaire ne fait que la mentionner comme exemple de récursion → proposition minimale : lier « \((p-1)!\) » au chapitre de l’arithmétique de ℕ, ou remplacer par un produit fini \(P=[1]\cdots[p-1]\) explicitement formé par récursion.

24. « *L’arithmétique modulaire* » dans le titre et [ligne 163](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:163>) → le glossaire renvoie à la page relue, donc ne constitue pas une définition amont ; la locution n’est jamais définie dans le corps → proposition minimale après la définition du quotient :

   > On appelle **arithmétique modulaire** le calcul dans ces quotients \(\mathbb Z/n\mathbb Z\), c’est-à-dire le calcul des entiers à congruence modulo \(n\) près.

25. « *On prendra garde à ne parler de \(\mathbb F_q\) que pour \(q\) premier — construire les corps finis à \(q\) non premier dépasse ce cours* » ([ligne 137](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:137>)) → la phrase mélange une convention locale de notation et une affirmation générale trop large → proposition minimale :

   > Dans ce cours, nous réserverons la notation \(\mathbb F_p\) au cas où \(p\) est premier. Les autres constructions de corps finis dépassent notre parcours.

### Style et annonces, regroupés

26. Plusieurs formulations gagnent à être resserrées sans changer le souffle :

   - « *Trois lignes* » ([lignes 146 et 150](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:146>)) ne survivra plus aux raccords nécessaires → remplacer par « une courte preuve ».
   - Le titre emploie \(p\), l’énoncé central \(n\) ([lignes 100 et 104](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:100>)) → choisir \(n\) pour le théorème général, \(p\) seulement après l’hypothèse de primalité.
   - « *Ni ℚ, ni ℝ, ni ℂ ne leur ressemblent* » ([ligne 130](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:130>)) est mathématiquement trop vague → « À la différence de ℚ, ℝ et ℂ, ces corps sont finis. »
   - « *des milliards de fois par seconde* » ([ligne 18](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:18>)) est un compte non sourcé et instable → « que la cryptographie utilise à très grande échelle ».
   - **Frontière** : « *seul le détenteur des deux premiers sait déchiffrer* » ([ligne 163](</home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:163>)) confond la procédure prévue et une garantie de sécurité → « avec la clé privée construite à partir des deux premiers, on peut appliquer la procédure de déchiffrement ».

**passe D : 7 constats.**

---

## Passe E — auto-contrôle anti-faux-positifs

Chaque constat a été revérifié dans son passage complet et confronté aux outils plus sobres du corpus.

Éléments volontairement écartés :

- À la ligne 55, « \([a]=[a']\Rightarrow a\equiv a'\) » n’est pas littéralement une définition, mais le fait est bien démontré au chapitre des relations, ligne 135 : pas de dette mathématique.
- Les graphes des opérations quotientées bénéficient du moule explicitement déroulé et annoncé pour ℤ/nℤ au chapitre des relatifs, lignes 97–104 : le constat B6 reste donc marqué **frontière**, pas violation franche.
- Pour \(n=1\), l’équivalence centrale reste vraie puisque les deux côtés sont faux ; la remarque de la ligne 111 suffit. Aucun contre-exemple.
- Le passage \([c][0]=[0]\) de la ligne 115 se vérifie immédiatement sur représentants avec la multiplication déjà définie : aucun lemme abstrait supplémentaire n’est nécessaire.
- Le badge vert de correction de RSA satisfait formellement l’abri « citation précise » ; seule la phrase distincte sur la sécurité reste en cause.
- La preuve directe est annoncée comme une « idée » et ne porte pas de badge vert : ses raccourcis ne sont pas reclassés en violation de badge.

Aucun constat nouveau.

**passe E : 0 constat.**

---

## Seconde boucle complète

Après réexamen du corpus en repartant de A et en excluant les doublons déjà consignés :

- **passe A : 0 constat nouveau**
- **passe B : 0 constat nouveau**
- **passe C : 0 constat nouveau**
- **passe D : 0 constat nouveau**
- **passe E : 0 constat nouveau**

La boucle est stabilisée.

## Priorités

1. **Critique — violations vertes** : dérouler un modèle d’identité d’anneau à la ligne 72 ; solder la formation de la congruence, la bijection donnant exactement \(n\) classes et le raccord \([a]^k=[a^k]\) avant de conserver les verts des lignes 44, 70 et 146.
2. **Haute — charpente ZF** : former \(R_n\), \(\rho_n\), \(G_p\), la multiplication restreinte, \(M_{[a]}\) et le pas de récursion des puissances.
3. **Haute — taxonomie** : ajouter les bleus manquants aux définitions et conventions ; ajouter le jaune à la sécurité de RSA.
4. **Moyenne — unicité et vocabulaire** : démontrer l’unicité de l’inverse ; définir « composé », « caractéristique » et « arithmétique modulaire » ; raccorder la factorielle.
5. **Basse — précision éditoriale** : harmoniser \(n/p\), retirer le compte « trois lignes », préciser le contraste fini/infini et assouplir les formulations cryptographiques.