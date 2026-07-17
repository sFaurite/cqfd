# Rapport de relecture

## Passe 0 — provenance

SHA relu : `2330a69723d903d1a4b48e2871bb4980e58bb811`.

| Fichier lu intégralement | Lignes | Premier titre de section |
|---|---:|---|
| `src/pages/maths/partie-v/continuite.mdx` | 259 | « Une fonction n'est pas un dessin » |
| `src/pages/maths/partie-i/relations-fonctions.mdx` | 150 | « Relier les objets entre eux » |
| `src/pages/maths/partie-ii/complexes.mdx` | 206 | « Le scandale des “imaginaires” » |
| `src/pages/maths/partie-ii/reels-dedekind.mdx` | 395 | « Le dernier pas : combler les trous de ℚ » |
| `src/pages/maths/partie-iii/denombrables.mdx` | 170 | « Dénombrable : l'infini que l'on peut mettre en file » |
| `src/pages/maths/partie-iii/equipotence.mdx` | 154 | « Peut-on compter l'infini ? » |
| `src/pages/maths/partie-v/suites-limites.mdx` | 310 | « L'analyse commence — et elle ne coûte aucun axiome » |
| `src/pages/maths/partie-vi/axiome-du-choix.mdx` | 137 | « Le neuvième axiome » |
| `src/pages/maths/methodologie.mdx` | 54 | « Les quatre niveaux » |
| `src/pages/maths/comment-lire.mdx` | 100 | « Les encadrés “Hypothèses de départ” » |
| `src/data/maths/glossary.ts` | 99 | Aucun titre Markdown ; première rubrique interne : « Partie I : méthode axiomatique et ensembles » |

Cohérence des renvois :

- Tous les `<Prereq>` de la page relue résolvent vers les fichiers annoncés.
- Le chapitre 25 renvoie en retour au chapitre 20 pour la caractérisation séquentielle et les bornes atteintes.
- Le glossaire renvoie au chapitre 20 pour « Continuité » et « Théorème des valeurs intermédiaires ».
- Les première, deuxième et troisième dettes de choix dénombrable des chapitres 10, 11 et 20 concordent avec l’inventaire des six dettes du chapitre 25.
- La dette de la racine carrée du chapitre 9 est bien annoncée comme soldée ici.
- Aucun lien interne cassé n’a été trouvé dans le corpus.

Passe 0 : 0 incohérence de provenance.

## Passe A — trace des dépendances

1. « `donc |x²-a²|=|x-a| |x+a|` » ([ligne 31](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:31)) → La factorisation vient du corps réel, l’inégalité triangulaire est démontrée au chapitre 18, mais la multiplicativité `|uv|=|u||v|` n’est pas démontrée en amont dans le corpus. Elle est utilisée ici, puis de nouveau dans les produits. → Ajouter au début de l’encart : « Un examen des quatre combinaisons de signes donne $|uv|=|u|\,|v|$ pour tous réels $u,v$ ; nous l’emploierons désormais. »

2. « `l'ensemble des entiers ≤ x est [...] majoré par x, donc admet un plus grand élément par le bon ordre étendu à ℤ` » ([ligne 45](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:45)) → Le théorème cité au chapitre 8 exige un **majorant entier** `N∈ℤ`, pas seulement un majorant réel `x`. Le même passage saute aussi le sous-pas qui établit précisément `⌊x⌋=n−1` pour le témoin choisi. → Remplacer par : « L’ensemble $S_x:=\{z\in\mathbb Z:z\le x\}$ est non vide ; Archimède fournit aussi un entier $N>x$, donc $N$ le majore dans $\mathbb Z$. Le bon ordre étendu lui donne ainsi un plus grand élément. Pour $t=\tfrac12\min(\delta,1)$, on a $0<t<1$, donc $n-1<n-t<n$ et $\lfloor n-t\rfloor=n-1$. »

3. « `Densité des irrationnels`, puis `Discontinuité partout` » ([ligne 55](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:55)) → Trace soldée : densité de `ℚ` dans `ℝ` au chapitre 8, existence réelle et irrationalité de `√2` au même chapitre, stabilité de `ℚ` par différence, totalité de l’ordre, puis négation directe de la continuité avec `ε=1/2`. → Aucune correction mathématique.

4. « `pour toute suite x_n→a` » et « `δ=1/n` » ([lignes 71 et 91](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:71)) → Les suites doivent prendre leurs valeurs dans le domaine `D`, sans quoi `f(x_n)` peut être indéfini. De plus, les suites du cours sont indexées par `ℕ` à partir de `0` : `1/n` est donc indéfini au rang zéro. Le passage à la convergence doit enfin s’appuyer sur `1/(n+1)→0`, acquis au chapitre 18. → Écrire partout « toute suite $(x_n)\in D^{\mathbb N}$ », puis définir
   \[
   A_n=\{x\in D:|x-a|<1/(n+1),\ |f(x)-f(a)|\ge\varepsilon\}.
   \]
   Alors `|x_n-a|<1/(n+1)` et le résultat `1/n→0` conclut.

5. « `Somme et composée` » puis « `Le produit suit le même schéma` » ([lignes 101–109](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:101)) → La somme suppose un domaine commun ; la composée suppose des domaines emboîtés. Le produit invoque correctement la décomposition algébrique et la bornitude locale, mais ne donne pas les trois rayons nécessaires. → Poser `f,g:D→ℝ`, `a∈D`; pour la composée, `g:D→E` et `f:E→ℝ`. Pour le produit, prendre
   \[
   A=|f(a)|+1,\qquad B=|g(a)|+1,
   \]
   puis un rayon qui borne `|f(x)|` par `A`, un qui rende `|g(x)-g(a)|<ε/(2A)`, et un qui rende `|f(x)-f(a)|<ε/(2B)`. Leur minimum donne immédiatement l’inégalité voulue.

6. « `c'est le cas de tout point d'un intervalle non réduit à un point` » ([ligne 123](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:123)) → Le lien continuité–limite et la preuve d’unicité sont corrects ; la propriété structurelle citée sur les intervalles n’est toutefois pas démontrée. → Ajouter : « Si $b\in I$, $b\ne a$, alors pour $\eta>0$, le point $a+t(b-a)$ avec $t=\min(1/2,\eta/(2|b-a|))$ appartient à $I$, diffère de $a$ et reste à distance $<\eta$. »

7. « `Les limites se combinent exactement comme les continuités` » ([lignes 137–158](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:137)) → La trace réclame un domaine commun et, pour le quotient, le sous-domaine où `g≠0`. Le sous-pas `|g(x)|>|ℓ′|/2` utilise aussi l’inégalité triangulaire renversée sans la dérouler. → Ajouter : « Toutes les fonctions sont considérées sur le même domaine épointé. De $|\ell'|\le |g(x)|+|g(x)-\ell'|$ et $|g(x)-\ell'|<|\ell'|/2$, on tire $|g(x)|>|\ell'|/2$. »

8. « `Théorème des valeurs intermédiaires` » ([ligne 168](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:168)) → La preuve par supremum est correcte et utilise la complétude avec sa force exacte, mais l’énoncé omet `a<b` et le type `f:[a,b]→ℝ`. Dans la preuve, les conclusions de continuité doivent rester bornées à `[a,b]`. La forme générale doit distinguer les valeurs strictement intermédiaires des deux extrémités. → Écrire : « Soient $a<b$ et $f:[a,b]\to\mathbb R$ continue. » Puis « pour tout $x\in[a,b]$ ». Pour la forme générale : « Si $\gamma=f(a)$ ou $f(b)$, c’est immédiat ; sinon on applique le TVI à $f-\gamma$ ou à $\gamma-f$. »

9. « `g est continue (restriction d'un polynôme)` » ([ligne 194](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:194)) → **Frontière.** Le fait est vrai et se lit immédiatement dans la définition relative au domaine, mais aucun mot ne le déroule alors que le badge affirme les hypothèses vérifiées. → Ajouter simplement : « Le même $\delta$ convient après restriction à $\mathbb Q\cap[0,2]$. »

10. « `Toute racine n-ième existe` » ([ligne 210](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:210)) → Trace soldée après les corrections précédentes : continuité de la fonction polynomiale, TVI avec traitement séparé de l’égalité au bord, récurrence `b^n≥b`, puis stricte croissance sur `[0,∞[`. Préciser seulement les types. → Écrire « $y\in\mathbb R$, $y\ge0$, et $n\in\mathbb N^*$ ».

11. « `Une fonction continue sur [a,b] y est bornée et atteint ses bornes` » ([lignes 214–222](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:214)) → La branche affichée ne prouve d’abord que la majoration ; la minoration doit être obtenue en appliquant le même argument à `−f`. L’atteinte utilise encore `1/n` au rang zéro. Surtout, Bolzano–Weierstrass et le sens séquentiel direct ont la bonne force, mais la fabrication des deux suites demande `ACω`, non adopté à cet endroit. → Si cette preuve était conservée, écrire `1/(n+1)` et « appliquer le même argument à `−f` ». Pour respecter ZF, remplacer toutefois cette voie par la preuve sans choix proposée en passe C.

12. « `La fonction x↦f(x)-y est continue sur [x₁,x₂]` » et « `Choisissons u` » ([lignes 247–255](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:247)) → La preuve de la bijection et de la continuité de l’inverse est correcte, mais deux sous-pas sont tacites : `[x₁,x₂]⊆I` vient de la structure d’intervalle, et l’existence de `u` vient de l’ordre dense des réels. → Ajouter : « Comme $I$ est un intervalle, $[x_1,x_2]\subseteq I$. » Puis choisir explicitement
   \[
   u=\frac{g(d)+g(d^+)}2.
   \]

Passe A : 10 constats, dont 1 frontière ; les preuves de densité/discontinuité et des racines sont soldées.

## Passe B — formations ensemblistes

1. « `x↦x²` » ([ligne 41](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:41)) → La formule donne des valeurs, pas encore le graphe de la fonction. → Ajouter : « Son graphe $\{(x,y)\in\mathbb R^2:y=x\cdot x\}$ est formé par séparation ; totalité et univocité viennent de la multiplication déjà construite. »

2. « `⌊x⌋ est le plus grand entier ≤x` » ([ligne 45](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:45)) → L’ensemble `S_x` et le graphe global de la partie entière manquent. L’unicité du maximum doit légitimer la notation fonctionnelle. → Après la preuve d’existence, ajouter :
   \[
   \lfloor\cdot\rfloor:=\{(x,z)\in\mathbb R\times\mathbb Z:
   z\le x\ \text{et}\ \forall m\in\mathbb Z,\ m\le x\Rightarrow m\le z\}.
   \]
   « Séparation dans $\mathbb R\times\mathbb Z$ ; totalité ci-dessus, univocité par antisymétrie. »

3. « `Soit 1_Q, la fonction de Dirichlet` » ([ligne 49](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:49)) → Le graphe n’est pas formé et les deux branches ne sont pas vérifiées total/univoques. → Ajouter :
   \[
   \{(x,y)\in\mathbb R\times\{0,1\}:
   (x\in\mathbb Q\land y=1)\lor(x\notin\mathbb Q\land y=0)\}.
   \]
   « La totalité vient du tiers exclu, l’univocité de l’incompatibilité des deux cas. »

4. « `l'ensemble A_n=... est non vide` » ([ligne 91](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:91)) → Chaque `A_n` doit être séparé dans `D`, puis la famille passée à `ACω` doit elle-même être une fonction. → Ajouter : « $A_n$ est obtenu par séparation dans $D$. Le graphe
   \[
   \{(n,A)\in\mathbb N\times\mathcal P(D):A=A_n\}
   \]
   est formé par séparation, total et univoque par extensionnalité : c’est bien une famille dénombrable d’ensembles non vides. »

5. « `f+g`, `fg` » ([lignes 101 et 109](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:101)) → La composition possède déjà sa construction générale au chapitre 3 ; les opérations ponctuelles, elles, ne sont pas formées. → Ajouter : « Pour $f,g:D\to\mathbb R$, les graphes
   \[
   \{(x,y)\in D\times\mathbb R:y=f(x)+g(x)\},\qquad
   \{(x,y)\in D\times\mathbb R:y=f(x)g(x)\}
   \]
   sont obtenus par séparation ; totalité et univocité viennent des opérations de $\mathbb R$. »

6. « `Soit f définie sur D⊆R, et a un point tel que tout intervalle...` » ([ligne 115](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:115)) → Les types de `f`, `a`, `ℓ` et le quantificateur `η>0` manquent. La définition d’isolé doit également quantifier le rayon. → Écrire : « Soient $f:D\to\mathbb R$, $D\subseteq\mathbb R$, et $a,\ell\in\mathbb R$. Supposons que, pour tout $\eta>0$, il existe $x\in D\setminus\{a\}$ tel que $|x-a|<\eta$. » Pour isolé : « il existe $\eta>0$ tel que… »

7. « `1/g` », puis les ensembles de valeurs à droite et à gauche de `d` ([lignes 152 et 251](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:152)) → Le quotient est une application partielle tant que les zéros de `g` n’ont pas été retirés. Les ensembles utilisés pour `g(d⁺)` et `g(d⁻)` doivent être logés dans un ambiant. → Définir
   \[
   D_g:=\{x\in D:g(x)\ne0\}
   \]
   par séparation, puis le graphe de `f/g` dans `D_g×ℝ`. Pour la réciproque, poser `J_d^+:={y∈J:y>d}` et former `g[J_d^+]⊆I` par l’image directe déjà construite au chapitre 3 ; symétriquement à gauche.

Aucun remplacement n’est nécessaire : `ℝ`, `ℤ`, `D`, `P(D)`, `D×ℝ`, `I` et `J` fournissent tous les ambiants requis.

Passe B : 7 constats.

## Passe C — contrat des badges

1. « `<Badge niveau="demontre">Discontinuité prouvée...` » ([ligne 45](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:45)) → Le badge vert couvre actuellement une preuve qui n’établit ni l’application correcte du bon ordre ni le calcul exact du plancher au point témoin. Il n’est donc dans aucun des trois abris. → Conserver le vert uniquement après l’ajout des deux sous-preuves et du graphe proposés en A2/B2.

2. « `<Badge niveau="demontre">Le sens direct est un théorème de ZF pur ; le sens réciproque exige le choix dénombrable` » ([ligne 73](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:73)) → **Violation majeure du contrat vert.** Le badge porte sur le biconditionnel affiché, alors qu’une moitié est explicitement indécidable dans ZF et porte rouge trois mots plus bas. Un vert ne peut couvrir une conjonction dont une moitié n’est pas démontrée dans le cadre. → Mettre le résultat global en rouge :
   « Sens direct démontré dans ZF ; sens réciproque indécidable dans ZF et démontré sous `ACω`. »
   Ajouter un badge vert à la fin de l’encart du sens direct.

3. « `Preuve ε-δ directe, calquée sur la somme` » ([ligne 109](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:109)) → Le produit n’est pas une simple copie de la somme : il réclame une bornitude locale et trois rayons. Le modèle nommé ne déroule pas encore ce mécanisme. Par ricochet, la branche produit du badge vert des opérations sur les limites n’a pas encore de modèle complet. → Dérouler les trois rayons proposés en A5 ; le badge des limites pourra alors légitimement nommer cette preuve comme modèle de même nature.

4. « `<Badge niveau="demontre">Démontré dans ZF+ACω</Badge>` » ([ligne 222](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:222)) → **Violation majeure du contrat vert.** `ACω` n’est pas un axiome adopté au chapitre 20. Signaler une dette ne transforme pas une démonstration sous un axiome futur en démonstration à partir du cadre courant. Le chapitre 25 confirme que l’énoncé est un théorème de ZF, mais que la preuve affichée ne l’est pas. → Remplacer l’encart par une preuve ZF ciblée :

   « Posons
   \[
   E:=\{x\in[a,b]:f\text{ est bornée sur }[a,x]\}.
   \]
   La continuité en $a$, avec l’exigence $1$, rend $E$ non vide. Soit $c=\sup E$. Si $c<b$, la continuité borne $f$ dans un voisinage de $c$ ; un point de $E$ assez proche de $c$ permet alors de prolonger cette borne au-delà de $c$, contradiction. Ainsi $c=b$, et le même raccord au voisinage de $b$ borne $f$ sur tout $[a,b]$. Appliqué à $-f$, l’argument donne aussi une minoration.

   Soit maintenant $M=\sup f[[a,b]]$. Si $M$ n’était pas atteint, la fonction
   \[
   h(x)=\frac1{M-f(x)}
   \]
   serait continue sur $[a,b]$, donc bornée, disons par $K$. Archimède fournit $n\ge1$ avec $n>K$ ; puisque $M-1/n$ ne majore pas l’image, il existe $x$ avec $f(x)>M-1/n$, donc $h(x)>n>K$, contradiction. Le maximum est atteint ; appliquer le même raisonnement à $-f$ donne le minimum. »

   Cette correction conserve le vert, élimine les deux choix dénombrables et solde effectivement l’énoncé dans ZF.

Toutes les définitions de la page portent bien le bleu. Aucun jaune n’est mal employé. Le rouge du sens séquentiel réciproque est cohérent avec le chapitre 25 et sa référence méta-théorique.

Passe C : 4 constats, dont 2 violations majeures du contrat vert.

## Passe D — vocabulaire et cohérence

1. « `la raison profonde pour laquelle [le TVI] vit dans ℝ et nulle part ailleurs` » ([ligne 17](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:17)) → L’affirmation est trop forte : la page démontre l’échec sur `ℚ`, pas l’exclusivité absolue de `ℝ`. → Remplacer par : « et la raison profonde pour laquelle il réussit dans $\mathbb R$ mais échoue dans $\mathbb Q$. »

2. « `tout polynôme est continu` » ([ligne 109](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:109)) → Le glossaire insiste qu’un polynôme est un objet de coefficients, pas une fonction. Ici, c’est la **fonction polynomiale associée** qui est continue. La « récurrence sur le nombre de monômes » n’est pas la formulation uniforme. → Écrire : « Toute fonction polynomiale $x\mapsto\sum_{k=0}^n a_kx^k$ est continue : les puissances le sont par récurrence, puis une somme finie de fonctions continues l’est. »

3. « `intervalle` », « `strictement monotone` », « `extrémité droite` » ([lignes 230–251](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:230)) → Le mot « intervalle » est employé longtemps avant sa définition générale ; « strictement croissante/décroissante » et « extrémité » ne sont définis ni dans les dépendances ni dans le glossaire. → Sans reséquencer, ajouter à la première notation :
   « Pour $a<b$, $]a,b[:=\{x\in\mathbb R:a<x<b\}$ et $[a,b]:=\{x\in\mathbb R:a\le x\le b\}$. »
   Puis, ligne 230 : « Strictement croissante signifie $x<x'\Rightarrow f(x)<f(x')$ ; strictement décroissante, l’inégalité inverse. » Enfin : « $d$ est l’extrémité droite de $J$ lorsqu’aucun $y\in J$ ne vérifie $y>d$ », et symétriquement à gauche.

4. « `J:=f(I)` », `g(J)=I` ([lignes 236 et 251](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:236)) → Le chapitre 3 fixe les crochets `f[X]` pour l’image directe, précisément afin de distinguer image d’un ensemble et évaluation en un point. → Remplacer uniformément par `J:=f[I]`, `g[J]=I`, `M=\sup f[[a,b]]`.

Comptes et annonces vérifiés :

- « troisième dette » : exact ;
- règlement au chapitre 25 : exact ;
- racine du module du chapitre 9 : dette bien soldée ici ;
- usage futur par Rolle : cohérent ;
- aucun compte « servira n fois » erroné sur la page.

Passe D : 4 constats.

## Passe E — anti-faux-positifs

Chaque passage signalé a été relu dans son paragraphe complet et confronté aux dépendances :

- La justification tardive n’existe pas pour le majorant entier de la partie entière, les graphes, les domaines des suites ou les trois rayons du produit.
- La référence interne au chapitre 25 confirme, au lieu de les lever, les deux défauts de portée des badges verts.
- Aucun remplacement n’est requis : séparation dans les ambiants déjà disponibles suffit partout.
- L’affirmation « restriction d’un polynôme » est maintenue comme **frontière**, car le même `δ` fournit effectivement une vérification d’une ligne.
- Je n’ai pas retenu comme défaut l’absence de répétition des preuves de somme et produit pour les limites, dès lors que le modèle du produit sur la continuité aura été complété : il sera alors de même nature et explicitement nommé.
- Je n’ai pas retenu les métaphores, le rythme ni les encarts comme défauts : ils relèvent du souffle contractuel du texte.

Passe E : 0 constat nouveau ; 1 constat antérieur explicitement classé « frontière ».

## Deuxième boucle A–E

Une nouvelle lecture complète, après consolidation des propositions minimales, n’a produit aucun constat supplémentaire :

- passe A : 0 nouveau ;
- passe B : 0 nouveau ;
- passe C : 0 nouveau ;
- passe D : 0 nouveau ;
- passe E : 0 nouveau.

## Points de style

Aucun point de style autonome à corriger. Le ton, les images du crayon, de la rivière et du climax n’entravent pas la rigueur. Seul « nulle part ailleurs » a été relevé, non pour son emphase, mais parce qu’il dépasse mathématiquement ce qui est démontré.

## Priorités

1. **Urgence absolue — contrat vert** : corriger le badge vert du biconditionnel séquentiel et remplacer la preuve des bornes atteintes par la voie ZF.
2. **Urgence mathématique** : réparer la construction de la partie entière ; supprimer les deux divisions par zéro `1/n` au rang zéro ; typer les domaines des suites, opérations et théorèmes.
3. **Urgence ensembliste** : former les graphes de `x²`, de la partie entière, de Dirichlet, des opérations ponctuelles et la famille `(A_n)`.
4. **Complétude des preuves** : dérouler la multiplicativité de la valeur absolue, les trois rayons du produit, `a<b` dans le TVI et les deux sous-pas du théorème de la bijection.
5. **Cohérence éditoriale** : employer « fonction polynomiale », définir croissance stricte et extrémités, et restaurer la notation d’image directe `f[I]`.