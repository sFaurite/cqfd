# Rapport de relecture

## Passe 0 — Provenance

SHA relu : `cdfe899203488b0c26225984e62ff0a30ec7f5d1`.

Fichiers lus intégralement :

- `src/pages/maths/partie-vi/axiome-du-choix.mdx` — 137 lignes — « Le neuvième axiome »
- `src/pages/maths/partie-v/suites-limites.mdx` — 310 lignes — « L'analyse commence — et elle ne coûte aucun axiome »
- `src/pages/maths/partie-i/methode-axiomatique.mdx` — 218 lignes — « Pourquoi commencer par poser des règles du jeu »
- `src/pages/maths/partie-ii/entiers-naturels.mdx` — 208 lignes — « L'idée : chaque nombre est l'ensemble de ceux d'avant »
- `src/pages/maths/partie-iii/denombrables.mdx` — 170 lignes — « Dénombrable : l'infini que l'on peut mettre en file »
- `src/pages/maths/partie-v/continuite.mdx` — 259 lignes — « Une fonction n'est pas un dessin »
- `src/pages/maths/partie-v/integrale.mdx` — 255 lignes — « L'aire : la construire, pas la supposer »
- `src/pages/maths/partie-iii/equipotence.mdx` — 154 lignes — « Peut-on compter l'infini ? »
- `src/pages/maths/partie-i/relations-fonctions.mdx` — 150 lignes — « Relier les objets entre eux »
- `src/pages/maths/partie-i/ensembles-zf.mdx` — 183 lignes — « Le sol de tout l'édifice »
- `src/pages/maths/partie-iii/hypothese-continu.mdx` — 122 lignes — « La question laissée ouverte »
- `src/pages/maths/methodologie.mdx` — 54 lignes — « Les quatre niveaux »
- `src/pages/maths/comment-lire.mdx` — 100 lignes — « Les encadrés “Hypothèses de départ” »
- `src/data/maths/glossary.ts` — 99 lignes — aucun titre Markdown ; première rubrique commentée : « Partie I : méthode axiomatique et ensembles ».

Les dix `<Prereq>` sortants se résolvent. Les six dettes des lignes 51–56 correspondent exactement aux annonces amont :

- Dedekind-infini et trichotomie : chapitre 10 ;
- réunion dénombrable : chapitre 11 ;
- caractérisation séquentielle et bornes atteintes : chapitre 20 ;
- Heine : chapitre 22.

Les renvois retour vers le chapitre 25 sont présents, parfois textuels plutôt que cliquables. Les annonces des axiomes, de Bolzano–Weierstrass et de CH sont cohérentes.

**Passe 0 : 0 constat bloquant.**

## Passe A — Trace des dépendances

### Carte complète des preuves

- **Choix fini, lignes 36–43** : élimination de `∃` démontrée/posée au chapitre 1 ; récurrence démontrée au chapitre 4 ; définition ensembliste d’une fonction au chapitre 3 ; définition de « fini » au chapitre 10. La base, le graphe du prolongement et le transport depuis un indice fini arbitraire manquent.
- **Six dettes, lignes 51–56** : chacune est retrouvée dans le chapitre annoncé. Ce sont des méta-théorèmes cités sous l’abri commun de la ligne 49.
- **Bon ordre ⇒ AC, ligne 85** : réunion de la famille, existence et unicité du minimum, puis formation du graphe de la fonction de choix.
- **AC ⇒ Zorn, ligne 87** : choix de prolongements, récursion transfinie et argument d’arrêt de type Hartogs. Ces deux derniers outils ne sont pas amont ; le passage l’avoue et renvoie à une source ligne 91.
- **Zorn ⇒ bon ordre, ligne 89** : ensemble des bons ordres partiels, ordre par prolongement initial, réunion d’une chaîne, conservation du bon ordre, extension par un nouvel élément.
- **Sections et bases, ligne 94** : non-vacuité des fibres et AC pour le sens direct ; somme disjointe nécessaire pour la réciproque. Le résultat sur les bases est cité.
- **Vitali, lignes 101–107** : relation d’équivalence, quotient, choix d’un représentant, disjonction des translatés, encadrement de leur réunion, dénombrabilité des rationnels, invariance, positivité, normalisation et additivité de la longueur.
- **Banach–Tarski, lignes 112–123** : théorème et mécanisme cités, non prétendus démontrés intégralement.
- **Indépendance et AD, lignes 127–130** : méta-théorèmes cités.

### Constats

1. « on prolonge \(f\) en posant \(f(n+1):=x\) » ([ligne 39](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:39)) → La récurrence ne traite ni le cas initial \(n=0\), ni les indices de von Neumann correctement — après \(n\), le nouvel indice est \(n\), non \(n+1\) —, ni le passage d’une famille indexée par \(n\) à une famille finie arbitraire. Le caractère fonctionnel du prolongement est seulement affirmé → Proposition minimale :

   > **Étape 2 — récurrence.** Pour \(n=0\), la fonction vide choisit dans l’unique famille indexée par \(0\). Supposons le résultat pour toute famille \((A_i)_{i\in n}\). Pour une famille indexée par \(n+1=n\cup\{n\}\), l’hypothèse fournit \(f\) sur \(n\) ; l’étape 1 nomme \(x\in A_n\), et \(f':=f\cup\{(n,x)\}\) est une fonction de choix sur \(n+1\). Enfin, toute famille finie se réindexe par un entier \(n\), par la définition même de « fini ».

2. **Frontière** — « \(\mathsf{AC}_\omega\) suffit — et il le faut vraiment » ([ligne 51](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:51)) → Le modèle de Feferman–Lévy montre que ZF seul ne suffit pas ; il ne démontre pas, dans le corpus, que le théorème est exactement équivalent à \(\mathsf{AC}_\omega\). La dépendance amont dit seulement « \(\mathsf{AC}_\omega\) suffit » et « des modèles le mettent en défaut » → Proposition minimale :

   > le choix dénombrable \(\mathsf{AC}_\omega\) suffit — et ZF seul ne suffit réellement pas, comme le montre le modèle de Feferman–Lévy.

3. « c'est AC déguisé, et c'en est même un équivalent » ([ligne 94](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:94)) → Seul AC ⇒ « toute surjection admet une section » est esquissé. Le retour, indispensable au mot « équivalent », manque → Proposition minimale :

   > Réciproquement, donnée une famille \((A_i)_{i\in I}\) d’ensembles non vides, la projection
   > \[
   > p:\{(i,x)\in I\times\bigcup_iA_i:x\in A_i\}\to I,\qquad p(i,x)=i,
   > \]
   > est surjective. Une section \(s(i)=(i,x_i)\) fournit alors la fonction de choix \(i\mapsto x_i\). C’est donc bien un équivalent d’AC.

4. « Ils sont deux à deux disjoints […] jamais un nombre entre \(1\) et \(3\) » ([lignes 103–107](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:103)) → Deux sous-pas et plusieurs hypothèses sont absents. Une égalité \(v+q=w+r\) donne d’abord \(v=w\), puis \(q=r\). L’encadrement n’impose une valeur entre 1 et 3 que si \(\mu\) est non négative, monotone et normalise les intervalles ; la monotonie découle de la non-négativité et de l’additivité, mais la non-négativité et la normalisation ne sont jamais posées → Proposition minimale :

   > Si \(v+q=w+r\), alors \(v-w=r-q\in\mathbb Q\) : \(v\) et \(w\) représentent la même classe, donc \(v=w\), puis \(q=r\). Les translatés sont donc disjoints. Supposons maintenant une longueur \(\mu\), non négative, invariante par translation, dénombrablement additive et vérifiant \(\mu([a,b])=b-a\). Elle est alors monotone ; l’encadrement impose
   > \[
   > 1\leq\mu\!\left(\bigcup_q(V+q)\right)\leq3,
   > \]
   > tandis que l’additivité donne \(0\) ou \(+\infty\) : contradiction.

**Passe A : 4 constats.**

## Passe B — Formations ensemblistes

5. « Pour toute famille \((A_i)_{i\in I}\) […] il existe une fonction \(f\) » ([ligne 23](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:23)) → « Famille » et le domaine exact de \(f\) ne sont pas formalisés, alors que l’encadré annonce l’énoncé précis d’AC → Proposition minimale :

   > Pour tout ensemble \(I\) et toute fonction \(A\) de domaine \(I\), dont chaque valeur \(A(i)\) est non vide, il existe une fonction \(f\) de domaine \(I\) telle que \(f(i)\in A(i)\) pour tout \(i\in I\).

6. « on prolonge \(f\) » ([ligne 39](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:39)) → Aucun graphe ni aucune vérification de totalité/univocité → La correction du point 1 doit conserver explicitement \(f'=f\cup\{(n,x)\}\), formé par paire puis réunion ; \(n\notin\operatorname{dom}(f)=n\) garantit l’univocité.

7. « Le choix dépendant DC autorise […] des choix successifs » ([ligne 59](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:59)) → Les deux fragments comparés ne sont pas énoncés comme principes ensemblistes → Proposition minimale :

   > \(\mathsf{AC}_\omega\) affirme le choix pour toute famille \((A_n)_{n\in\mathbb N}\) d’ensembles non vides. DC affirme que, pour tout ensemble non vide \(X\) et toute relation \(R\subseteq X\times X\) telle que \(\forall x\in X\,\exists y\in X,\ xRy\), il existe \(u:\mathbb N\to X\) vérifiant \(u(n)Ru(n+1)\).

8. « poser \(f(i):=\min A_i\) définit une fonction » ([ligne 85](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:85)) → L’existence et l’unicité du minimum sont disponibles, mais le graphe n’est pas formé → Proposition minimale :

   > Si \(U=\bigcup_{i\in I}A_i\), posons
   > \[
   > f:=\{(i,x)\in I\times U:x\in A_i\text{ et }\forall y\in A_i,\ x\le y\}.
   > \]
   > Séparation forme ce graphe ; le bon ordre donne sa totalité et l’ordre donne son univocité.

9. « Considérons l'ensemble des bons ordres portant sur des parties de \(X\) » ([ligne 89](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:89)) → L’ambiant existe sans remplacement mais n’est pas nommé ; l’ordre de prolongement non plus → Proposition minimale :

   > Ces bons ordres forment, par séparation,
   > \[
   > W_X:=\{(Y,R)\in\mathcal P(X)\times\mathcal P(X\times X):R\text{ bien ordonne }Y\}.
   > \]
   > Le prolongement initial est une relation formée par séparation dans \(W_X\times W_X\). Pour une chaîne, les domaines et relations à réunir se séparent respectivement dans \(\mathcal P(X)\) et \(\mathcal P(X\times X)\), puis l’axiome de la réunion s’applique.

10. « les fibres \(g^{-1}(b)\) forment une famille » ([ligne 94](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:94)) → Chaque fibre est formable par séparation dans \(A\), mais la famille passée à AC n’est pas construite → Proposition minimale :

   > Pour \(b\in B\), posons \(F_b:=\{a\in A:g(a)=b\}\). Chaque \(F_b\) existe par séparation dans \(A\), et le graphe \(b\mapsto F_b\) se forme par séparation dans \(B\times\mathcal P(A)\).

11. « déclarons \(x\sim y\) […] choisir un représentant […] formant un ensemble \(V\) » ([ligne 101](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:101)) → La relation et l’image de la fonction de choix ne sont pas formées → Proposition minimale :

   > Posons
   > \[
   > R:=\{(x,y)\in[0,1]^2:x-y\in\mathbb Q\},
   > \]
   > par séparation. AC appliqué au quotient fournit \(c:[0,1]/R\to[0,1]\), avec \(c(C)\in C\). Enfin
   > \[
   > V:=\{x\in[0,1]:\exists C\in[0,1]/R,\ c(C)=x\}
   > \]
   > existe par séparation dans \([0,1]\).

12. « considérons les translatés \(V+q\) […] \(\bigcup_q(V+q)\) » ([lignes 103–105](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:103)) → Les translatés, leur famille et leur réunion restent informels. Aucun remplacement n’est nécessaire → Proposition minimale :

   > Pour \(q\in\mathbb Q\cap[-1,1]\), \(V+q:=\{y\in[-1,2]:\exists v\in V,\ y=v+q\}\) existe par séparation. Leur réunion peut se former directement :
   > \[
   > W:=\{y\in[-1,2]:\exists q\in\mathbb Q\cap[-1,1]\ \exists v\in V,\ y=v+q\}.
   > \]

**Passe B : 8 constats.**

## Passe C — Contrat des badges

13. « Implications strictes établies par construction de modèles » ([ligne 59](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:59)) → **Violation grave du contrat vert.** Aucune preuve n’est déroulée, aucun modèle n’est nommé et déroulé, et l’infobulle n’indique aucune référence. La référence collective de la ligne 49 vise explicitement les six dettes précédentes → Proposition minimale :

   > Méta-théorème cité : les implications \(\mathrm{AC}\Rightarrow\mathrm{DC}\Rightarrow\mathsf{AC}_\omega\) sont strictes. [Ajouter ici une référence précise.]

   À défaut de référence précise, retirer le badge vert.

14. « dans certains modèles de ZFC, aucun bon ordre de \(\mathbb R\) n'est définissable » ([ligne 80](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:80)) → **Violation grave du contrat vert.** Le badge dit « cité », mais ne cite rien. L’énoncé est en outre trop large sans « sans paramètres » → Proposition minimale :

   > Méta-théorème de cohérence relative cité : dans certains modèles de ZFC, aucun bon ordre de \(\mathbb R\) n’est définissable **sans paramètres**. [Référence précise.]

15. « Résultats démontrés via AC/Zorn » ([ligne 94](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:94)) → **Violation grave pour le premier résultat.** Le lien fourni concerne le théorème de la base ; l’équivalence des sections n’a ni preuve complète ni référence → Après ajout du sens retour proposé au point 3 :

   > « Toute surjection admet une section » est démontré ici équivalent à AC ; le théorème de la base est cité, sa preuve dépassant le vocabulaire construit dans ce cours. [Lien existant.]

16. « Théorème d'existence (Vitali) : sous AC, il existe une partie non mesurable » ([ligne 107](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:107)) → **Violation grave de portée.** Le cours n’a défini ni mesure ni mesurabilité ; l’argument, même réparé, établit seulement l’impossibilité d’étendre la longueur des intervalles à tous les ensembles en conservant les propriétés précisées → Proposition minimale :

   > Sous AC, il existe \(V\subseteq[0,1]\) qu’aucune longueur non négative, invariante par translation, dénombrablement additive et prolongeant la longueur des intervalles ne peut mesurer.

   Autre solution conforme : conserver « non mesurable », mais le traiter explicitement comme théorème cité avec une référence précise.

**Passe C : 4 constats.**

## Passe D — Vocabulaire et cohérence

17. « seul le choix infini sans règle exige AC » ([ligne 43](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:43)) → Formulation trop absolue : certaines familles infinies se choisissent dans ZF, notamment lorsqu’un ordre fournit un minimum. AC porte sur toutes les familles arbitraires → Proposition minimale :

   > \[
   > \boxed{\text{Le choix fini se démontre ; choisir dans toute famille arbitraire, sans règle uniforme, c’est AC.}}
   > \]

18. « à chaque rang \(n\), […] \(1/n\) », « \(M-\tfrac1n\) », « pour chaque \(n\) » ([lignes 52–54](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:52)) → Dans le cours, \(0\in\mathbb N\). Les expressions sont indéfinies au rang 0. Le défaut est hérité des passages amont : continuité ligne 91, bornes atteintes ligne 218 et Heine lignes 137–139 → Proposition minimale, dans tous ces passages :

   > pour chaque entier \(n\ge1\).

19. « DC […] indispensable pour construire une suite pas à pas » ([ligne 59](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:59)) → Contredit les constructions amont par récursion : une règle univoque construit une suite dans ZF. DC intervient lorsque le prochain terme existe mais n’est pas déterminé de manière unique → Proposition minimale :

   > DC autorise des choix successifs **non uniques**, chacun dépendant du précédent ; une récursion gouvernée par une règle unique, elle, reste un théorème de ZF.

20. « élément maximal » ([lignes 64–68](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:64)) → « Chaîne » et « majorant » sont définis, mais « maximal » ne l’est ni amont ni dans un glossaire admissible ; l’entrée du glossaire renvoie précisément vers cette page et ne compte donc pas → Proposition minimale à la ligne 64 :

   > Un élément \(p\in P\) est **maximal** s’il n’existe aucun \(q\in P\) tel que \(p<q\).

21. « qu'aucune formule n'en définisse jamais un » ([ligne 80](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:80)) → Sans la restriction « sans paramètres », l’énoncé est faux dans le langage du cours : une relation donnée se définit en la prenant elle-même comme paramètre. Le chapitre des fonctions distingue déjà explicitement les formules « sans paramètres » → Ajouter « sans paramètres », comme au point 14.

22. « \(g^{-1}(b)\) » ([ligne 94](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:94)) → Contredit la convention du chapitre 3 : \(g^{-1}\) ne désigne une fonction réciproque que si \(g\) est bijective ; une fibre est une image réciproque, notée avec crochets → Remplacer partout dans cette phrase par :

   > \(g^{-1}[\{b\}]\).

23. « Tout espace vectoriel admet une base […] parties libres » ([ligne 94](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:94)) → « Espace vectoriel », « partie libre », « engendrer » et « base » ne sont définis dans aucune dépendance ni dans une entrée amont du glossaire. Le texte reconnaît lui-même l’absence de construction → Correction minimale strictement conforme : supprimer ce second usage. Sinon, il faut introduire ces quatre notions avant l’énoncé, ce qui serait moins ciblé.

24. **Frontière** — « Les cinq morceaux sont non mesurables » ([ligne 119](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:119)) → Le théorème encadré et l’argument de conservation montrent seulement que les cinq morceaux ne peuvent pas être **tous** mesurables. Le corpus ne démontre pas séparément que chacun des cinq morceaux de la construction citée est non mesurable → Proposition minimale :

   > Les cinq morceaux ne peuvent pas être tous mesurables : sinon l’additivité et l’invariance du volume interdiraient le dédoublement.

25. « Les mots qu'elles engendrent […] ne se simplifient jamais […] groupe libre […] \(SO(3)\) […] orbite » ([ligne 122](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:122)) → Les mots contenant \(aa^{-1}\) se simplifient ; la propriété correcte concerne les mots **réduits non vides**. « Groupe libre », « générateur », \(SO(3)\) et « orbite » ne sont pas définis amont → Proposition minimale :

   > Deux rotations bien choisies engendrent un groupe libre : aucun mot **réduit non vide** en \(a^{\pm1},b^{\pm1}\) ne représente l’identité. Ce groupe se loge dans \(SO(3)\), le groupe des rotations de l’espace. L’orbite d’un point est l’ensemble de toutes ses images sous ces rotations.

26. « L'axiome de détermination (AD), issu de la théorie des jeux » ([ligne 130](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:130)) → Le nom et deux conséquences sont donnés, mais pas l’énoncé technique de l’axiome ; aucune définition amont ne le supplée → Proposition minimale :

   > L’axiome de détermination (AD) pose que tout jeu infini à deux joueurs, à information parfaite, sur les entiers est déterminé : l’un des deux joueurs possède une stratégie gagnante.

Les titres et annonces sont conformes. Le compte « six dettes » est exact. Le « servira trois fois » du chapitre 18 se réalise bien dans Héron, les suites adjacentes et Bolzano–Weierstrass.

**Passe D : 10 constats.**

### Points de style

1. « 90 % de ce cours » ([ligne 34](/home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/axiome-du-choix.mdx:34)) donne une précision numérique non comptée, sans bénéfice mathématique → Remplacer simplement par « l’essentiel de ce cours ». Le reste du souffle peut être conservé.

## Passe E — Auto-contrôle anti-faux-positifs

Chaque constat a été relu dans son passage complet et confronté aux dépendances.

Constats volontairement écartés :

- aucun reproche aux six badges verts des lignes 51–56 : la ligne 49 les annonce explicitement comme citations et donne une source bibliographique ;
- aucun reproche supplémentaire au cycle Zorn–bon ordre : la ligne 91 fournit une référence et le texte annonce honnêtement une esquisse ; les manques de formation relevés restent toutefois réels dans les phrases qui prétendent « considérer l’ensemble » ou « définir une fonction » ;
- aucun appel indu au remplacement : séparation dans un ambiant nommé suffit pour les fibres, \(V\), les translatés et les bons ordres partiels ;
- aucun AC caché dans Bolzano–Weierstrass : la moitié est choisie par une règle univoque et l’indice suivant par le minimum dans \(\mathbb N\) ;
- le constat sur les cinq morceaux a été conservé avec la mention **frontière**, la source citée pouvant éventuellement justifier la version forte sans que le corpus permette de le contrôler.

**Passe E : 0 constat supplémentaire ; 1 constat-frontière conservé.**

## Second tour A–E

Une seconde lecture complète a recherché uniquement des constats nouveaux :

- **Passe A : 0 nouveau constat**
- **Passe B : 0 nouveau constat**
- **Passe C : 0 nouveau constat**
- **Passe D : 0 nouveau constat**
- **Passe E : 0 nouveau constat**

La boucle s’arrête donc sur une passe complète sans nouveauté.

## Priorités

1. **Urgence maximale — contrat vert** : lignes 59, 80, 94 et 107. Ce sont les quatre violations ou surportées de badge.
2. **Validité mathématique** : réparer le choix fini, le sens retour des sections et les hypothèses de l’argument de Vitali.
3. **Charpente ZF** : formaliser l’énoncé d’AC et nommer les ambiants des lignes 85, 89, 94, 101 et 103.
4. **Précision** : \(n\ge1\), \(g^{-1}[\{b\}]\), « sans paramètres », DC limité aux choix non uniques.
5. **Vocabulaire** : définir « maximal », les termes du groupe libre et AD ; supprimer ou véritablement introduire le bloc sur les espaces vectoriels.

Aucun fichier n’a été modifié.