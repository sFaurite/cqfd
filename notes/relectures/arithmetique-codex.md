# Rapport de relecture

Aucun fichier n’a été modifié. Aucun accès au Web ni à l’historique Git n’a été effectué.

## Passe 0 — Provenance

SHA relu : `2739a2850e31ecd735420fbbaedcd6d7addc6e3f`.

Fichiers lus intégralement :

- `src/pages/maths/partie-iv/arithmetique.mdx` — 219 lignes — « Le plus vieux chapitre, et le plus vivant ».
- `src/pages/maths/partie-ii/entiers-relatifs.mdx` — 258 lignes — « Une soustraction qui n'existe pas encore ».
- `src/pages/maths/partie-ii/arithmetique-de-n.mdx` — 255 lignes — « Qu'est-ce que 2 + 2 ? ».
- `src/pages/maths/partie-ii/reels-dedekind.mdx` — 395 lignes — « Le dernier pas : combler les trous de ℚ ».
- `src/pages/maths/partie-ii/rationnels.mdx` — 215 lignes — « La division en attente ».
- `src/pages/maths/methodologie.mdx` — 54 lignes — « Les quatre niveaux ».
- `src/pages/maths/comment-lire.mdx` — 100 lignes — « Les encadrés “Hypothèses de départ” ».
- `src/data/maths/glossary.ts` — 99 lignes — aucun titre Markdown ; première entrée : « Axiome », ligne 13.

Cohérence des renvois :

- Les quatre cibles distinctes des `<Prereq>` du chapitre existent.
- Le bon ordre, la récurrence forte et la descente infinie sont effectivement démontrés dans `arithmetique-de-n.mdx`.
- Les lois ordonnées de ℤ, ses formes canoniques et son intégrité sont effectivement démontrées dans `entiers-relatifs.mdx`.
- Le bon ordre étendu à ℤ est démontré ligne 224 de `reels-dedekind.mdx`.
- La régularité multiplicative est explicitement déduite de l’intégrité ligne 25 de `rationnels.mdx`.
- En sens retour, le chapitre sur ℕ annonce la division euclidienne et la factorisation ; celui sur ℚ laisse explicitement le pgcd à la partie IV ; quatre entrées du glossaire renvoient vers le chapitre relu.
- Toutes les autres cibles internes mentionnées par les huit fichiers existent physiquement.

Aucune incohérence de provenance ou de renvoi n’impose l’arrêt.

Passe 0 : 0 constat bloquant.

## Passe A — Trace des dépendances

Traces closes sans constat :

- Division euclidienne : ordre total et ordonné de ℤ, formes canoniques, règle des signes, bon ordre de ℕ, lois distributives et régularité additive.
- Existence du pgcd : borne des diviseurs et bon ordre étendu à ℤ.
- Lemme `pgcd(a,b)=pgcd(b,r)` : linéarité de la divisibilité dans les deux sens.
- Bézout : bon ordre, division euclidienne, intégrité, règle des signes, linéarité et borne des diviseurs.
- Lemme d’Euclide : définition de premier, Bézout et linéarité.
- Diviseur premier minimal : bon ordre et transitivité de la divisibilité.
- Infinité des premiers, une fois la formation des produits finis payée.
- Les deux théorèmes cités hors cours, lignes 193–197 et 209–213, relèvent bien du troisième abri vert : une référence précise est fournie.

Constats :

1. [arithmetique.mdx:61](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:61) — « au signe de \(k\) près, \(|a|=dm\) avec \(m\geq1\) ».

   Diagnostic : **frontière**. Le texte invoque tacitement \(|dk|=d|k|\) pour \(d>0\), propriété qui n’est pas démontrée auparavant sous cette forme. La phrase indique bien le bon cas de signes, mais le badge affirme deux vérifications directes entièrement acquittées.

   Proposition minimale :

   > Pour \(d>0\), \(a=dk\) et \(a\neq0\) donnent \(k\neq0\) par intégrité. Posons \(m:=|k|\geq1\). Si \(k\geq0\), alors \(|a|=dk=dm\) ; si \(k<0\), alors \(|a|=-dk=d(-k)=dm\). Dans les deux cas, \(d\leq dm=|a|\).

2. [arithmetique.mdx:67](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:67) et [arithmetique.mdx:75](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:75) — « Si \(a=bq+r\) […] donc \(\mathrm{pgcd}(a,b)=\mathrm{pgcd}(b,r)\) » ; « En itérant, les restes forment une suite \(b>r_1>\cdots\) ».

   Diagnostic : le pgcd n’a été défini que pour une paire non simultanément nulle, mais le lemme n’en reprend pas l’hypothèse. Surtout, l’itération suppose tacitement un second argument strictement positif ; elle ne traite ni les signes des données initiales ni le cas \(b=0\).

   Proposition minimale :

   > **Lemme.** Soient \(a,b\in\mathbb Z\) non tous deux nuls. Si \(a=bq+r\), alors \((b,r)\) n’est pas la paire nulle et les deux paires ont les mêmes diviseurs communs.
   >
   > Pour lancer l’algorithme, remarquons que \(d\mid x\iff d\mid -x\) : on remplace donc les deux entrées par leurs valeurs absolues. Si la seconde est nulle, le pgcd est déjà la première ; sinon elle est strictement positive et chaque division suivante est licite.

3. [arithmetique.mdx:111](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:111) — « \(a\) et \(b\) sont premiers entre eux […] si et seulement s’il existe \(u,v\) avec \(au+bv=1\) ».

   Diagnostic : Bézout démontre le sens direct. Le sens réciproque est seulement annoncé.

   Proposition minimale :

   > Réciproquement, si \(au+bv=1\), tout diviseur commun divise \(1\) par linéarité. Le pgcd, positif et au moins égal à \(1\), est donc au plus \(1\) : il vaut \(1\).

4. [arithmetique.mdx:141](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:141) — « Supposons les premiers en nombre fini : \(p_1,\dots,p_k\). Posons \(N=p_1\cdots p_k+1\). »

   Diagnostic : la preuve invoque tacitement l’énumération d’un ensemble fini, le produit d’une liste finie, sa positivité et le fait que chaque terme divise ce produit. Aucun de ces faits n’est démontré dans le corpus disponible.

   Proposition minimale :

   > Dire que les premiers sont en nombre fini signifie ici qu’il existe une liste complète \(p_1,\dots,p_k\). Formons ses produits partiels par \(P_0:=1\) et \(P_{i+1}:=P_i p_{i+1}\). Une récurrence donne \(P_i\geq1\), et chaque \(p_i\) divise \(P_k\). Posons \(N:=P_k+1\).

5. [arithmetique.mdx:165](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:165) — « Par récurrence forte : soit \(n\) est premier […] ».

   Diagnostic : la récurrence forte démontrée en amont porte sur tous les naturels. La propriété effectivement utilisée n’est pas formulée pour \(0\) et \(1\). En outre, le cofacteur fourni par la définition \(a\mid n\) vit d’abord dans ℤ ; sa positivité et donc la dichotomie \(b=1\) ou \(b>1\) sont tacites.

   Proposition minimale :

   > Appliquons la récurrence forte à \(P(n)\) : « \(n<2\), ou \(n\) est un produit de premiers ». Le cas \(n<2\) est immédiat. Si \(n\geq2\) n’est pas premier, choisissons \(a\) avec \(1<a<n\) et écrivons \(n=ab\). Comme \(n>0\) et \(a>0\), on a \(b>0\) ; puis \(b\neq1\), sans quoi \(a=n\), donc \(b>1\). Enfin \(b<n\), car \(b\geq n\) donnerait \(n=ab\geq2n>n\).

6. [arithmetique.mdx:171](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:171) — « lemme d’Euclide (étendu par récurrence à un produit de plusieurs facteurs) » ; « de proche en proche, les deux listes coïncident ».

   Diagnostic : deux sous-lem­mes décisifs sont laissés à l’état d’annonce : l’extension du lemme d’Euclide aux produits finis et l’induction qui garantit que les deux listes s’épuisent ensemble. Si une liste s’épuise avant l’autre, il faut encore exclure qu’un produit non vide de premiers vaille \(1\).

   Proposition minimale :

   > Une récurrence sur \(s\) étend d’abord le lemme : si \(p\mid q_1\cdots q_s\), alors \(p\mid q_j\) pour un certain \(j\). Le cas \(s=1\) est immédiat ; au rang suivant, on applique le lemme binaire à \(q_1\) et \(q_2\cdots q_s\), puis l’hypothèse de récurrence.
   >
   > Procédons ensuite par récurrence sur \(r+s\). Après avoir rapproché puis simplifié les facteurs égaux, on applique l’hypothèse aux deux produits restants. Aucune liste ne peut s’épuiser seule : cela donnerait \(1\) égal à un produit non vide de nombres au moins égaux à \(2\).

Passe A : 6 constats.

## Passe B — Formations ensemblistes

7. [arithmetique.mdx:37](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:37) — « posons \(|z|:=z\) si […] ».

   Diagnostic : la valeur absolue est employée comme fonction sans que son graphe soit formé.

   Proposition minimale :

   > Le graphe
   > \[
   > \operatorname{Abs}_{\mathbb Z}:=\{(z,t)\in\mathbb Z^2:(z\geq0\land t=z)\ \lor\ (z<0\land t=-z)\}
   > \]
   > se forme par séparation. La totalité de l’ordre rend les deux cas exhaustifs et disjoints : c’est une fonction, dont nous notons la valeur \(|z|\).

8. [arithmetique.mdx:61](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:61) — « \(b\) divise \(a\), noté \(b\mid a\), s’il existe \(k\in\mathbb Z\) […] ».

   Diagnostic : une relation est manipulée, mais seul son prédicat est donné.

   Proposition minimale :

   > La relation elle-même est
   > \[
   > {\mid}\ :=\{(b,a)\in\mathbb Z^2:\exists k\in\mathbb Z,\ a=bk\},
   > \]
   > formée par séparation dans \(\mathbb Z^2\).

9. [arithmetique.mdx:39](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:39) — « \(E=\{a-bq:q\in\mathbb Z\}\cap\mathbb N\) ».

   Diagnostic : l’image est écrite avant de chercher l’ambiant disponible. Aucun remplacement n’est nécessaire.

   Proposition minimale :

   > Posons
   > \[
   > E:=\{r\in\mathbb N:\exists q\in\mathbb Z,\ r=a-bq\},
   > \]
   > formé par séparation dans \(\mathbb N\).

10. [arithmetique.mdx:63](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:63) — « l’ensemble de leurs diviseurs communs » ; « \(\mathrm{pgcd}(a,b)\) ».

   Diagnostic : ni l’ensemble ambiant des diviseurs communs ni le graphe de la fonction pgcd ne sont donnés.

   Proposition minimale :

   > Posons
   > \[
   > D(a,b):=\{d\in\mathbb Z:d\mid a\ \text{et}\ d\mid b\},
   > \]
   > par séparation dans \(\mathbb Z\). Son plus grand élément est unique par antisymétrie. Le graphe
   > \[
   > \{((a,b),d)\in(\mathbb Z^2\setminus\{(0,0)\})\times\mathbb Z:
   > d\text{ est le plus grand élément de }D(a,b)\}
   > \]
   > se forme donc par séparation : c’est la fonction \(\mathrm{pgcd}\).

11. [arithmetique.mdx:53](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:53) et [arithmetique.mdx:75](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:75) — unicité du quotient–reste puis « En itérant ».

   Diagnostic : l’existence unique permet de former une fonction de division, mais ce graphe manque. L’itération passe ensuite à un théorème de récursion sans exhiber une fonction de pas totale.

   Proposition minimale :

   > L’unicité forme d’abord, par séparation, la fonction
   > \[
   > \operatorname{Div}:(a,b)\longmapsto(q,r)
   > \]
   > sur \(\mathbb Z\times\mathbb N^*\). Sur les couples de naturels, posons ensuite
   > \[
   > \delta(x,0):=(x,0),\qquad
   > \delta(x,y):=(y,r(x,y))\quad(y>0),
   > \]
   > où \(r(x,y)\) est le reste fourni par \(\operatorname{Div}\). Son graphe se forme par séparation et \(\delta:\mathbb N^2\to\mathbb N^2\) est totale. Le théorème de récursion forme alors la suite des états de l’algorithme.

12. [arithmetique.mdx:91](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:91) — « \(I=\{au+bv:u,v\in\mathbb Z\}\) ».

   Diagnostic : même image non formée, alors que ℤ est un ambiant immédiat.

   Proposition minimale :

   > Posons
   > \[
   > I:=\{x\in\mathbb Z:\exists u,v\in\mathbb Z,\ x=au+bv\},
   > \qquad
   > I^+:=\{x\in\mathbb N:x\neq0\ \text{et}\ x\in I\},
   > \]
   > deux séparations dans des ambiants déjà construits.

13. [arithmetique.mdx:139](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:139) et [arithmetique.mdx:141](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:141) — « L’ensemble des diviseurs de \(n\) qui dépassent \(1\) » ; liste et produit de tous les premiers.

   Diagnostic : le premier ensemble doit être séparé dans ℕ. Pour la suite, il faut aussi former l’ensemble des premiers, une énumération finie et ses produits partiels.

   Proposition minimale :

   > Posons
   > \[
   > D_n^+:=\{d\in\mathbb N:1<d\ \text{et}\ d\mid n\},
   > \qquad
   > \mathcal P:=\{p\in\mathbb N:p\geq2\ \text{et}\ p\text{ est premier}\},
   > \]
   > par séparation. Sous l’hypothèse que \(\mathcal P\) est finie, choisissons une énumération \(i\mapsto p_i\) et formons les produits partiels par la récursion indiquée plus haut.

14. [arithmetique.mdx:191](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:191) — « En notant \(\pi(x)\) le nombre de premiers \(\leq x\) ».

   Diagnostic : la fonction de comptage n’est pas formée ; la finitude de chaque ensemble compté n’est pas justifiée dans le corpus cité.

   Proposition minimale :

   > Pour \(x\geq0\), posons \(P_x:=\{p\in\mathbb N:p\text{ premier et }p\leq x\}\), par séparation. Cet ensemble est contenu dans un segment fini de \(\mathbb N\) ; son cardinal est donc un naturel. On définit \(\pi(x):=|P_x|\), et le graphe de \(\pi\) se forme par séparation.

Passe B : 8 constats.

## Passe C — Contrat des badges

15. [arithmetique.mdx:37](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:37) — définition de \(|z|\) sans bleu.

   Diagnostic : définition notable non badgée.

   Proposition minimale :

   > <Badge niveau="admis">Définition de la valeur absolue ; son graphe est une fonction par totalité de l’ordre.</Badge>

16. [arithmetique.mdx:61](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:61) — définition de \(b\mid a\) sans bleu.

   Proposition minimale :

   > <Badge niveau="admis">Définition de la divisibilité dans ℤ.</Badge>

17. [arithmetique.mdx:63](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:63) — introduction du pgcd sans définition bleue explicite.

   Proposition minimale :

   > On **définit** \(\mathrm{pgcd}(a,b)\) comme le plus grand diviseur commun de \(a\) et \(b\). <Badge niveau="admis">Définition ; l’existence et l’unicité viennent d’être démontrées.</Badge>

18. [arithmetique.mdx:111](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:111) — définition de « premiers entre eux » sans bleu.

   Proposition minimale :

   > <Badge niveau="admis">Définition : « premiers entre eux » signifie « de pgcd égal à \(1\) ».</Badge>

19. [arithmetique.mdx:115](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:115) — définition de nombre premier sans bleu.

   Proposition minimale :

   > <Badge niveau="admis">Définition d’un nombre premier.</Badge>

20. [arithmetique.mdx:191](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:191) — définition de \(\pi\) sans bleu.

   Proposition minimale :

   > <Badge niveau="admis">Définition de la fonction de comptage des nombres premiers.</Badge>

21. [arithmetique.mdx:61](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:61) — badge vert « Deux vérifications directes ».

   Diagnostic : **frontière**, dépendante du constat 1. La borne réclame encore le petit calcul sur \(|dk|\). Après l’ajout proposé au constat 1, le badge devient exact ; sans lui, il survend légèrement la vérification.

22. [arithmetique.mdx:131](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:131) — « cette propriété […] caractérise le nombre premier ».

   Diagnostic : le bloc ne démontre que « premier \(\Rightarrow\) propriété d’Euclide ». La réciproque n’est ni déroulée, ni modélisée, ni citée. Le badge vert dépasse donc sa preuve.

   Proposition minimale :

   > <Badge niveau="demontre">Lemme d’Euclide, démontré depuis Bézout. C’est cette propriété — au-delà de la seule liste des diviseurs — qui fera tout le travail et qui inspirera la notion d’élément premier dans un anneau.</Badge>

23. [arithmetique.mdx:153](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:153) — badge vert « intacte depuis 23 siècles ».

   Diagnostic : le badge mêle au théorème démontré une affirmation historique littérale non démontrée et manifestement incompatible avec la rédaction moderne de la page.

   Proposition minimale :

   > <Badge niveau="demontre">Démonstration classique d’Euclide, déroulée intégralement ci-dessus.</Badge>

24. [arithmetique.mdx:165](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:165) — badge vert « Existence par récurrence forte ».

   Diagnostic : violation du contrat vert tant que la propriété portant sur tous les naturels et la positivité du cofacteur ne sont pas ajoutées. La correction du constat 5 suffit à solder la facture.

25. [arithmetique.mdx:169](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:169) et [arithmetique.mdx:179](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:179) — titre « l’esquisse honnête », puis badge vert « unicité par le lemme d’Euclide ».

   Diagnostic : **violation la plus grave du contrat**. Une esquisse n’est aucun des trois abris du vert. L’extension aux produits, l’induction d’annulation et le cas terminal manquent ; de plus, le résultat affiché emploie la forme par puissances, plus forte que la seule égalité de deux listes discutée dans l’encart.

   Proposition minimale : insérer les deux courts paragraphes du constat 6, renommer l’encart :

   > `titre="Unicité de la factorisation : la démonstration"`

   puis conserver le badge vert seulement après avoir précisé la forme par puissances comme au constat 27 ci-dessous.

Les badges verts des lignes 55 et 107 sont correctement adossés à des preuves déroulées. Ceux des lignes 197 et 213 satisfont le troisième abri par une référence explicite. Le bleu de la ligne 183 et les deux jaunes des lignes 203 et 205 sont taxonomiquement conformes.

Passe C : 11 constats.

## Passe D — Vocabulaire et cohérence

26. [arithmetique.mdx:35](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:35) — première occurrence de \(\mathbb N^*\).

   Diagnostic : cette notation n’est définie ni dans les quatre prérequis ni dans le glossaire.

   Proposition minimale :

   > Notons \(\mathbb N^*:=\mathbb N\setminus\{0\}\), l’ensemble des naturels strictement positifs. <Badge niveau="admis">Définition de notation.</Badge>

27. [arithmetique.mdx:165](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:165) et [arithmetique.mdx:171](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:171) — « produit de premiers », « deux produits de premiers ».

   Diagnostic : « liste finie », « produit fini » et les produits partiels ne sont définis nulle part dans le corpus. Ce manque nourrit à la fois la preuve d’Euclide et le théorème fondamental.

   Proposition minimale :

   > Par produit fini \(a_1\cdots a_k\), nous entendrons la dernière valeur des produits partiels \(P_0:=1\), \(P_{i+1}:=P_i a_{i+1}\), formés par récursion. Un « produit de premiers » est un tel produit dont chaque facteur est premier.

28. [arithmetique.mdx:177](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:177) — « \(n=p_1^{\alpha_1}\cdots p_m^{\alpha_m}\) de manière unique à l’ordre des facteurs près ».

   Diagnostic : les \(p_i\) ne sont pas déclarés premiers ni distincts ; les \(\alpha_i\) ne sont pas quantifiés ; sans ces conditions, l’unicité affichée est fausse. Le passage de la liste de facteurs à la forme regroupée par puissances n’est pas dit.

   Proposition minimale :

   > \[
   > \forall n\geq2,\quad
   > n=p_1^{\alpha_1}\cdots p_m^{\alpha_m},
   > \]
   > où les \(p_i\) sont des nombres premiers deux à deux distincts et les \(\alpha_i\in\mathbb N^*\). Les couples \((p_i,\alpha_i)\) sont uniques à permutation près.
   >
   > En regroupant les facteurs égaux dans l’unique liste obtenue ci-dessus, on obtient cette forme par puissances.

29. [arithmetique.mdx:23](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:23) et [arithmetique.mdx:25](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:25) — « Un seul outil, trois fois » ; « elle va servir trois fois ».

   Diagnostic : le compte n’est pas conforme. Après les trois services numérotés, le bon ordre sert encore au diviseur premier minimal, ligne 139, puis la récurrence forte qui en dérive sert à la factorisation, ligne 165.

   Proposition minimale :

   > `titre="Un seul outil, trois premiers services : le bon ordre"`
   >
   > Il va **d’abord** servir trois fois, et à chaque fois produire un objet ou une terminaison par la même idée.

30. [arithmetique.mdx:191](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:191) à [arithmetique.mdx:197](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:197) — \(\pi(x)\), \(\ln x\), \(\sim\), « analyse complexe », « fonction zêta ».

   Diagnostic : \(\pi\) est seulement paraphrasée ; \(\ln\) et l’équivalence asymptotique ne sont pas définis en amont. Les deux autres termes sont explicatifs mais également futurs. Une citation peut abriter le théorème, pas rendre sa notation intelligible.

   Proposition minimale :

   > Ici \(\pi(x)\) désigne le nombre de premiers inférieurs ou égaux à \(x\), \(\ln\) le logarithme naturel, et \(f(x)\sim g(x)\) signifie que \(f(x)/g(x)\to1\). Ces deux dernières notions seront construites en partie V ; nous ne les utilisons ici que pour lire l’énoncé cité.

Passe D : 5 constats.

## Passe E — Auto-contrôle anti-faux-positifs

Après relecture des passages complets :

- Aucun constat n’est retenu contre la positivité de \(a^2+b^2\), ligne 91 : la règle des signes, l’ordre additif et l’intégrité suffisent, et la justification est donnée dans la phrase.
- Aucun constat n’est retenu contre le lemme du diviseur premier, ligne 139 : définition de premier, minimalité et transitivité suffisent ; seule sa formation ensembliste devait être réclamée.
- Aucun constat n’est retenu contre le bon ordre étendu invoqué ligne 63 : le théorème exact, avec la bonne force, est bien démontré ligne 224 du chapitre sur les réels.
- Les badges verts des deux théorèmes modernes ne sont pas rejetés : chacun fournit une cible bibliographique précise, sans que cette relecture ait consulté la cible.
- Le seul constat discutable conservé est celui de la borne des diviseurs, explicitement marqué « frontière ».

Passe E : 0 constat supplémentaire.

## Points de style et de notation

- [arithmetique.mdx:19](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:19) — « sans en changer une ligne » est littéralement incompatible avec la formulation et les notations modernes. Remplacer par : « et nous en reprendrons l’argument dans toute sa force ».
- [arithmetique.mdx:41](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:41) — « produit de positifs » alors que \(b-1\) ou \(|a|\) peut être nul. Remplacer par « produit de deux entiers \(\geq0\) ».
- [arithmetique.mdx:125](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:125) — `$\ pub + avb = b$` contient une commande d’espacement parasite. Écrire simplement \(pub+avb=b\).

## Boucle de saturation

Une seconde boucle complète A→B→C→D→E a été menée à partir des constats ci-dessus :

- passe A, boucle 2 : 0 nouveau constat ;
- passe B, boucle 2 : 0 nouveau constat ;
- passe C, boucle 2 : 0 nouveau constat ;
- passe D, boucle 2 : 0 nouveau constat ;
- passe E, boucle 2 : 0 nouveau constat.

La boucle s’arrête donc sur une passe complète sans découverte nouvelle.

## Priorités

1. **Priorité critique — contrat vert** : compléter la preuve d’unicité du théorème fondamental et aligner son énoncé par puissances ; compléter aussi l’application de la récurrence forte. Tant que ce n’est pas fait, les verts des lignes 165 et 179 violent le contrat.
2. **Priorité haute — charpente ZF** : former la fonction de division, la fonction de pas et la suite de l’algorithme ; former également \(\mathrm{pgcd}\), \(E\), \(I\), la divisibilité et les produits finis.
3. **Priorité haute — portée exacte** : borner le lemme du pgcd aux paires admissibles, normaliser les signes au lancement de l’algorithme et démontrer le sens retour de l’équivalence de Bézout.
4. **Priorité moyenne — taxonomie** : ajouter les six badges bleus de définition manquants.
5. **Priorité moyenne — vocabulaire et annonces** : définir \(\mathbb N^*\), les produits finis et la notation asymptotique ; corriger le compte « trois fois ».
6. **Priorité basse — souffle et typographie** : conserver la voix actuelle en corrigeant seulement les trois formulations signalées à part.