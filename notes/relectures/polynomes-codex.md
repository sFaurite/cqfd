# Rapport de relecture

## Passe 0 — provenance

SHA relu : `2330a69723d903d1a4b48e2871bb4980e58bb811`.

Aucun accès au Web, à l’historique Git ou à une version antérieure. Neuf fichiers ont été lus :

| Fichier | Lignes | Premier titre de section |
|---|---:|---|
| [polynomes.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:15) | 194 | « Un polynôme n'est pas une expression » |
| [anneaux-corps.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/anneaux-corps.mdx:16) | 172 | « Deux fils qui se rejoignent » |
| [arithmetique-de-n.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-ii/arithmetique-de-n.mdx:16) | 255 | « Qu'est-ce que 2 + 2 ? » |
| [arithmetique.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:17) | 219 | « Le plus vieux chapitre, et le plus vivant » |
| [complexes.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-ii/complexes.mdx:16) | 206 | « Le scandale des “imaginaires” » |
| [groupes.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/groupes.mdx:17) | 257 | « L'algèbre, ou l'art de ne démontrer qu'une fois » |
| [methodologie.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/methodologie.mdx:17) | 54 | « Les quatre niveaux » |
| [comment-lire.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/comment-lire.mdx:25) | 100 | « Les encadrés “Hypothèses de départ” » |
| [glossary.ts](/home/sfaurite/projets/cqfd/src/data/maths/glossary.ts:1) | 99 | Aucun titre de section : fichier TypeScript |

Cohérence des renvois :

- Toutes les cibles internes des neuf fichiers existent.
- `anneaux-corps` fournit bien anneau commutatif, corps, diviseurs de zéro et petit théorème de Fermat ; sa conclusion annonce les polynômes.
- `arithmetique-de-n` démontre bien la récurrence forte.
- `arithmetique` démontre bien la division euclidienne de \(\mathbb Z\).
- `complexes` énonce et cite le théorème fondamental de l’algèbre, puis annonce que le chapitre des polynômes en donnera une esquisse ; cette esquisse est bien présente.
- `groupes` définit bien le groupe et fournit les outils utilisés en amont de Fermat.
- Les entrées « Polynôme » et « Théorème fondamental de l’algèbre » du glossaire renvoient vers la page relue et concordent avec son contenu. Elles n’ont pas été comptées comme définitions amont.

Aucune incohérence de provenance ne commande l’arrêt.

**Passe 0 : 0 constat bloquant.**

## Passe A — trace des dépendances

### Registre exhaustif des preuves

1. **\(X^2\), lignes 33–44.** Invoque la convolution, \(0\) absorbant, \(1\) neutre et la dichotomie sur les indices. Le calcul est déroulé ; il reste conditionné par la formation de la convolution en passe B.

2. **Écriture \(\sum a_iX^i\), lignes 48–52.** Invoque la définition récursive des puissances, la description de \(X^i\), l’addition finie et les lois de \(A[X]\). Ces faits ne sont pas établis.

3. **\(X^p-X\) sur \(\mathbb F_p\), lignes 58–67.** Invoque \(\mathbb F_p\) corps, \([1]\ne[0]\), le petit théorème de Fermat et la loi des exposants. Fermat est démontré avec la bonne force dans `anneaux-corps` ; le cas \(a=0\) est séparé. Trace satisfaite, sous réserve de la formation de l’évaluation.

4. **Injectivité sur un corps infini, lignes 69–70.** Invoque la compatibilité de l’évaluation avec la soustraction, le théorème sur le nombre de racines et « fini \(\ne\) infini ». Raisonnement correct seulement après règlement des constats A6–A7.

5. **Degré d’un produit, lignes 75–77.** Invoque l’existence du maximum du support, la totalité et la compatibilité additive de l’ordre de \(\mathbb N\), la nullité des coefficients au-delà du degré, puis l’intégrité. Les faits d’ordre sont démontrés dans `arithmetique-de-n` ; l’existence du degré et les cas nuls ne le sont pas ici.

6. **Tout corps est intègre, ligne 85.** Invoque associativité, unité et inverse du facteur non nul. Ces propriétés appartiennent exactement à la définition amont du corps. Trace satisfaite.

7. **Division euclidienne, lignes 91–108.** Invoque la récurrence forte, l’inverse du dominant, les lois d’anneau de \(K[X]\), la chute du degré, \(\deg(U-V)\leq\max(\deg U,\deg V)\), puis l’intégrité de \(K\). La récurrence forte et l’intégrité sont disponibles ; les trois faits internes à \(K[X]\) ne le sont pas.

8. **Tableau \(\mathbb Z/K[X]\), lignes 110–121.** Invoque davantage que la division : structure d’anneau euclidien, pgcd, Bézout, irréductibles et factorisation unique. Ces prolongements ne sont ni démontrés ni cités.

9. **L’évaluation respecte \(+\) et \(\times\), ligne 126.** Invoque distributivité, sommes finies et réindexation d’une double somme finie. Le mécanisme est nommé, mais la chaîne d’égalités et la formation des sommes manquent.

10. **Racine \(\Longleftrightarrow\) facteur, lignes 128–138.** Invoque la division par un diviseur unitaire, le degré des constantes et la multiplicativité de l’évaluation. L’adaptation au diviseur unitaire est correctement expliquée, mais reste suspendue aux constats sur la division et l’évaluation.

11. **Au plus \(n\) racines, lignes 140–153.** Invoque racine-facteur, degré du produit, intégrité, récurrence et ajout d’au plus une racine. Les quatre premiers pas sont présents ou tracés ; le dernier pas de comptage est seulement affirmé.

12. **Contre-exemple dans \(\mathbb Z/8\mathbb Z\), lignes 155–159.** Invoque les opérations bien définies sur les classes et la présence de diviseurs de zéro. Les quatre calculs sont explicites et les faits structurels sont démontrés en amont. Trace satisfaite.

13. **Factorisation complexe et esquisse d’Argand, lignes 167–178.** Invoque l’existence d’une première racine — correctement citée via `complexes` —, racine-facteur, degré et récurrence. La récurrence de factorisation n’est pas écrite. L’esquisse emploie aussi des racines \(k\)-ièmes arbitraires, ce qui est circulaire à ce stade.

14. **Radicaux et Abel–Ruffini, lignes 182–192.** La référence Abel–Ruffini est ciblée et constitue un abri conforme. La référence Cardan ne couvre pas toutes les formules ni toute la portée annoncée ; la quintique particulière finale n’a pas de certificat local.

### Constats

1. **« remarquons que \(X^i\) est la suite valant \(1\) au casier \(i\), \(0\) ailleurs »** ([l. 48](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:48)) → Le calcul de \(X^2\) ne démontre pas l’assertion pour tout \(i\), ni la formule générale de la ligne 50.

   Proposition minimale :

   > Posons \(X^0=1\) et \(X^{i+1}=X^iX\). Par récurrence sur \(i\), la convolution montre que \(X^i\) vaut \(1\) au seul casier \(i\). Une seconde récurrence sur \(n\) donne alors  
   > \[
   > \sum_{i=0}^{n}a_iX^i=(a_0,\ldots,a_n,0,\ldots).
   > \]

2. **« Pour \(P\neq0\), le degré \(\deg P\) est le plus grand \(n\) tel que \(a_n\neq0\) »** ([l. 75](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:75)) → L’existence de ce plus grand élément n’est pas justifiée ; le théorème suivant traite pourtant implicitement aussi \(P=0\) ou \(Q=0\), cas où les dominants n’existent pas et où l’addition avec \(-\infty\) n’est pas définie.

   Proposition minimale :

   > Le support d’un polynôme non nul est une partie finie non vide de \(\mathbb N\) ; par récurrence sur son cardinal, il possède un plus grand élément. Convenons en outre que \((-\infty)+n=n+(-\infty)=-\infty\). La preuve qui suit traite \(P,Q\neq0\) ; si l’un est nul, \(PQ=0\) et la formule suit de cette convention.

3. **« En reportant : \(A=B(a_nb_m^{-1}X^{n-m}+Q_1)+R\) »** ([l. 105](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:105)) → Le report utilise distributivité, associativité et commutativité de la multiplication dans \(A[X]\), jamais démontrées depuis la convolution. C’est une dépendance structurelle manquante.

   Proposition minimale, après la définition :

   > Coefficient par coefficient, \(A[X]\) est un anneau commutatif. Le seul modèle qui demande de l’encre est l’associativité :
   > \[
   > ((PQ)R)_n=\sum_{i+j+k=n}a_ib_jc_k=(P(QR))_n.
   > \]
   > La distributivité se lit de même en développant le coefficient d’indice \(n\) ; les autres lois sont héritées casier par casier de \(A\).

4. **« le membre de droite [a] un degré \(<\deg B\) »** ([l. 107](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:107)) → Il manque le lemme \(\deg(U+V)\leq\max(\deg U,\deg V)\), donc sa conséquence pour \(R'-R\).

   Proposition minimale :

   > Si tous les coefficients de \(U\) et \(V\) au-delà de \(d\) sont nuls, il en va de même pour \(U+V\). Ainsi  
   > \[
   > \deg(U+V)\leq\max(\deg U,\deg V),
   > \]
   > avec possibilité de chute par annulation. En particulier, \(\deg R,\deg R'<\deg B\) entraîne \(\deg(R'-R)<\deg B\).

5. **« par récurrence forte sur \(\deg A\) »** ([l. 99](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:99)) → \(\deg0=-\infty\) n’est pas un rang de \(\mathbb N\), et le cas \(A_1=0\) n’entre pas littéralement dans l’hypothèse de récurrence annoncée.

   Proposition minimale :

   > Si \(A=0\), prenons \(Q=R=0\). Supposons désormais \(A\neq0\) et raisonnons par récurrence forte sur \(n=\deg A\). Après construction de \(A_1\), si \(A_1=0\) la division est terminée ; sinon \(\deg A_1<n\) et l’hypothèse de récurrence s’applique.

6. **« c'est un réarrangement de sommes finies »** ([l. 126](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:126)) → La réindexation centrale n’est pas déroulée.

   Proposition minimale :

   > Si les supports de \(P\) et \(Q\) sont contenus dans \(0,\ldots,m\) et \(0,\ldots,r\), alors
   > \[
   > \widetilde{PQ}(x)
   > =\sum_{n=0}^{m+r}\Bigl(\sum_{i+j=n}a_ib_j\Bigr)x^n
   > =\sum_{i=0}^{m}\sum_{j=0}^{r}a_ib_jx^{i+j}
   > =\widetilde P(x)\widetilde Q(x).
   > \]
   > Toutes les sommes sont finies ; la seconde égalité ne fait que partitionner le rectangle des couples \((i,j)\) selon \(i+j\).

7. **« Total : au plus \(n+1\) »** ([l. 151](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:151)) → Le passage de l’inclusion des racines au compte est sauté.

   Proposition minimale :

   > L’ensemble des racines de \(P\) est contenu dans la réunion disjointe
   > \[
   > \{a\}\cup\bigl(Z(Q)\setminus\{a\}\bigr).
   > \]
   > Par hypothèse de récurrence, le second ensemble possède au plus \(n\) éléments ; en adjoignant le seul élément \(a\), on obtient au plus \(n+1\) éléments.

8. **« Les deux sont des anneaux euclidiens : une seule et même démonstration les régit »** ([l. 121](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:121)) → Seule la division vient d’être abordée. Les lignes pgcd, Bézout et factorisation unique ne sont pas démontrées par ce qui précède.

   Proposition minimale :

   > La division ci-dessus ouvre dans \(K[X]\) la même route que dans \(\mathbb Z\) : algorithme d’Euclide, Bézout, irréductibles, puis factorisation. Nous n’en redéroulons pas ici les étapes ; le tableau est une carte de la route, pas une preuve supplémentaire.

9. **« la factorisation à partir d'une racine est établie ici (racine ⟺ facteur, degré, récurrence) »** ([l. 171](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:171)) → La récurrence annoncée n’apparaît nulle part.

   Proposition minimale, avant le badge :

   > Raisonnons par récurrence sur \(n\). Le cas \(n=0\) est \(P=c\). Pour \(n\ge1\), le théorème cité au chapitre 9 fournit une racine \(z_1\). Le théorème racine-facteur écrit \(P=(X-z_1)Q\), et le théorème du degré donne \(\deg Q=n-1\). L’hypothèse de récurrence factorise \(Q\), d’où  
   > \[
   > P=c(X-z_1)\cdots(X-z_n).
   > \]

10. **« Comme \(\mathbb C\) possède toutes les racines \(k\)-ièmes »** et **« les deux points délicats »** ([l. 177](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:177)) → Pour prouver la première racine de tout polynôme, invoquer les racines de \(X^k-w\) est circulaire. La domination du terme dominant exige aussi des inégalités et des limites non établies. L’esquisse reconnaît seulement deux dettes et en omet donc au moins deux.

   Proposition minimale :

   > C’est une esquisse : la domination du terme dominant, l’existence du minimum, le contrôle du reste et le choix de la direction — qui demande ici une racine \(k\)-ième et ne peut donc être invoqué sans une construction indépendante — appartiennent tous à la partie V. Aucun de ces pas n’est utilisé comme preuve dans ce chapitre.

**Passe A : 10 constats.**

## Passe B — formations ensemblistes

1. **« On note \(A[X]\) leur ensemble »** ([l. 25](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:25)) → Aucun ambiant ni séparation ne forme cet ensemble.

   Proposition minimale :

   > Formellement, \(A^{\mathbb N}\) est l’ensemble des fonctions \(\mathbb N\to A\), formé dans \(\mathcal P(\mathbb N\times A)\). Pour \(P\in A^{\mathbb N}\), posons  
   > \[
   > \operatorname{supp}(P)=\{n\in\mathbb N:P(n)\neq0\}.
   > \]
   > Alors
   > \[
   > A[X]=\{P\in A^{\mathbb N}:\operatorname{supp}(P)\text{ est fini}\},
   > \]
   > par séparation.

2. **« muni de deux opérations »** ([l. 25](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:25)) → Les sommes finies, les graphes des opérations et leur clôture ne sont pas formés.

   Proposition minimale :

   > Les sommes \(\sum_{k=0}^{n}\) sont définies par récursion sur \(n\). Les graphes de \(+\) et \(\cdot\) se forment par séparation dans  
   > \[
   > (A[X]\times A[X])\times A[X]
   > \]
   > à l’aide des deux formules ci-dessous. Si les supports de \(P,Q\) sont bornés par \(m,r\), celui de \(P+Q\) est borné par \(\max(m,r)\), et celui de \(PQ\) par \(m+r\) : les deux résultats sont encore presque nuls.

3. **« Posons \(X\) » ; « Identifions chaque \(a\in A\) » ; « \(X^i\) »** ([l. 31](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:31)) → \(X\) est formable par séparation, mais le plongement \(A\to A[X]\) et la famille des puissances ne sont pas donnés comme graphes.

   Proposition minimale :

   > Le plongement constant est le graphe  
   > \[
   > \{(a,P)\in A\times A[X]:P(0)=a\ \text{et}\ \forall n>0,\ P(n)=0\}.
   > \]
   > Une fois la multiplication formée, le théorème de récursion appliqué à \(P\mapsto PX\) construit l’unique fonction \(i\mapsto X^i\) sur \(\mathbb N\).

4. **« À tout \(P\) on associe sa fonction \(\widetilde P\) »** ([l. 56](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:56)) → Il manque le graphe de l’évaluation.

   Proposition minimale :

   > Formons par séparation
   > \[
   > \operatorname{Ev}
   > :=\{((P,x),y)\in(A[X]\times A)\times A:
   > y=\sum_{i=0}^{m}P(i)x^i
   > \text{ pour un }m\text{ qui borne le support de }P\}.
   > \]
   > L’indépendance du choix de \(m\) vient des coefficients nuls au-delà du support ; existence et unicité font de \(\operatorname{Ev}\) une fonction. Alors \(\widetilde P(x):=\operatorname{Ev}(P,x)\).

5. **« le degré \(\deg P\) »** ([l. 75](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:75)) → Même après l’existence du maximum, la fonction degré n’est pas formée.

   Proposition minimale :

   > Choisissons un symbole \(\bot\notin\mathbb N\) pour \(-\infty\). Le graphe de \(\deg:A[X]\to\mathbb N\cup\{\bot\}\) est obtenu par séparation dans \(A[X]\times(\mathbb N\cup\{\bot\})\), en imposant \(\deg0=\bot\) et, pour \(P\neq0\), « \(n\in\operatorname{supp}(P)\) et tout élément du support est \(\le n\) ».

6. **« \(\forall A,\ \forall B\neq0,\ \exists!(Q,R)\) »** ([l. 93](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:93)) → Les domaines des quantificateurs et de l’unique couple ne sont pas écrits.

   Proposition minimale :

   > \[
   > \forall A\in K[X],\ \forall B\in K[X]\setminus\{0\},\
   > \exists!(Q,R)\in K[X]^2,\quad
   > A=BQ+R\ \text{et}\ \deg R<\deg B.
   > \]

7. **« a au plus \(n\) racines » ; « \(z_1,\ldots,z_n\) »** ([l. 142](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:142)) → La famille des racines et celle des facteurs restent informelles.

   Proposition minimale :

   > Posons \(Z(P):=\{a\in A:\operatorname{Ev}(P,a)=0\}\), par séparation dans \(A\). Dans la factorisation, quantifions une fonction \(z:n\to\mathbb C\), un \(c\in\mathbb C^\*\), et définissons le produit fini par récursion :
   > \[
   > P=c\prod_{i\in n}(X-z(i)).
   > \]

Aucun remplacement n’est requis : les ambiants précédents et la séparation suffisent.

**Passe B : 7 constats.**

## Passe C — contrat des badges

1. **Badge vert : « L'écriture familière […] est la suite de ses coefficients — une simple traduction, vérifiée depuis les définitions »** ([l. 52](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:52)) → La preuve générale n’est pas déroulée ; seul \(X^2\) l’est. **Violation de gravité maximale du contrat vert.**

   Proposition minimale : insérer les deux récurrences proposées en A1, puis conserver le badge.

2. **Badge vert du théorème du degré** ([l. 77](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:77)) → La preuve ne couvre que \(P,Q\neq0\), tandis que l’énoncé, voisin immédiat du badge, ne les exclut pas. **Portée du badge supérieure à la preuve ; gravité maximale.**

   Proposition minimale : ajouter les cas nuls et la convention sur \(-\infty\), ou restreindre explicitement le théorème à deux polynômes non nuls.

3. **Badge vert : « Existence par récurrence sur le degré, unicité par comparaison des degrés — ci-dessous »** ([l. 95](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:95)) → La preuve dépend de lois d’anneau, d’un lemme de degré et d’un traitement de \(0\) absents. **Gravité maximale.**

   Proposition minimale : solder A3–A5 avant de conserver le badge.

4. **« routinier au sens du contrat des badges »** ([l. 126](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:126)) → **Frontière.** Le mécanisme est décrit sur les sommes générales, mais ni déroulé par une chaîne d’égalités ni présenté sur un modèle nommé. Dans la lecture stricte du contrat fourni, il ne rejoint aucun des trois abris.

   Proposition minimale : ajouter la chaîne générique proposée en A6 ; elle transforme le passage en preuve déroulée et évite toute discussion sur le mot « routinier ».

5. **Badge vert : « démonstration déroulée ci-dessous »** ([l. 144](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:144)) → Le comptage final n’est pas déroulé. **Gravité maximale.**

   Proposition minimale : ajouter l’ensemble \(Z(P)\), la réunion disjointe et le pas « \(n\) plus un » proposé en A7.

6. **Badge vert : « la factorisation à partir d'une racine est établie ici »** ([l. 171](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:171)) → C’est le constat le plus net : la récurrence annoncée n’existe pas sur la page. Le badge mélange en outre une citation valide pour la première racine et une « pièce manquante » analytique avec la mention « démontré modulo ». **Violation de gravité maximale.**

   Proposition minimale, après insertion de A9 :

   > L’existence de la première racine est citée au chapitre 9, référence à l’appui ; la factorisation qui en découle est démontrée ci-dessus par récurrence. L’encart suivant n’est qu’une esquisse prospective de la preuve d’existence.

7. **Badge vert : « Formules classiques, valables sur tout corps de caractéristique nulle » avec la seule référence « Méthode de Cardan »** ([l. 182](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:182)) → La référence ne couvre ni la formule quadratique, ni Ferrari, ni la portée « tout corps de caractéristique nulle ». Cette portée doit en outre préciser que les radicaux vivent généralement dans une extension. **Gravité maximale.**

   Proposition minimale :

   > Jusqu’au degré \(4\), des formules par radicaux existent dans une extension où les radicaux nécessaires sont choisis. Nous ne les démontrons pas ici.

   Puis donner une référence précise couvrant les degrés \(2,3,4\), ou supprimer le badge vert.

8. **« certaines équations précises, comme \(x^5-x-1=0\), n'admettent d'ailleurs aucune résolution par radicaux »** ([l. 192](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:192)) → Assertion notable particulière, sans preuve, badge ni référence précise. Le théorème général d’Abel–Ruffini ne certifie pas à lui seul cet exemple.

   Proposition minimale : terminer la phrase après « coefficients libres » tant qu’un certificat précis de cet exemple n’est pas ajouté.

Les badges verts des lignes 67, 85 et 190 possèdent respectivement une preuve amont, une preuve locale et une référence ciblée : ils sont conformes.

**Passe C : 8 constats, dont 6 violations de gravité maximale et 1 frontière.**

## Passe D — vocabulaire et cohérence

1. **Titre « Racines » puis « soit \(a\) une racine »** ([l. 124](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:124)) → Aucune définition explicite de « racine » n’apparaît en amont ; les entrées de glossaire qui utilisent le mot ne le définissent pas.

   Proposition minimale :

   > Un élément \(a\in A\) est une **racine** de \(P\) lorsque \(\widetilde P(a)=0\). <Badge niveau="admis">Définition : une racine est un point où la fonction polynomiale s’annule.</Badge>

2. **« On pose \(\deg0=-\infty\) »** ([l. 75](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:75)) → \(-\infty\) est ensuite additionné et comparé sans convention. La notation fonctionnelle \(\deg\) suppose aussi l’unicité du maximum.

   Proposition minimale : employer le symbole formé \(\bot\), démontrer l’unicité du maximum et poser explicitement les règles \(\bot+n=\bot\) et \(\bot<n\).

3. **« polynômes irréductibles » ; « anneaux euclidiens »** ([l. 118](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:118)) → Ces deux termes techniques ne sont définis ni dans les dépendances ni dans le glossaire.

   Proposition minimale :

   > On appelle **irréductible** un polynôme non constant qui ne se décompose qu’avec un facteur inversible. Un **anneau euclidien** est un anneau intègre muni d’une mesure permettant une division avec reste strictement plus petit.

   Ou, plus sobrement, transformer le tableau en simple annonce et réserver les deux termes à un chapitre qui les définit.

4. **« Le théorème que deux chapitres attendaient »**, mais **« au chapitre 11 »** seulement ([l. 144](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:144), [l. 161](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:161)) → Le frontmatter annonce les dettes des chapitres 11–12, le badge compte deux chapitres, mais le solde narratif n’en nomme qu’un.

   Proposition minimale :

   > Et voici deux dettes d’honneur soldées : aux chapitres 11 et 12, nous avions cité par anticipation ce « au plus \(n\) racines ». Il est maintenant démontré : les deux anticipations sont honorées.

5. **« fonction continue », « minimum global », « disque fermé », « quand \(|z|\to\infty\) »** ([l. 177](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:177)) → Vocabulaire technique non défini en amont. Le renvoi prospectif déclare une dette de preuve, mais pas l’emprunt de vocabulaire.

   Proposition minimale, en tête de l’encart :

   > Nous empruntons ici, sans les utiliser ensuite, le vocabulaire de la partie V : « minimum global » signifie une valeur inférieure ou égale à toutes les autres, et le disque fermé de rayon \(R\) est l’ensemble des \(z\) tels que \(|z|\le R\). Continuité et limite seront définies dans cette partie future.

6. **« groupe générique », \(S_5\), \(A_5\), « simple », « résoluble »** ([l. 187](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:187)) → « Résoluble » reçoit une paraphrase, mais les autres termes ne sont pas définis en amont ; le chapitre des groupes ne présente ni groupes alternés ni simplicité.

   Proposition minimale :

   > Nous empruntons ici le vocabulaire de Galois : \(S_5\) est le groupe de toutes les permutations de cinq lettres, \(A_5\) celui des permutations paires ; « simple » signifie sans sous-groupe normal propre non trivial. Ces notions ne sont pas construites dans ce cours : l’encart donne seulement la carte de la preuve.

**Passe D : 6 constats.**

## Passe E — auto-contrôle anti-faux-positifs

1. L’existence de la première racine complexe n’est pas déclarée « sans source » : `complexes.mdx` l’énonce avec une référence précise. Seule la factorisation locale non écrite est retenue.

2. Le badge Abel–Ruffini possède une référence ciblée et satisfait le troisième abri. Il n’est pas retenu contre le contrat.

3. Aucun remplacement n’est réclamé pour \(A[X]\), les opérations, l’évaluation ou les racines : des séparations dans \(\mathcal P(\mathbb N\times A)\), les produits cartésiens et \(A\) fournissent des ambiants suffisants.

4. Le passage sur l’évaluation peut raisonnablement être lu comme une preuve condensée ; c’est pourquoi son constat est marqué **frontière**, non présenté comme une faute incontestable.

5. Les sous-pas d’ordre de la preuve du degré — « \(i<m\) force \(j>n\) » et « au-delà de \(m+n\), un indice dépasse son degré » — ne sont pas retenus : totalité, monotonie et simplification de l’addition sont bien démontrées dans `arithmetique-de-n`.

**Passe E : 0 constat nouveau ; aucun des constats conservés n’est supprimé.**

## Points de style

1. **Frontmatter : « a racine ssi \((X-a)\) divise \(P\) »** ([l. 5](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/polynomes.mdx:5)) → Formulation grammaticale abrégée au milieu d’une description autrement rédigée.

   Proposition minimale : « \(a\) est racine si et seulement si \((X-a)\) divise \(P\) ».

Aucun reséquencement ni lissage global n’est recommandé. Les images des casiers, de la potence et du pont polynôme–fonction peuvent rester intactes.

## Boucle de stabilisation

Une seconde boucle complète A → B → C → D → E a été menée sur le même corpus :

- Passe A, seconde boucle : **0 constat nouveau**.
- Passe B, seconde boucle : **0 constat nouveau**.
- Passe C, seconde boucle : **0 constat nouveau**.
- Passe D, seconde boucle : **0 constat nouveau**.
- Passe E, seconde boucle : **0 constat nouveau**.

L’audit est stabilisé.

## Priorités

1. **Priorité absolue — contrat vert :** écrire la récurrence de factorisation, compléter la division et le comptage des racines, puis corriger ou retirer les badges verts concernés. Le badge de la ligne 171 est le cas le plus manifeste.

2. **Priorité fondationnelle :** former \(A[X]\), ses deux opérations, les sommes finies, l’évaluation et le degré ; démontrer la clôture et les lois d’anneau effectivement utilisées.

3. **Priorité logique :** ajouter les deux lemmes de degré, traiter explicitement le polynôme nul et dérouler la réindexation des sommes finies.

4. **Priorité documentaire :** réduire la portée du passage Cardan–Ferrari ou fournir des références couvrant exactement ses affirmations ; retirer l’exemple \(x^5-x-1\) sans certificat précis.

5. **Priorité de cohérence :** définir « racine », régler le compte des chapitres 11–12 et déclarer les emprunts de vocabulaire à l’analyse et à Galois.