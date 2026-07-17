# Rapport de relecture

## Passe 0 — provenance

SHA relu : `2330a69723d903d1a4b48e2871bb4980e58bb811`.

Aucun accès au Web, à l’historique Git ou à une autre version du cours.

| Fichier lu intégralement | Lignes | Premier titre de section |
|---|---:|---|
| `src/pages/maths/partie-vi/grandes-conjectures.mdx` | 103 | « Le chapitre du badge jaune » |
| `src/pages/maths/partie-iii/hypothese-continu.mdx` | 122 | « La question laissée ouverte » |
| `src/pages/maths/partie-vi/godel.mdx` | 176 | « Faire des mathématiques *sur* les mathématiques » |
| `src/pages/maths/methodologie.mdx` | 54 | « Les quatre niveaux » |
| `src/pages/maths/partie-v/exponentielle.mdx` | 253 | « La définition qui contient tout » |
| `src/pages/maths/partie-v/series.mdx` | 247 | « Sommer une infinité de termes sans rien inventer » |
| `src/pages/maths/partie-iv/arithmetique.mdx` | 219 | « Le plus vieux chapitre, et le plus vivant » |
| `src/pages/maths/partie-i/methode-axiomatique.mdx` | 218 | « Pourquoi commencer par poser des règles du jeu » |
| `src/pages/maths/comment-lire.mdx` | 100 | « Les encadrés “Hypothèses de départ” » |
| `src/data/maths/glossary.ts` | 99 | aucun titre Markdown ; première entrée structurante : « Axiome » |

Tous les renvois internes rencontrés dans ce corpus résolvent vers un fichier local. Les sept prérequis distincts de la page cible existent et contiennent bien les résultats annoncés : indécidabilité conditionnelle de CH, théorèmes de Gödel, puissances réelles, séries, factorisation unique, infinité et répartition des premiers, définition d’une démonstration.

Dans l’autre sens :

- la méthode axiomatique renvoie à la page cible pour la réfutation de la conjecture d’Euler ;
- le glossaire y renvoie pour « Conjecture » et « Hypothèse de Riemann » ;
- la page cible fournit bien ces contenus.

Aucune incohérence de provenance ou de renvoi n’impose l’arrêt.

**Passe 0 : 0 constat bloquant.**

---

## Passe A — trace des dépendances

### Inventaire des preuves de la page

1. **Argument conditionnel sur Goldbach, lignes 23–27.**  
   Il utilise : la mise sous forme existentielle de la négation ; la décidabilité finie des prédicats « pair », « premier » et \(p+q=n\) sous les bornes \(p,q\le n\) ; la \(\Sigma _1\)-complétude de PA, précisément citée ligne 25 ; la définition d’« indécidable » ; la contraposée, établie dans la méthode axiomatique ; enfin la logique classique pour passer de « aucun contre-exemple » à Goldbach. Sous réserve de la formalisation bornée réclamée en passe B, la trace se ferme.

2. **Convergence de \(\zeta(s)\), ligne 37.**  
   Elle utilise : la définition \(n^s=\exp(s\ln n)\), ligne 148 du chapitre sur l’exponentielle ; la positivité et la monotonie de \(\exp\), ainsi que la monotonie de sa réciproque \(\ln\) ; le fait que le paquet \([2^j,2^{j+1}[\cap\mathbb N\) compte \(2^j\) indices ; la décroissance de \(n\mapsto n^{-s}\) pour \(s>1\) ; la série géométrique démontrée aux lignes 70–75 du chapitre sur les séries ; le théorème de comparaison et la convergence monotone, lignes 132–145. La trace se ferme. Le graphe de la fonction reste toutefois à former en passe B.

3. **Produit d’Euler, lignes 39–45.**  
   La série géométrique et la factorisation unique sont disponibles avec la bonne force. Manquent en revanche la définition du produit infini, le passage par des produits finis, puis le passage à la limite. La trace ne se ferme pas.

4. **Réfutation d’Euler par contre-exemple, lignes 91–95.**  
   Les opérations entières sont établies en amont. La page ne déroule pas le calcul des puissances, mais le badge se place sous l’abri d’une citation nommée et liée ; je ne réclame donc pas une seconde vérification locale.

Les autres badges verts prétendent citer des théorèmes extérieurs plutôt que donner des preuves locales ; leur portée est contrôlée en passe C.

### Constats

**A1. Produit d’Euler non démontré**

> [Lignes 41 et 45](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:41>) — « vérification heuristique, non la preuve complète » ; « interversion produit infini–somme infinie […] que nous ne détaillons pas ».

**Diagnostic.** La factorisation unique ne justifie que l’unicité des coefficients formels. Elle ne forme pas le produit infini et ne justifie ni son existence ni l’interversion. La preuve annoncée par le vert est donc réellement absente.

**Correction minimale proposée.**

> Pour \(y\in\mathbb N\), posons le produit **fini**
> \[
> P_y(s):=\prod_{\substack{p\le y\\p\ \mathrm{premier}}}\frac1{1-p^{-s}}.
> \]
> En multipliant un nombre fini de séries géométriques absolument convergentes — le théorème de Mertens du chapitre 23 l’autorise —, la factorisation unique donne
> \[
> P_y(s)=\sum_{\substack{n\ge1\\\text{tout facteur premier de }n\le y}}n^{-s}.
> \]
> Ainsi \(P_y(s)\le\zeta(s)\). Réciproquement, si \(y\ge N\), tous les facteurs premiers de chaque \(n\le N\) sont \(\le y\), donc
> \[
> P_y(s)\ge\sum_{n=1}^{N}n^{-s}.
> \]
> En faisant tendre d’abord \(y\), puis \(N\), les deux inégalités donnent l’identité d’Euler.

**A2. Les faits sur les zéros débordent la citation**

> [Ligne 49](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:49>) — le badge cite seulement « existence et unicité du prolongement », puis le texte affirme les zéros triviaux et la bande \(0<\operatorname{Re}(s)<1\).

**Diagnostic.** Ces propriétés ne découlent pas de la seule existence du prolongement et ne sont démontrées dans aucun prérequis. Elles exigent notamment d’autres résultats sur \(\zeta\).

**Correction minimale proposée.**

> <Badge niveau="demontre">Théorèmes cités sans preuve : existence et unicité du prolongement, zéros triviaux aux entiers pairs négatifs, et localisation des autres zéros dans la bande \(0<\mathrm{Re}(s)<1\). Réf. : lien ci-dessus.</Badge>

**A3. Le prérequis sur le théorème des nombres premiers n’a pas la force invoquée**

> [Ligne 59](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:59>) — « l’hypothèse équivaut à la meilleure borne d’erreur possible dans le théorème des nombres premiers ».

**Diagnostic.** Le chapitre d’arithmétique démontre ou cite seulement \(\pi(x)\sim x/\ln x\), sans terme d’erreur ni équivalence avec RH. Le lien pointe donc vers un résultat strictement plus faible. « Meilleure borne possible » n’est en outre pas une formulation mathématique précise.

**Correction minimale proposée.**

> La position de ces zéros contrôle l’erreur dans l’approximation des nombres premiers. Une formulation précise relie l’hypothèse de Riemann à une borne explicite sur cette erreur. <Badge niveau="demontre">Équivalence citée sans preuve ; ajouter ici une référence précise portant sur cette formulation, le chapitre d’arithmétique n’établissant que le terme principal.</Badge>

**A4. Le renvoi des écarts bornés nomme le mauvais résultat**

> [Ligne 65](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:65>) — « Fondé sur l’infinité des premiers ».

**Diagnostic.** L’infinité des premiers est beaucoup trop faible pour porter le théorème de Zhang–Maynard. La page liée contient pourtant exactement le théorème requis aux lignes 209–213.

**Correction minimale proposée.**

> Résultat déjà cité au <Prereq href="/maths/partie-iv/arithmetique">théorème des écarts bornés</Prereq>.

**Passe A : 4 constats.**

---

## Passe B — formations ensemblistes

**B1. La forme \(\Sigma _1\) n’est pas écrite avec ses bornes**

> [Ligne 25](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:25>) — « on teste les décompositions \(n=p+q\) avec \(p,q\le n\) ».

**Diagnostic.** Le texte donne l’idée, mais pas la formule qui établit réellement que tous les quantificateurs suivant l’existence de \(n\) sont bornés. Le prédicat de primalité doit lui aussi être rappelé comme borné.

**Correction minimale proposée.**

> Plus explicitement, la négation s’écrit
> \[
> \exists n\in\mathbb N\Big[n\ge4\land
> (\exists m\le n,\ n=2m)\land
> \forall p\le n\,\forall q\le n\,
> \big((p,q\text{ premiers})\Rightarrow p+q\ne n\big)\Big].
> \]
> Après l’unique existence non bornée de \(n\), tous les quantificateurs sont bornés ; « être premier » se formule lui-même en ne testant que les diviseurs \(\le n\). C’est cette forme qui est \(\Sigma _1\).

**B2. Le graphe de \(\zeta\) n’est pas formé**

> [Lignes 33–35](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:33>) — « posons la fonction zêta ».

**Diagnostic.** Une formule donnant une valeur ne suffit pas à former une fonction en ZF. Il faut nommer le domaine, former les sommes partielles et invoquer l’unicité de la limite.

**Correction minimale proposée.**

> Posons \(D:=\{s\in\mathbb R:s>1\}\), formé par séparation. Pour \(s\in D\), la récursion finie forme
> \[
> S_N(s):=\sum_{n=1}^{N}n^{-s}.
> \]
> La majoration ci-dessous montre que \((S_N(s))_N\) converge ; l’unicité de la limite fournit un unique réel \(y\). Le graphe
> \[
> \{(s,y)\in D\times\mathbb R:S_N(s)\to y\}
> \]
> est donc formé par séparation : c’est la fonction \(\zeta\).

**B3. Le produit infini n’a aucun sens défini**

> [Lignes 39 et 45](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:39>) — \(\prod_{p\ \mathrm{premier}}\) et la famille \((k_p)_p\) « presque tous nuls ».

**Diagnostic.** Ni le produit infini ni la famille à support fini ne sont formés. L’ambiant naturel existe pourtant : les premiers \(\le y\) sont une partie de \(y+1\), et leur produit est fini.

**Correction minimale proposée.**

> On définit le produit infini comme la limite, si elle existe, des produits finis
> \[
> P_y(s)=\prod_{\substack{p\le y\\p\ \mathrm{premier}}}(1-p^{-s})^{-1}.
> \]
> L’ensemble des facteurs est formé par séparation dans \(y+1\), et le produit fini par récursion. La preuve proposée en A1 établit ensuite l’existence de la limite.

**B4. Les paquets dyadiques restent informels**

> [Ligne 37](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:37>) — « le paquet des \(2^j\) termes d’indices \(2^j\) à \(2^{j+1}-1\) ».

**Diagnostic.** La borne est correcte, mais l’ensemble d’indices et son cardinal ne sont pas nommés.

**Correction minimale proposée.**

> Pour \(j\in\mathbb N\), posons
> \[
> I_j:=\{n\in\mathbb N:2^j\le n<2^{j+1}\},
> \]
> formé par séparation dans \(2^{j+1}\). La translation \(r\mapsto2^j+r\) met \(2^j\) en bijection avec \(I_j\) : le paquet contient donc exactement \(2^j\) termes.

**B5. L’itération de Collatz n’est pas formée**

> [Ligne 67](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:67>) — « Prenez un entier ; s’il est pair… recommencez ».

**Diagnostic.** Il manque le domaine, le graphe de l’application de transition et la récursion qui forme la suite.

**Correction minimale proposée.**

> Sur \(\mathbb N^*\), définissons
> \[
> C(n)=
> \begin{cases}
> n/2,&n\text{ pair},\\
> 3n+1,&n\text{ impair}.
> \end{cases}
> \]
> La dichotomie pair–impair assure l’unicité, et le graphe est une partie de \(\mathbb N^*\times\mathbb N^*\) formée par séparation. Pour chaque départ \(a\in\mathbb N^*\), le théorème de récursion fournit alors l’unique suite \(u_0=a,\ u_{k+1}=C(u_k)\).

**B6. Les classes \(P\) et \(NP\) n’ont pas d’ambiant**

> [Ligne 69](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:69>) — « La classe NP rassemble les problèmes… ; P… ».

**Diagnostic.** « Tous les problèmes » n’est pas un ambiant ensembliste nommé. Il faut fixer codage et modèle de calcul avant de former ces collections.

**Correction minimale proposée.**

> Fixons un codage des instances par mots binaires et un modèle de machine. Les problèmes de décision sont alors des langages, donc des éléments de \(\mathcal P(\{0,1\}^*)\). Par séparation, \(P\) est l’ensemble de ceux décidables en temps polynomial, et \(NP\) celui de ceux dont les réponses positives possèdent un certificat de longueur polynomiale vérifiable en temps polynomial.

**B7. L’exposant du dernier théorème de Fermat n’est pas quantifié**

> [Ligne 75](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:75>) — « pour \(n\ge3\) ».

**Diagnostic.** Le texte précise la nature de \(x,y,z\), mais pas celle de \(n\).

**Correction minimale proposée.**

> Pour tout \(n\in\mathbb N\) avec \(n\ge3\), il n’existe aucun \(x,y,z\in\mathbb N^*\) tels que \(x^n+y^n=z^n\).

**B8. \(M(x)\) n’est ni défini ni formé**

> [Ligne 97](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:97>) — « une certaine somme arithmétique ».

**Diagnostic.** Une conjecture portant sur une fonction sans définition n’est pas un énoncé mathématique du cours.

**Correction minimale proposée.**

> La fonction de Möbius est définie par la factorisation unique :
> \(\mu(n)=0\) si un carré premier divise \(n\), et
> \(\mu(n)=(-1)^r\) si \(n\) est produit de \(r\) premiers distincts. Pour \(x\ge1\),
> \[
> M(x):=\sum_{1\le n\le\lfloor x\rfloor}\mu(n).
> \]
> C’est une somme finie, formée par récursion.

**B9. La conjecture de Pólya et \(\mathrm{Li}\) ne sont pas formées**

> [Ligne 99](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:99>) — « La conjecture de Pólya […] tombe » ; \(\pi(x)<\mathrm{Li}(x)\).

**Diagnostic.** L’énoncé de Pólya manque entièrement. \(\mathrm{Li}\) n’est défini ni sur la page, ni dans les prérequis, ni dans le glossaire.

**Correction minimale proposée.**

> Posons \(\lambda(n)=(-1)^{\Omega(n)}\), où \(\Omega(n)\) compte les facteurs premiers avec multiplicité, puis
> \[
> L(N):=\sum_{n=1}^{N}\lambda(n).
> \]
> Pólya conjecturait \(L(N)\le0\) pour tout \(N\ge2\).  
> Avant la comparaison suivante, définir également par une formule la convention choisie pour l’intégrale logarithmique \(\mathrm{Li}\), avec un renvoi au chapitre sur l’intégrale.

**Passe B : 9 constats.**

---

## Passe C — contrat des badges

**C1. Trois définitions centrales restent sans bleu**

> [Lignes 33, 67 et 69](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:33>) — définition de \(\zeta\), transition de Collatz, classes \(P\) et \(NP\).

**Diagnostic.** Ce sont des définitions notables, donc bleues selon le contrat.

**Correction minimale proposée.**

> Ajouter après chacune :  
> `<Badge niveau="admis">Définition ; aucune vérité conjecturale ou théorème n’est affirmé par ce baptême.</Badge>`

**C2. Violation majeure du vert sur l’identité d’Euler**

> [Ligne 41](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:41>) — badge vert, mais « vérification heuristique, non la preuve complète ».

**Diagnostic.** Aucun des trois abris n’est présent : pas de preuve, pas de modèle routinier de même nature, pas de référence précise. C’est une violation directe du contrat le plus grave.

**Correction minimale proposée.** Insérer la preuve de A1, ou remplacer l’infobulle par une citation bibliographique précise indiquant explicitement que la preuve vit dans cette référence.

**C3. Seconde violation majeure : une heuristique badgée verte**

> [Ligne 45](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:45>) — `<Badge niveau="demontre">Heuristique…</Badge>`.

**Diagnostic.** Une heuristique n’est pas un théorème et ne relève d’aucune couleur de vérité du cours. Le badge reconnaît lui-même la violation.

**Correction minimale proposée.**

> Supprimer ce badge. Après insertion de la preuve A1, le remplacer éventuellement par :  
> `<Badge niveau="demontre">Identité démontrée ci-dessus par produits finis, factorisation unique et passage monotone à la limite.</Badge>`

**C4. Portée insuffisante du badge sur le prolongement**

> [Ligne 49](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:49>) — le badge couvre seulement « existence et unicité », pas les zéros qui suivent.

**Diagnostic.** La portée déclarée ne correspond pas au paragraphe notable réellement affirmé.

**Correction minimale proposée.** Étendre explicitement le badge comme en A2 ou ajouter un second badge vert après la phrase sur les zéros.

**C5. L’équivalence avec une borne d’erreur n’a aucun badge**

> [Ligne 59](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:59>).

**Diagnostic.** C’est un théorème notable, non une explication purement intuitive. Le jaune de RH ne peut pas couvrir un théorème conditionnel ou équivalent déjà démontré.

**Correction minimale proposée.** Ajouter un vert de citation sous la formulation précise proposée en A3.

**C6. Le badge de Poincaré ne porte sur aucun énoncé**

> [Ligne 77](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:77>) — « Théorème (Perelman…) » sans énoncé de la conjecture.

**Diagnostic.** Le badge vert ne peut pas certifier un résultat qui n’est jamais formulé.

**Correction minimale proposée.**

> **La conjecture de Poincaré.** Toute variété fermée de dimension \(3\), simplement connexe, est homéomorphe à la sphère \(S^3\). Les notions topologiques dépassent ce cours ; nous citons le théorème sans le construire.  
> Conserver ensuite le badge vert et sa référence.

**C7. Introduction d’une cinquième couleur**

> [Ligne 89](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:89>) — « Le jaune peut aussi virer au noir ».

**Diagnostic.** Le contrat fixe exactement quatre couleurs. Une conjecture réfutée reçoit un constat vert : la réfutation est démontrée. Le noir n’existe pas dans la taxonomie.

**Correction minimale proposée.**

> Le jaune peut aussi tomber : une conjecture réfutée cesse d’être conjecture, et sa réfutation porte le vert du démontré.

**C8. La réfutation de Pólya n’a pas de badge propre**

> [Ligne 99](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:99>) — le badge final ne cite que Littlewood.

**Diagnostic.** Le contre-exemple de Pólya est une réfutation distincte et notable. Le vert de Littlewood ne peut pas rétroactivement la couvrir.

**Correction minimale proposée.**

> Après l’énoncé complet formé en B9 :  
> `<Badge niveau="demontre">Réfutation par contre-exemple explicite : \(L(906\,150\,257)>0\). Ajouter ici la référence précise du calcul.</Badge>`

**C9. Le badge de Littlewood contient une affirmation qui n’est pas un théorème**

> [Ligne 99](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:99>) — « aucun calcul ne l’atteindra jamais ».

**Diagnostic.** Littlewood démontre des changements de signe ; il ne démontre pas une impossibilité absolue et éternelle de calcul physique. La portée du vert excède le théorème cité.

**Correction minimale proposée.**

> `<Badge niveau="demontre">Littlewood a démontré que la différence change de signe une infinité de fois ; théorème cité sans preuve. Réf. ↗</Badge>`

**C10. Une vérification quantitative est abritée sous le jaune**

> [Ligne 55](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:55>) — « Vérifiée pour les premiers milliers de milliards de zéros ».

**Diagnostic.** Le statut jaune de RH est correct, mais la vérification quantitative est un fait démontré par calcul, distinct de la conjecture. Elle demande sa propre source précise.

**Correction minimale proposée.**

> `<Badge niveau="conjecture">Non démontrée. Des vérifications numériques très étendues existent ; ajouter une référence précise avant d’en donner un seuil.</Badge>`

**Passe C : 10 constats, dont 2 violations majeures du contrat vert.**

---

## Passe D — vocabulaire et cohérence

**D1. « \(\Sigma _1\) = une simple existence » est trop large**

> [Ligne 25](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:25>).

**Diagnostic.** Toutes les phrases existentielles ne sont pas \(\Sigma _1\). Il faut une existence non bornée suivie d’une formule dont les quantificateurs sont bornés.

**Correction minimale proposée.**

> Un énoncé \(\Sigma _1\) est une existence non bornée suivie d’une propriété arithmétique à quantificateurs bornés. La formule ci-dessous montre que la négation de Goldbach est bien de cette forme.

**D2. Collatz est faux ou incomplet sur « un entier »**

> [Ligne 67](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:67>) — « Prenez un entier ».

**Diagnostic.** La conjecture présentée porte sur les entiers strictement positifs. Avec \(0\), on ne retombe pas sur \(1\) ; les entiers négatifs introduisent d’autres comportements.

**Correction minimale proposée.**

> Prenez un entier **strictement positif**.

**D3. \(P\) et \(NP\) sont définis par « vite »**

> [Ligne 69](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:69>).

**Diagnostic.** « Vite » n’est pas un terme mathématique. \(NP\) concerne les réponses positives de problèmes de décision, des certificats de taille polynomiale et un temps polynomial. Le Sudoku \(9\times9\) fixé est un objet fini, donc ne fournit pas une famille asymptotique.

**Correction minimale proposée.**

> La version **généralisée** du Sudoku fournit une famille de tailles croissantes. Une réponse positive se vérifie en un nombre d’étapes polynomial en la taille de la grille. C’est ce sens précis de « vite » qui définit \(NP\) ; \(P\) exige qu’un algorithme décide lui-même le problème en temps polynomial.

**D4. La factorisation est présentée comme l’écart \(P/NP\)**

> [Ligne 69](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:69>) — « c’est sur cet écart que repose la cryptographie ».

**Diagnostic.** Ce passage suggère que la difficulté de la factorisation serait exactement la question \(P\ne NP\). Le texte n’établit pas ce lien, et \(P\ne NP\) ne suffirait pas à rendre la factorisation difficile.

**Correction minimale proposée.**

> Factoriser illustre un autre problème dont on ignore l’existence d’un algorithme classique rapide ; certaines cryptographies reposent sur cette difficulté supposée. Ce n’est pas une reformulation de \(P\ne NP\).

**D5. La conjecture de Poincaré n’est jamais définie**

> [Ligne 77](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:77>).

**Diagnostic.** Le lecteur apprend qui l’a résolue, mais pas ce qu’elle affirme. Le glossaire ne la définit pas.

**Correction minimale proposée.** Insérer l’énoncé exact proposé en C6 et signaler immédiatement que « variété », « simplement connexe » et « homéomorphe » sont hors parcours.

**D6 — frontière. Le théorème des quatre couleurs est trop informel**

> [Ligne 79](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:79>) — « Toute carte du plan ».

**Diagnostic.** « Carte » et « voisines » peuvent être compris conventionnellement, mais le cours exige normalement les quantificateurs exacts : carte finie, voisinage par segment de frontière et non par simple contact ponctuel. Je classe ce constat en **frontière**, car l’usage informel est standard dans un chapitre panoramique.

**Correction minimale proposée.**

> Toute carte **finie** du plan se colorie avec au plus quatre couleurs, deux régions partageant un segment de frontière recevant des couleurs différentes.

**D7. La conjecture de Mertens est inexploitable sans \(M\)**

> [Ligne 97](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:97>).

**Diagnostic.** « Une certaine somme arithmétique » ne définit ni la fonction ni l’énoncé réfuté.

**Correction minimale proposée.** Insérer les définitions de \(\mu\) et \(M\) données en B8 avant la borne.

**D8. Trois objets indéfinis sont empilés dans le paragraphe final**

> [Ligne 99](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:99>) — conjecture de Pólya, \(\mathrm{Li}\), « \(x\) calculable ».

**Diagnostic.** Pólya n’est pas énoncée ; \(\mathrm{Li}\) n’est pas définie ; « calculable » oscille entre « nombre calculable » au sens logique et « accessible aux calculs effectués ». \(\pi(x)\), en revanche, est bien définie en amont : je ne la réclame pas.

**Correction minimale proposée.**

> Donner la formule de B9, définir \(\mathrm{Li}\), puis remplacer « pour tout \(x\) calculable » par « sur toute la plage effectivement vérifiée ».

### Points de style, regroupés

**S1.**

> [Ligne 73](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:73>) — « une conjecture est un théorème qui s’ignore ».

La phrase est belle mais contredite par toute la section suivante : une conjecture peut être fausse.

**Proposition.**

> Une conjecture **vraie** est peut-être un théorème qui s’ignore.

**S2.**

> [Ligne 83](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:83>) — « la preuve par machine est ainsi devenue plus sûre qu’une preuve humaine ».

« Plus sûre » impose un ordre sans critère défini.

**Proposition.**

> La formalisation a déplacé et concentré la confiance : des milliers de cas vers un petit noyau logique et son implantation.

**S3.**

> [Ligne 67](</home/sfaurite/projets/cqfd/src/pages/maths/partie-vi/grandes-conjectures.mdx:67>) — « ni même de stratégie crédible ».

C’est un jugement sociologique absolu, plus fort que « aucune preuve connue ».

**Proposition.**

> Vérifiée très loin ; aucune démonstration connue, et aucune approche aujourd’hui reconnue comme proche d’aboutir.

**Passe D : 11 constats, dont 3 points de style et 1 frontière.**

---

## Passe E — auto-contrôle anti-faux-positifs

Chaque passage signalé a été relu dans son paragraphe complet et confronté aux dépendances autorisées.

Trois faux positifs tentants ont été écartés :

1. Je ne signale pas la preuve de convergence de \(\zeta(s)\) comme incomplète : la monotonie nécessaire se déduit bien de la croissance de \(\exp\), de la réciproque \(\ln\) et de la définition des puissances réelles ; comparaison et convergence monotone sont disponibles.

2. Je ne réclame pas une hypothèse séparée de cohérence de PA dans l’argument sur Goldbach : l’hypothèse même d’indécidabilité exclut le cas d’une PA incohérente, qui démontrerait l’énoncé et sa négation.

3. Je ne transforme pas systématiquement les liens encyclopédiques nommés et datés en violations du vert : lorsqu’un badge annonce clairement « cité sans preuve », nomme le théorème ou ses auteurs et donne un lien ciblé, je l’ai accepté comme troisième abri. Les constats portent uniquement sur les passages où le badge reconnaît une heuristique, où aucun renvoi n’existe, ou dont la portée dépasse expressément la citation.

Le seul constat discutable conservé est la précision du théorème des quatre couleurs ; il est explicitement marqué **frontière**.

**Passe E : 0 nouveau constat.**

---

## Boucle d’épuisement

Une seconde boucle complète A → B → C → D → E a été effectuée sur la liste consolidée, en recherchant notamment : fonctions non formées, quantificateurs libres, définitions sans bleu, badges verts sans l’un des trois abris, termes absents du glossaire et annonces numériques.

- seconde passe A : 0 nouveau constat ;
- seconde passe B : 0 nouveau constat ;
- seconde passe C : 0 nouveau constat ;
- seconde passe D : 0 nouveau constat ;
- seconde passe E : 0 nouveau constat.

La boucle s’arrête donc sur une passe complète sans découverte supplémentaire.

## Priorités

1. **Critique — contrat du cours :** corriger immédiatement les deux badges verts des lignes 41 et 45. Le produit d’Euler est actuellement présenté comme heuristique tout en étant déclaré démontré.

2. **Haute — fondation ZF :** former \(\zeta\), le produit infini, l’itération de Collatz, \(P/NP\), \(M\), \(L\) et \(\mathrm{Li}\) ; borner explicitement la formule \(\Sigma _1\).

3. **Haute — portée des résultats :** couvrir précisément les zéros de \(\zeta\), l’équivalence liée à RH, l’énoncé de Poincaré et la réfutation de Pólya.

4. **Moyenne — taxonomie :** ajouter les badges bleus des définitions et supprimer la cinquième couleur « noir ».

5. **Moyenne — précision :** restreindre Collatz à \(\mathbb N^*\), formaliser \(P/NP\), dissocier factorisation et \(P\ne NP\), préciser les cartes planes.

6. **Basse — souffle conservé :** retoucher seulement les trois formules stylistiques signalées. Aucun reséquencement ni aucune réécriture globale n’est nécessaire.