# Rapport de relecture

## Passe 0 — provenance

SHA relu : `2330a69723d903d1a4b48e2871bb4980e58bb811`.

Aucun accès au web, à l’historique Git ni à une version antérieure.

| Fichier lu | Lignes | Premier titre de section |
|---|---:|---|
| [suites-limites.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:1) | 310 | « L’analyse commence — et elle ne coûte aucun axiome » |
| [reels-dedekind.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-ii/reels-dedekind.mdx:1) | 395 | « Le dernier pas : combler les trous de ℚ » |
| [relations-fonctions.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-i/relations-fonctions.mdx:1) | 150 | « Relier les objets entre eux » |
| [arithmetique.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/arithmetique.mdx:1) | 219 | « Le plus vieux chapitre, et le plus vivant » |
| [rationnels.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-ii/rationnels.mdx:1) | 215 | « La division en attente » |
| [groupes.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iv/groupes.mdx:1) | 257 | « L’algèbre, ou l’art de ne démontrer qu’une fois » |
| [arithmetique-de-n.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-ii/arithmetique-de-n.mdx:1) | 255 | « Qu’est-ce que 2 + 2 ? » |
| [methodologie.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/methodologie.mdx:1) | 54 | « Les quatre niveaux » |
| [comment-lire.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/comment-lire.mdx:1) | 100 | « Les encadrés “Hypothèses de départ” » |
| [glossary.ts](/home/sfaurite/projets/cqfd/src/data/maths/glossary.ts:1) | 99 | Aucun titre de section |

Cohérence des renvois :

- Tous les `<Prereq>` du chapitre désignent des fichiers existants.
- Fonction, valeur absolue sur ℤ, archimédianité, parité, borne supérieure, construction et irrationalité de $\sqrt2$, densité, additivité finie et récursion sont bien présents dans les pages indiquées.
- En sens retour, les chapitres sur les fonctions, ℚ et ℝ annoncent effectivement leur emploi en analyse ; les entrées « Limite », « Convergence monotone » et « Bolzano–Weierstrass » du glossaire pointent vers la page relue et correspondent à son contenu.
- Aucun renvoi `<Prereq>` incohérent : la passe 0 est franchie.

Passe 0 : 0 incohérence bloquante.

---

## Passe A — trace des dépendances

La trace a porté sur les preuves suivantes : propriétés de la valeur absolue ; archimédianité de ℝ ; $1/n\to0$ ; divergence de $(-1)^n$ ; inégalité triangulaire ; unicité et bornitude ; somme, produit et quotient ; gendarmes et passage des inégalités ; convergence monotone ; suite de Héron ; suites adjacentes ; Bolzano–Weierstrass.

### Constats

A1. « Choisissons un $n\ge N$ pair » puis « un $n\ge N$ impair » ([lignes 92–94](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:92)) → la parité tranche chaque entier, mais le texte ne produit pas les deux indices ; « $N$ n’étant pas le dernier entier » ne garantit pas à lui seul l’imparité. → Proposition minimale :

> Parmi $N$ et $N+1$, l’un est pair et l’autre impair — c’est exactement l’hérédité du lemme de parité. Les deux sont $\geq N$ : appliquons l’inégalité de convergence à chacun.

A2. « $M=\max(|u_0|,\dots,|u_{N-1}|,|\ell|+1)$ » ([ligne 140](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:140)) → si le rang fourni est $N=0$, la liste $u_0,\dots,u_{N-1}$ n’a pas le sens écrit ; la récurrence donnant le maximum est seulement annoncée. → Proposition minimale :

> Quitte à remplacer $N$ par $\max(N,1)$, supposons $N\geq1$. Posons $M_0:=|\ell|+1$, puis $M_{k+1}:=\max(M_k,|u_k|)$ pour $k<N$ ; l’ordre total fournit chaque maximum, et la récurrence donne que $M_N$ majore tous les termes.

A3. « $|a_nb_n|\le M|b_n|$ » ([ligne 172](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:172)) → la preuve invoque tacitement $|xy|=|x||y|$, propriété absente de la liste démontrée ligne 42. → Proposition minimale, à ajouter aux propriétés de $|\cdot|$ :

> Enfin $|xy|=|x|\,|y|$ : les quatre combinaisons de signes ramènent toutes les deux expressions au même produit positif.

A4. « $\dfrac{u_n}{v_n}=u_n\cdot\dfrac1{v_n}$ » avec pour seule hypothèse $\ell'\neq0$ ([lignes 180–184](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:180)) → $\ell'\neq0$ garantit seulement $v_n\neq0$ à partir d’un certain rang ; le quotient n’est pas une suite $\mathbb N\to\mathbb R$ si un terme initial $v_n$ est nul. → Proposition minimale :

> Si, de plus, $v_n\neq0$ pour tout $n$ et $\ell'\neq0$, alors $\dfrac{u_n}{v_n}\to\dfrac{\ell}{\ell'}$. Plus généralement, si $v_n$ n’est non nul qu’à partir d’un rang, le même énoncé vaut pour la suite quotient définie sur cette queue, les premiers termes pouvant être fixés arbitrairement.

A5. **Frontière.** « Par croissance, pour tout $n\ge n_0$ : $u_n\ge u_{n_0}$ » ([ligne 226](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:226)) → la définition donnée ligne 220 ne porte que sur deux rangs successifs. L’extension à tous $n\ge n_0$ demande la transitivité et une récurrence. → Proposition minimale :

> Si $n\geq n_0$, écrivons $n=n_0+k$. Une récurrence sur $k$, à partir de $u_{m+1}\geq u_m$ et de la transitivité, donne $u_n\geq u_{n_0}$.

A6. **Frontière.** « Par symétrie — appliquez le théorème à $(-u_n)$ — […] vers $\inf\{u_n\}$ » ([ligne 241](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:241)) → l’argument donne immédiatement la convergence, mais l’identification de la limite à l’infimum reste tacite. → Proposition minimale :

> Si $(u_n)$ décroît et est minorée, $(-u_n)$ croît et est majorée ; elle tend vers $s=\sup\{-u_n\}$. Donc $u_n\to-s$, et l’inversion de l’ordre montre directement que $-s$ est le plus grand minorant des $u_n$.

A7. « deux positifs de même carré sont égaux (chapitre 9) » ([ligne 267](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:267)) → ce fait n’est porté par aucun `<Prereq>` du corpus ; la référence nue au chapitre 9 ne permet pas d’en vérifier la force. Aucun outil nouveau n’est nécessaire. → Proposition minimale :

> Deux réels positifs de même carré sont égaux : $a^2=b^2$ donne $(a-b)(a+b)=0$ ; or $a+b>0$, donc l’intégrité du corps $\mathbb R$ force $a=b$.

A8. « tout minorant rationnel $m$ vérifie $m\le\sqrt2$ » ([ligne 269](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:269)) → l’affirmation ne découle pas du seul fait que chaque $x_n>\sqrt2$ ; elle utilise la convergence réelle $x_n\to\sqrt2$ et le passage à la limite. → Proposition minimale :

> Si $m\in\mathbb Q$ minore tous les $x_n$, alors $x_n\geq m$ pour tout $n$ ; puisque $x_n\to\sqrt2$ dans $\mathbb R$, le passage à la limite dans les inégalités donne $\sqrt2\geq m$.

A9. **Frontière.** La preuve des suites adjacentes passe directement de « $v_n-u_n\ge0$ » à la convergence des deux suites ([ligne 281](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:281)) → trois sous-pas restent tacites : décroissance de la différence, minoration de $v_n$, unicité de la limite de la différence. → Proposition minimale :

> La différence décroît car $v_{n+1}\leq v_n$ et $u_{n+1}\geq u_n$. De plus $v_n\geq u_n\geq u_0$, donc $(v_n)$ est minorée. Enfin $v_n-u_n$ tend à la fois vers $0$ et vers $\ell'-\ell$ ; l’unicité de la limite donne $\ell'-\ell=0$.

A10. « si les deux n’en portaient qu’un nombre fini, leur réunion […] aussi, par l’additivité des cardinaux finis » ([ligne 298](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:298)) → le lemme cité dans `groupes.mdx` exige des ensembles disjoints, tandis que les deux moitiés fermées se recouvrent au milieu. La conclusion est vraie, mais la force exacte du lemme n’est pas respectée. → Proposition minimale :

> Si les ensembles d’indices $E_g$ et $E_d$ étaient finis, $E_d\setminus E_g$ le serait comme partie d’un fini ; l’union disjointe $E_g\cup(E_d\setminus E_g)=E_g\cup E_d$ serait alors finie par le lemme d’additivité.

A11. « $n_{k+1}>n_k$ […] possible : $I_{k+1}$ contient une infinité d’indices » ([ligne 302](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:302)) → il manque le sous-lemme « une partie infinie de $\mathbb N$ est non bornée ». → Proposition minimale :

> L’ensemble de ces indices est non borné : s’il ne contenait aucun entier supérieur à $n_k$, il serait inclus dans l’ensemble fini $\{0,\dots,n_k\}$, donc serait fini — contradiction.

A12. La preuve commence par « Soit $u_n\in[a,b]$ pour tout $n$ » ([ligne 296](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:296)) alors que le théorème suppose seulement la suite bornée → la réduction manque. → Proposition minimale :

> La suite étant bornée, choisissons $M\geq0$ tel que $|u_n|\leq M$ pour tout $n$ ; alors $u_n\in[-M,M]$. Posons $a:=-M$ et $b:=M$.

A13. « $2^k\geq k+1$ (récurrence immédiate, déjà servie au chapitre 12), donc […] les gendarmes concluent » ([ligne 304](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:304)) → le chapitre 12 n’appartient pas aux prérequis déclarés et la chaîne jusqu’à la limite est condensée. → Proposition minimale :

> On a $2^0=1$ ; et $2^k\geq k+1$ entraîne $2^{k+1}\geq2(k+1)\geq k+2$. Par ailleurs $\frac1{k+1}\to0$ est la suite du §2 décalée d’un rang ; la règle du produit donne $\frac{b-a}{k+1}\to0$, puis les gendarmes concluent.

Passe A : 13 constats, dont 3 signalés « frontière ».

---

## Passe B — formations ensemblistes

B1. « posons $|x|:=x$ si […] » ([ligne 42](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:42)) → l’opération est donnée par cas mais son graphe n’est pas formé. → Proposition minimale :

> Son graphe est  
> $$\{(x,y)\in\mathbb R^2:(x\geq0\land y=x)\ \lor\ (x<0\land y=-x)\},$$  
> formé par séparation dans $\mathbb R^2$ ; la totalité de l’ordre donne la totalité, et les deux cas exclusifs donnent l’univocité.

B2. « $\forall\,\varepsilon>0,\exists N\in\mathbb N,\forall n\ge N$ » ([ligne 46](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:46)) et « $\exists M,\forall n$ » ([ligne 220](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:220)) → les quantificateurs ne sont pas tous bornés explicitement. → Proposition minimale :

> $$\forall\varepsilon\in\mathbb R,\ \varepsilon>0\Rightarrow
> \exists N\in\mathbb N,\ \forall n\in\mathbb N,\ n\geq N\Rightarrow |u_n-\ell|<\varepsilon.$$

Et, ligne 220 :

> $$\exists M\in\mathbb R,\ \forall n\in\mathbb N,\ u_n\leq M.$$

B3. « la suite $u_n=1/n$ pour $n\ge1$ » ([ligne 61](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:61)) et « la suite $(-1)^n/n$ » ([ligne 210](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:210)) → une suite a été définie comme fonction sur tout $\mathbb N$, mais ces expressions ne valent pas en $0$. → Proposition minimale :

> Posons $u_0:=0$ et $u_n:=1/n$ pour $n\geq1$.

Et pour l’application :

> Posons $w_0:=0$ et $w_n:=(-1)^n/n$ pour $n\geq1$ ; modifier un nombre fini de termes ne change pas la vérification $\varepsilon$–$N$.

B4. Les sommes, produits, différences, décalages et multiplications scalaires de suites sont manipulés comme des suites ([lignes 148–182](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:148)) sans formation de leurs graphes. → Proposition minimale, en tête du §4 :

> Mot de charpente : si $u,v:\mathbb N\to\mathbb R$ et $c\in\mathbb R$, les graphes de $n\mapsto u_n+v_n$, $n\mapsto u_nv_n$, $n\mapsto u_n-v_n$ et $n\mapsto cu_n$ se forment par séparation dans $\mathbb N\times\mathbb R$ ; les opérations de $\mathbb R$ donnent totalité et univocité.

B5. « $S=\{u_n:n\in\mathbb N\}$ » ([ligne 222](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:222)) et « $\{x_n:n\ge1\}$ » ([ligne 269](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:269)) → les images ne sont pas formées alors qu’un ambiant est disponible ; aucun remplacement n’est requis. → Proposition minimale :

> $$S:=\{y\in\mathbb R:\exists n\in\mathbb N,\ y=u_n\},$$  
> par séparation dans $\mathbb R$.

Et :

> $$X:=\{y\in\mathbb Q:\exists n\in\mathbb N,\ n\geq1\ \text{et}\ y=x_n\},$$  
> par séparation dans $\mathbb Q$.

B6. « Définissons, par récurrence » la suite de Héron ([lignes 245–253](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:245)) → le pas $x\mapsto\frac12(x+2/x)$ est partiel en $0$ ; la positivité ultérieure ne peut pas rétroactivement en faire la fonction totale exigée par le théorème de récursion. → Proposition minimale :

> Sur $\mathbb Q_{>0}:=\{q\in\mathbb Q:q>0\}$, posons  
> $$h(x):=\frac12\left(x+\frac2x\right).$$  
> Son graphe se forme par séparation dans $\mathbb Q_{>0}^2$, et la règle des signes montre que $h(x)>0$ : c’est donc une fonction $\mathbb Q_{>0}\to\mathbb Q_{>0}$. Le théorème de récursion, avec germe $1$, fournit alors l’unique suite annoncée.

B7. « On itère : $I_k$ […] » ([ligne 298](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:298)) → ni les intervalles, ni leurs ensembles d’indices, ni la fonction de passage à la moitié suivante ne sont formés. → Proposition minimale :

> Écrivons $[a,b]:=\{x\in\mathbb R:a\leq x\leq b\}$, par séparation dans $\mathbb R$. Pour un intervalle $I$, l’ensemble d’indices $E_I:=\{n\in\mathbb N:u_n\in I\}$ se forme par séparation dans $\mathbb N$. Sur l’ensemble des couples $(a,b)\in\mathbb R^2$ avec $a\leq b$, la règle « moitié gauche si son ensemble d’indices est infini, moitié droite sinon » définit un graphe total et univoque par séparation ; le théorème de récursion forme alors la suite $(I_k)$.

B8. « de proche en proche $n_{k+1}>n_k$ […] c’est le théorème de récursion » ([ligne 302](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:302)) → le pas dépend de $k$ et n’est pas donné comme fonction totale ; le minimum convenable n’est pas formé. → Proposition minimale :

> Posons $n_0:=0$. Pour $(k,n)$, soit $C_{k,n}:=\{j\in\mathbb N:j>n\ \text{et}\ u_j\in I_{k+1}\}$, formé par séparation. Lorsqu’il est non vide, son plus petit élément est unique ; complétons la règle par la valeur $0$ lorsqu’il est vide. Le pas ainsi obtenu est une fonction totale sur $\mathbb N^2$ ; la récursion sur les couples forme $(k,n_k)$, et le sous-lemme d’infinitude montre que le cas de secours n’est jamais rencontré.

Passe B : 8 constats.

---

## Passe C — contrat des badges

C1. « posons $|x|:=\dots$ […] `<Badge niveau="demontre">Définition…` » ([ligne 42](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:42)) → violation de taxonomie : la définition est couverte par un badge vert. De plus, « propriétés par disjonction de cas » ne déroule pas les cas et ne nomme pas un modèle déroulé de même nature. → Correction minimale : badge bleu immédiatement après la définition et son graphe ; puis cas effectivement déroulés, suivis d’un badge vert limité aux propriétés.

C2. « Démontré par l’absurde avec $\varepsilon=\tfrac12$ » ([ligne 104](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:104)) → tant que les deux indices pair et impair ne sont pas produits, la preuve n’est pas entièrement déroulée. → Insérer A1 avant de conserver le vert.

C3. « Convergente $\Rightarrow$ bornée » ([ligne 142](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:142)) → le cas $N=0$ et la construction du maximum ne sont pas soldés. → Insérer A2 avant de conserver le vert.

C4. « Démontré rigoureusement, quotient inclus » ([ligne 184](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:184)) → le badge couvre un quotient qui n’est pas toujours une suite et une preuve utilisant une propriété non démontrée de la valeur absolue. C’est une violation du contrat vert. → Insérer A3 et A4, puis restreindre explicitement le badge aux suites dont le dénominateur est partout non nul.

C5. « Démontré via la borne supérieure » ([ligne 236](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:236)) → la preuve ZF n’est complète qu’après formation de l’image $S$ et justification du passage de la croissance successive à tous les rangs. → Insérer A5 et B5 avant de maintenir le vert.

C6. « Contre-exemple rigoureux » ([ligne 275](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:275)) → la suite est invoquée par une récursion dont le pas n’est pas une fonction totale ; le badge vert porte donc actuellement sur un objet non formé. C’est la violation la plus grave avec celle de Bolzano–Weierstrass. → Insérer B6, A7 et A8 avant de maintenir le vert.

C7. « Démontré par dichotomie (esquisse détaillée ci-dessous) » puis « Preuve complète » ([lignes 291 et 306](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:291)) → une « esquisse », même détaillée, n’est aucun des trois abris du badge vert ; la seconde infobulle affirme en outre une complétude contredite par les formations et sous-lemmes manquants. → Après A10–A13 et B7–B8, remplacer la première infobulle par :

> Preuve déroulée ci-dessous par dichotomie déterministe ; chaque suite auxiliaire est formée par récursion.

Passe C : 7 constats, tous prioritaires car ils touchent le contrat du badge vert.

---

## Passe D — vocabulaire et cohérence

D1. « toute suite convergente est bornée » puis « $(a_n)$ est bornée ($|a_n|\le M$) » ([lignes 140 et 172](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:140)) → « suite bornée » n’est jamais défini avec ses quantificateurs. → Proposition minimale, avant le théorème :

> Une suite réelle $(u_n)$ est **bornée** s’il existe $M\in\mathbb R$, $M\geq0$, tel que $\forall n\in\mathbb N,\ |u_n|\leq M$.

D2. « admet une sous-suite convergente » ([ligne 289](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:289)) → « sous-suite » n’est défini ni dans les prérequis ni dans le glossaire amont ; les entrées du glossaire pointant vers cette page ne comptent pas. → Proposition minimale :

> Une **sous-suite** de $(u_n)$ est une suite $(u_{n_k})$ où $k\mapsto n_k$ est une fonction strictement croissante $\mathbb N\to\mathbb N$ ; elle est la composée de cette fonction avec $u$.

D3. « $I_0=[a,b]$ contient $u_n$ pour une infinité d’indices » ([lignes 296–298](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:296)) → ni la notation d’intervalle ni « contient une infinité d’indices » ne sont explicités dans le vocabulaire disponible. → Proposition minimale :

> Ici $[a,b]:=\{x\in\mathbb R:a\leq x\leq b\}$. Dire que $I$ contient une infinité de termes signifie précisément que $\{n\in\mathbb N:u_n\in I\}$ n’est pas fini.

Contrôles sans constat :

- « servira trois fois » est exact : Héron, suites adjacentes, Bolzano–Weierstrass.
- Les titres et l’annonce du chapitre correspondent au contenu.
- La notation $\lim u_n$ n’est employée comme objet qu’après l’unicité.
- « adjacentes », « croissante » et « majorée » sont définis sur place ou en amont.

Passe D : 3 constats.

---

## Passe E — auto-contrôle anti-faux-positifs

Tous les passages complets ont été relus après établissement de la liste.

- Les constats A5, A6 et A9 sont maintenus avec la mention « frontière » : les arguments sont réparables avec les outils disponibles, mais leurs sous-pas ne sont pas écrits.
- A10 ne réclame aucun nouveau lemme : le lemme « toute partie d’un fini est finie » et l’additivité disjointe déjà disponibles suffisent.
- A7 ne réclame pas la lecture d’un chapitre supplémentaire : l’intégrité du corps ordonné suffit.
- La sélection déterministe de Bolzano–Weierstrass ne requiert effectivement aucun axiome du choix, une fois les fonctions auxiliaires formées.
- Le compte « trois fois » est confirmé.
- Aucun constat supplémentaire n’est apparu.

Passe E : 0 nouveau constat.

---

## Points de style, regroupés à part

S1. « multiplier […] par le positif $\frac1{nN}$ **renverse** la comparaison » ([ligne 67](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:67)) → un facteur positif conserve la comparaison. Remplacer « renverse » par « conserve ».

S2. « inégalité triangulaire, ci-dessous » ([ligne 140](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:140)) → elle se trouve lignes 110–115. Remplacer par « ci-dessus ».

---

## Boucle de contrôle

Une seconde boucle complète A → B → C → D → E, appliquée au corpus puis à la liste des constats afin d’éliminer doublons et demandes d’outils trop forts, n’a produit aucun constat supplémentaire.

Boucle 2 : A 0 nouveau ; B 0 ; C 0 ; D 0 ; E 0.

## Priorités

1. **Priorité absolue — contrat vert :** C1, C4, C6, C7. La définition de $|\cdot|$ est mal taxonomisée ; le quotient, Héron et Bolzano–Weierstrass portent des badges verts sans preuve ZF complète.
2. **Charpente ensembliste :** B5–B8, surtout le pas partiel de Héron et les deux récursions de Bolzano–Weierstrass.
3. **Force exacte des preuves :** A4, A7, A8, A10–A13.
4. **Définitions locales :** D1–D3.
5. **Micro-corrections :** A1–A3 et les deux points de style.

Bilan : 31 constats de fond — A 13, B 8, C 7, D 3 — plus 2 corrections de style.