# Rapport de relecture

## Passe 0 — provenance

SHA relu : `2330a69723d903d1a4b48e2871bb4980e58bb811`.

Fichiers lus, et seulement ceux-ci :

1. [exponentielle.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:17) — 253 lignes — première section : « La définition qui contient tout ».
2. [complexes.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-ii/complexes.mdx:16) — 206 lignes — « Le scandale des “imaginaires” ».
3. [reels-dedekind.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-ii/reels-dedekind.mdx:14) — 395 lignes — « Le dernier pas : combler les trous de ℚ ».
4. [diagonale-cantor.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-iii/diagonale-cantor.mdx:17) — 163 lignes — « Tout serait-il dénombrable ? ».
5. [suites-limites.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/suites-limites.mdx:16) — 310 lignes — « L’analyse commence — et elle ne coûte aucun axiome ».
6. [series.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/series.mdx:15) — 247 lignes — « Sommer une infinité de termes sans rien inventer ».
7. [continuite.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:15) — 259 lignes — « Une fonction n’est pas un dessin ».
8. [derivation.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:15) — 234 lignes — « La pente d’un instant ».
9. [methodologie.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/methodologie.mdx:17) — 54 lignes — « Les quatre niveaux ».
10. [comment-lire.mdx](/home/sfaurite/projets/cqfd/src/pages/maths/comment-lire.mdx:25) — 100 lignes — « Les encadrés “Hypothèses de départ” ».
11. [glossary.ts](/home/sfaurite/projets/cqfd/src/data/maths/glossary.ts:12) — 99 lignes — aucun titre Markdown ; premier séparateur : « Partie I : méthode axiomatique et ensembles ».

Les sept routes `<Prereq>` locales de la page résolvent toutes vers les fichiers annoncés. Les renvois inverses sont cohérents : le chapitre des complexes annonce la construction ultérieure de cos, sin et π ; les chapitres de continuité et dérivation annoncent leur usage au chapitre 23 ; les entrées « Exponentielle » et « Formule d’Euler » du glossaire renvoient vers cette page. Les numéros de chapitres — 8, 9, 12, 18, 19, 20, 21 et 23 — concordent. Aucun lien externe n’a été ouvert.

**Passe 0 : 0 constat de cohérence bloquant. L’analyse peut avoir lieu.**

---

## Passe A — trace des dépendances

### Registre exhaustif des preuves

- Lignes 37 : la triangulaire complexe invoque les règles du conjugué et la multiplicativité de \(N\), démontrées au chapitre 9, puis l’existence et l’unicité de la racine carrée et la stricte croissance du carré positif, démontrées au chapitre 20. Trace soldée.
- Ligne 39 : l’équivalence coordonnée invoque la triangulaire précédente, \(|i|=1\), la multiplicativité du module, les gendarmes réels et les opérations sur les limites. Trace soldée.
- Ligne 41 : le « transport intégral » est le constat 1 ci-dessous.
- Lignes 45–58 : convergence absolue de \(\exp\) — comparaison réelle des coordonnées, convergence absolue réelle, Archimède, série géométrique et convergence monotone. Trace soldée.
- Ligne 60 : \(\exp(0)=1\) et \(\exp(1)=e\) viennent directement des sommes partielles et de la définition de \(e\). Trace soldée.
- Lignes 66–78 : binôme — récurrence, distributivité, identité de Pascal et réindexation finie. Trace soldée pour l’usage dans \(\mathbb C\).
- Lignes 88–108 : Mertens et équation fonctionnelle — triangulaire finie, queues de séries absolument convergentes, produit de limites complexes, binôme. Dépend du transport incomplet de la ligne 41.
- Ligne 111 : non-annulation et positivité — équation fonctionnelle, \(\exp(0)=1\), ordre de \(\mathbb R\), passage à la limite dans les inégalités. Trace soldée sous réserve de l’équation fonctionnelle.
- Lignes 117–136 : continuité et dérivabilité — triangulaire, comparaison des séries et opérations sur les limites ; sous-pas manquant au constat 2.
- Ligne 138 : bijection — positivité, croissance par le signe de la dérivée, Archimède et TVI ; mauvaise force du théorème invoqué au constat 3.
- Lignes 141–145 : logarithme — théorème de la bijection et dérivation de la réciproque, avec leurs hypothèses exactes satisfaites. Trace soldée.
- Ligne 148 : puissances réelles — équation fonctionnelle, logarithme et unicité des racines ; l’extension aux rationnels n’est pas établie, constat 4.
- Ligne 156 : convergence des séries de cos et sin — même domination factorielle que pour \(\exp\). Le modèle est bien de même nature ; problème de badge seulement.
- Ligne 158 : sous-suite — récurrence \(n_k\geq k\) et définition \(\varepsilon\)-\(N\). Trace soldée.
- Lignes 160–171 : formule d’Euler — sous-suite des sommes partielles, puissances de \(i\), passage coordonnée par coordonnée. Trace soldée sous réserve de la formation des fonctions et de la notation \(e^z\).
- Lignes 173–186 : cercle unité — continuité de la conjugaison, équation fonctionnelle, \(z\bar z=|z|^2\). Sous-fait non déroulé au constat 5.
- Lignes 194–205 : \(\cos 2<0\) — décroissance des \(u_n\), condition nécessaire \(u_n\to0\), sous-suite des sommes partielles par paires et passage à la limite dans les inégalités. Trace soldée.
- Ligne 209 : existence d’un zéro — continuité de cos, valeurs aux extrémités et TVI. Une identité est tacite : constat-frontière 6.
- Ligne 212 : plus petit zéro — séparation de \(Z\), borne inférieure, continuité et caractérisation du plus grand minorant. L’argument logique lui-même est correct.
- Ligne 219 : calculabilité de π — réclame un contrôle général des restes alternés et une dichotomie quantitative ; constat 7.
- Ligne 224 : signe de sin — dérivation complexe, séparation des coordonnées, positivité de cos, croissance par le TAF. Deux sous-pas et une dette de force manquent : constats 3 et 8.
- Lignes 229–241 : identité d’Euler — formule d’Euler, définition de π, signe de sin, équation fonctionnelle et \(i^2=-1\). Elle hérite des dettes précédentes.
- Ligne 250 : périodicité, surjectivité circulaire et transcendance. La preuve établit que \(2\pi\) est une période ; la citation de transcendance est précise. Le reste n’est pas établi : constat 9.

### Constats

1. **Violation majeure du support du vert.**  
   Citation : « *tout se transporte à \(\mathbb C\), mot pour mot* » et « *Transport intégral* » ([ligne 41](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:41)).  
   Diagnostic : les chapitres 18–19 emploient aussi l’ordre, les gendarmes et la convergence monotone ; une « comparaison » ne se transporte pas à un corps non ordonné. Aucun modèle complexe n’est déroulé. Le badge vert ne dispose donc d’aucun des trois abris contractuels, et Mertens, les produits de limites et plusieurs continuités en dépendent.  
   Proposition minimale :
   > **Le transport dont nous aurons besoin.** Les comparaisons resteront réelles : elles porteront sur les modules ou sur les coordonnées. Déroulons le produit, modèle des opérations complexes. Si \(z_n\to z\) et \(w_n\to w\), alors \((z_n)\) est bornée, et  
   > \[
   > z_nw_n-zw=z_n(w_n-w)+w(z_n-z).
   > \]
   > La multiplicativité du module et la triangulaire donnent une somme de deux termes tendant vers \(0\). Les sommes et multiplications par une constante se traitent par la même estimation. L’unicité se prouve par \(|z-z'|\le |z-z_n|+|z_n-z'|\). Ce sont exactement les transports utilisés ci-dessous.

2. **Petit cercle logique dans la continuité en zéro.**  
   Citation : « *Quand \(h\to0\), \(|h|\exp(|h|)\to0\)* » ([lignes 120–128](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:120)).  
   Diagnostic : faire tendre \(\exp(|h|)\) vers \(1\) utiliserait précisément la continuité que l’on démontre. Il suffit d’établir sa bornitude locale, mais ce sous-pas manque.  
   Proposition minimale :
   > Dès que \(|h|\le1\), chaque terme positif vérifie \(|h|^n/n!\le1/n!\), donc \(\exp(|h|)\le\exp(1)=e\). Ainsi \(|h|\exp(|h|)\le e|h|\to0\). La même borne ferme la preuve de dérivabilité.

3. **Théorème invoqué avec une force supérieure à celle démontrée en amont.**  
   Citations : « *\(f'>0\Rightarrow f\) croissante* » ([ligne 138](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:138)), même recours [ligne 224](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:224), puis « *depuis les seuls axiomes de ZF, sans jamais ajouter d’hypothèse* » ([ligne 253](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:253)).  
   Diagnostic : dans le corpus, le TAF passe par Rolle, qui passe par le théorème des bornes atteintes ; sa preuve est explicitement marquée « démontrée dans \(\mathrm{ZF}+AC_\omega\) » au chapitre 20. Le chapitre 23 hérite donc de cette dette s’il emploie le TAF.  
   Proposition minimale pour l’exponentielle, sans choix :
   > Si \(y>x\), alors \(h:=y-x>0\) et \(\exp(h)>1\), puisque sa série commence par \(1+h\) et n’a ensuite que des termes positifs. Donc  
   > \[
   > \exp(y)=\exp(x)\exp(h)>\exp(x),
   > \]
   > car \(\exp(x)>0\). La stricte croissance est ainsi démontrée directement dans ZF.

4. **L’extension aux puissances rationnelles est annoncée, pas prouvée.**  
   Citation : « *Définition qui étend les puissances rationnelles* » ([ligne 148](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:148)).  
   Diagnostic : seule la concordance avec les exposants entiers est mentionnée.  
   Proposition minimale :
   > Pour \(r=p/q\), \(q>0\), le nombre \(\exp(r\ln a)\) est positif et sa puissance \(q\)-ième vaut \(\exp(p\ln a)=a^p\). Par l’unicité de la racine \(q\)-ième positive démontrée au chapitre 20, cette définition retrouve exactement la puissance rationnelle déjà construite.

5. **Propriété structurelle de la conjugaison non tracée.**  
   Citation : « *La conjugaison est une isométrie de \(\mathbb C\), donc continue* » ([ligne 174](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:174)).  
   Diagnostic : l’isométrie n’est ni démontrée dans le chapitre 9 ni déroulée ici.  
   Proposition minimale :
   > Comme \(N(\bar u)=N(u)\), on a  
   > \[
   > |\bar z-\bar w|=|\overline{z-w}|=|z-w|.
   > \]
   > La conjugaison préserve donc les distances — c’est une isométrie — et elle est continue.

6. **Frontière — continuité de cos trop comprimée.**  
   Citation : « *Le cosinus est continu (combinaison de \(e^{i\theta}\) et \(e^{-i\theta}\))* » ([ligne 209](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:209)).  
   Diagnostic : la justification est bien indiquée trois mots plus loin, mais l’identité utilisée n’est pas écrite. Ce n’est pas faux ; c’est une frontière au regard de l’exigence de traçage des sous-pas.  
   Proposition minimale :
   > En additionnant les formules d’Euler pour \(\theta\) et \(-\theta\),  
   > \[
   > \cos\theta=\frac{e^{i\theta}+e^{-i\theta}}2.
   > \]
   > Les deux termes étant continus, cos l’est aussi.

7. **La méthode numérique n’est pas entièrement fondée.**  
   Citation : « *\(\pi\approx3{,}14159\)* » puis « *méthode, entièrement fondée* » ([ligne 219](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:219)).  
   Diagnostic : aucun lemme général de reste alterné n’est démontré, aucune dichotomie quantitative n’est déroulée, et les cinq décimales ne sont ni calculées ni citées.  
   Proposition minimale :
   > Lorsque les modules des termes décroissent, les sommes partielles terminées après un terme positif et après le terme négatif suivant encadrent la somme ; leur écart est le terme suivant, qui tend vers \(0\). En appliquant cet encadrement à cos, puis une dichotomie déterministe sur \([0,2]\), on obtient des intervalles emboîtés contenant \(m\), de longueur \(2^{1-n}\). Ainsi \(\pi=2m\) est calculable à toute précision rationnelle voulue. Nous ne revendiquons ici aucune décimale particulière.

8. **Le signe de \(\sin(\pi/2)\) saute deux cas.**  
   Citation : « *sinon cos y prendrait une valeur négative* » puis « *strictement croissante sur \([0,\pi/2[\)… donc \(\sin(\pi/2)>0\)* » ([ligne 224](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:224)).  
   Diagnostic : la négation de \(\cos>0\) comprend aussi le cas \(\cos=0\), à traiter directement ; et la croissance sur l’intervalle semi-ouvert ne donne pas seule l’inégalité stricte au bord. Le recours au TAF hérite en outre de la dette \(AC_\omega\).  
   Proposition minimale, entièrement dans ZF :
   > Posons \(m=\pi/2\), avec \(0<m<2\). Dans la série de \(\sin m\), les termes à partir de \(m^5/5!\) se regroupent par paires positives, car leurs modules décroissent. Le mini-lemme des sous-suites donne donc  
   > \[
   > \sin m\ge m-\frac{m^3}{6}
   > =m\left(1-\frac{m^2}{6}\right)
   > >m\left(1-\frac46\right)>0.
   > \]
   > Comme \(\sin^2m=1\), il vient \(\sin m=1\).

9. **La dette géométrique est déclarée soldée avant de l’être.**  
   Citation : « *envoie \(\mathbb R\) sur le cercle unité* », « *recouvre tout le cercle exactement une fois par tour* », « *esquissé* » ([ligne 250](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:250)).  
   Diagnostic : la page prouve seulement que l’image est contenue dans le cercle et que \(2\pi\) est une période. Elle ne démontre ni la surjectivité sur le cercle, ni l’injectivité sur \([0,2\pi[\), et n’en donne pas d’esquisse. Longueur d’arc et aire ne s’en déduisent pas encore dans le corpus.  
   Proposition minimale :
   > Nous avons démontré que \(\theta\mapsto e^{i\theta}\) prend ses valeurs sur le cercle unité et que \(2\pi\) est une période. Montrer que tout point du cercle est atteint, puis que \([0,2\pi[\) le paramètre une seule fois, reste une dette géométrique : nous ne la déclarons pas soldée ici.

**Passe A : 9 constats, dont 1 frontière.**

---

## Passe B — formations ensemblistes

10. **Les nouvelles notions de convergence ne sont pas données sous forme bornée.**  
    Citation : « *\(z_n\to z\) signifie… Idem pour les fonctions…* » ([ligne 35](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:35)).  
    Diagnostic : domaines et quantificateurs restent implicites.  
    Proposition minimale :
    > Pour \(u\in\mathbb C^{\mathbb N}\) et \(z\in\mathbb C\), on pose  
    > \[
    > u_n\to z\iff
    > \forall\varepsilon\in\mathbb R_{>0}\,
    > \exists N\in\mathbb N\,
    > \forall n\in\mathbb N\,
    > (n\ge N\Rightarrow |u_n-z|<\varepsilon).
    > \]
    > Pour \(f:D\to\mathbb C\), \(D\subseteq\mathbb R\), limites, continuité et dérivée emploient la même forme bornée.

11. **Les graphes de \(\exp\), cos, sin, ln et de la puissance réelle ne sont pas formés.**  
    Citations : définitions [ligne 27](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:27), [ligne 141](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:141), [ligne 148](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:148) et [ligne 154](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:154).  
    Diagnostic : une formule point par point ne suffit pas au contrat ZF. Il faut les séquences de puissances et sommes partielles, puis total et univoque.  
    Proposition minimale :
    > **Charpente.** Pour \(z\in\mathbb C\), \(n\mapsto z^n\) est produit par récursion, avec le pas \(w\mapsto wz\), fonction \(\mathbb C\to\mathbb C\) dont le graphe se sépare dans \(\mathbb C^2\). Les sommes partielles se construisent de même. Le graphe  
    > \[
    > \{(z,s)\in\mathbb C^2:S_N(z)\to s\}
    > \]
    > se forme par séparation ; il est total par la convergence démontrée et univoque par l’unicité de la limite complexe. Ainsi \(\exp:\mathbb C\to\mathbb C\) est une fonction. Les graphes de cos et sin se forment pareillement dans \(\mathbb R^2\) ; celui de ln est le graphe inverse de la bijection exp ; celui de \((a,x)\mapsto a^x\) se sépare dans \((\mathbb R_{>0}\times\mathbb R)\times\mathbb R\).

12. **Le théorème de Mertens ne fixe pas la nature des suites ni la formation de \(c\).**  
    Citation : « *Si \(\sum a_k\) et \(\sum b_j\) convergent absolument… \(c_n=\sum_{k=0}^na_kb_{n-k}\)* » ([ligne 104](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:104)).  
    Diagnostic : pour l’application présente, il faut \(a,b\in\mathbb C^{\mathbb N}\), et \(c:\mathbb N\to\mathbb C\) doit être une fonction.  
    Proposition minimale :
    > Soient \(a,b\in\mathbb C^{\mathbb N}\). Pour chaque \(n\), la somme finie définissant \(c_n\) est produite par récursion ; son unicité permet de séparer le graphe de \(c\) dans \(\mathbb N\times\mathbb C\).

13. **Deux ensembles ambiants restent implicites.**  
    Citations : « *\(Z:=\{x>0:\cos x=0\}\)* » ([ligne 212](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:212)) et « *cercle unité* » ([ligne 186](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:186)).  
    Diagnostic : \(Z\) doit être séparé dans \(\mathbb R\), et le cercle doit être un ensemble avant qu’une application puisse y prendre ses valeurs.  
    Proposition minimale :
    > Posons, par séparation,
    > \[
    > Z:=\{x\in\mathbb R:x>0\land\cos x=0\},
    > \qquad
    > \mathbb S^1:=\{z\in\mathbb C:|z|=1\}.
    > \]

**Passe B : 4 constats.**

---

## Passe C — contrat des badges

14. **Définitions complexes non badgées en bleu.**  
    Citation : « *Convergence dans \(\mathbb C\). On pose… Idem…* » ([ligne 35](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:35)).  
    Diagnostic : ce sont des définitions, mais le seul badge de l’encart est le vert du transport.  
    Proposition minimale : ajouter immédiatement après les définitions :
    > <Badge niveau="admis">Définitions : convergence, continuité et dérivée à valeurs complexes, mesurées par le module.</Badge>

15. **Le vert du transport est hors des trois abris.**  
    Citation : « *Transport intégral… pas par un geste de la main* » ([ligne 41](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:41)).  
    Diagnostic : c’est précisément un geste d’inventaire sans modèle complexe déroulé ; constat le plus grave du rapport.  
    Proposition minimale : remplacer le texte et le badge par le transport restreint et le modèle du produit proposés au constat 1.

16. **Le badge vert de l’équation fonctionnelle précède sa preuve.**  
    Citation : badge du résultat [ligne 84](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:84), preuve lignes 88–108.  
    Diagnostic : sa portée excède ce qui est démontré au-dessus de lui.  
    Proposition minimale : retirer le badge du premier encadré de résultat et placer le vert après l’encart de Mertens et le calcul de Cauchy, sans déplacer le texte.

17. **La définition de ln n’a pas son bleu et le vert mêle construction et théorème.**  
    Citation : « *On définit \(\ln:=\exp^{-1}\)* » puis « *ln construit et dérivé* » ([lignes 141–145](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:141)).  
    Proposition minimale :
    > <Badge niveau="admis">Définition : ln est la fonction réciproque de exp sur \(]0,+\infty[\).</Badge>
    >
    > <Badge niveau="demontre">Pour tout \(x>0\), \(\ln'(x)=1/x\), par le théorème de dérivation d’une réciproque.</Badge>

18. **Le bleu des puissances contient un théorème non démontré.**  
    Citation : « *Définition qui étend les puissances rationnelles* » ([ligne 148](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:148)).  
    Diagnostic : la définition est bleue ; la concordance avec les anciennes puissances est verte.  
    Proposition minimale : conserver en bleu seulement la définition, puis ajouter le calcul du constat 4 et un badge vert distinct.

19. **Le bleu de cos et sin absorbe leur convergence.**  
    Citation : « *Définitions : deux séries absolument convergentes partout* » ([ligne 156](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:156)).  
    Proposition minimale :
    > <Badge niveau="admis">Définitions de cos et sin par leurs séries.</Badge>
    >
    > <Badge niveau="demontre">Convergence absolue partout : même domination factorielle que dans l’encart « La série converge absolument, pour tout \(z\) ».</Badge>

20. **Vert numérique sans preuve et portée excluant la décimale affichée.**  
    Citation : « *Nous ne déroulons pas ce calcul — l’affirmation porte sur la méthode… pas sur des décimales vérifiées ici* » ([ligne 219](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:219)).  
    Diagnostic : le texte affirme pourtant cinq décimales. La méthode elle-même n’est pas entièrement démontrée.  
    Proposition minimale : appliquer le constat 7 ; supprimer la valeur décimale et ne conserver le vert qu’après la preuve du reste alterné et de la dichotomie.

**Passe C : 7 constats.**

---

## Passe D — vocabulaire et cohérence

21. **Compte incorrect dans le titre d’encart.**  
    Citation : « *trois définitions, un lemme, un transport* » ([ligne 33](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:33)).  
    Diagnostic : l’encart contient aussi l’équivalence coordonnée par coordonnée, second lemme distinct.  
    Proposition minimale : « L’analyse complexe minimale : trois définitions, deux lemmes, un transport ».

22. **La notation \(e^z\) apparaît sans définition pour \(z\in\mathbb C\).**  
    Citation : première boîte « *\(e^{i\theta}=\cos\theta+i\sin\theta\)* » ([ligne 167](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:167)).  
    Diagnostic : la définition \(a^x=\exp(x\ln a)\) ne concerne que \(a>0\) et \(x\in\mathbb R\). Elle ne définit pas \(e^{i\theta}\).  
    Proposition minimale, après la ligne 60 :
    > Nous noterons désormais \(e^z:=\exp(z)\) pour tout \(z\in\mathbb C\). Sur l’axe réel, cette notation concorde avec la puissance précédente, puisque \(\ln e=1\).

23. **Trois termes techniques demandent une définition locale.**  
    Citations : « *isométrie* » ([ligne 174](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:174)), « *cercle unité* » ([ligne 186](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:186)), « *de période \(2\pi\)* » ([ligne 250](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:250)).  
    Proposition minimale : définir l’isométrie par l’égalité de distances du constat 5, poser \(\mathbb S^1\) comme au constat 13, puis écrire :
    > \(2\pi\) est une période, c’est-à-dire que \(e^{i(\theta+2\pi)}=e^{i\theta}\) pour tout réel \(\theta\).

24. **Titre, annonce et contenu de la dette géométrique se contredisent.**  
    Citation : « *La dette géométrique du chapitre 9, soldée* » puis « *demande encore un argument* » ([lignes 249–250](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:249)).  
    Diagnostic : ce qui demande encore un argument n’est pas soldé ; aucun argument n’est même esquissé.  
    Proposition minimale : renommer l’encart « La dette géométrique du chapitre 9 : ce qui est soldé, ce qui reste » et employer le texte du constat 9.

25. **Conclusion incompatible avec la comptabilité réelle des hypothèses.**  
    Citation : « *depuis les seuls axiomes de ZF, sans jamais ajouter d’hypothèse* » ([ligne 253](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:253)).  
    Diagnostic : en l’état, les deux recours au TAF héritent de \(AC_\omega\).  
    Proposition minimale : adopter les preuves directes des constats 3 et 8. À défaut, la conclusion doit déclarer explicitement la dette \(AC_\omega\), renvoyée au chapitre 25.

**Passe D : 5 constats.**

### Points de style, regroupés à part

- [Ligne 140](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:140) : uniformiser \(]0,\infty[\) avec la notation employée ailleurs, \(]0,+\infty[\).
- [Ligne 245](/home/sfaurite/projets/cqfd/src/pages/maths/partie-v/exponentielle.mdx:245) : « démontrée terme à terme » décrit mal la preuve, qui passe par regroupement des sommes partielles et équation fonctionnelle. Proposition : « démontrée à partir des sommes partielles de la série ».

---

## Passe E — auto-contrôle anti-faux-positifs

- La ligne 209 est maintenue comme **frontière**, pas comme faute : « combinaison de \(e^{i\theta}\) et \(e^{-i\theta}\) » donne bien l’idée complète ; seule l’identité explicite manque.
- Aucun remplacement n’est requis pour choisir un entier \(N\), un témoin ponctuel ou le plus petit indice convenable : ces choix uniques ou isolés ne réclament pas \(AC_\omega\).
- Aucun remplacement n’est réclamé lorsqu’un ambiant existe déjà : les graphes proposés se forment par séparation dans \(\mathbb C^2\), \(\mathbb N\times\mathbb C\) ou les produits réels appropriés.
- La preuve de Mertens n’est pas signalée pour ses « vérifications d’indices » : la dichotomie \(k>N/2\) ou \(j>N/2\) est effectivement donnée et constitue le modèle requis.
- L’existence du plus petit zéro à la ligne 212 est correcte : sous \(\cos m\ne0\), le voisinage sans zéro et \(z\ge m\) donnent bien \(z\ge m+\delta\).
- La notation des coefficients binomiaux dans un anneau commutatif est laissée en place : pour l’unique usage réel de la page, dans \(\mathbb C\), elle ne crée aucune ambiguïté de force.
- La transcendance à la ligne 250 bénéficie bien du troisième abri : théorèmes nommés, auteurs indiqués et référence précise présente dans le dépôt.

**Passe E : 0 nouveau constat.**

---

## Boucle de stabilisation

Seconde lecture complète après établissement du registre :

- **Passe A₂ : 0 nouveau constat.**
- **Passe B₂ : 0 nouveau constat.**
- **Passe C₂ : 0 nouveau constat.**
- **Passe D₂ : 0 nouveau constat.**
- **Passe E₂ : 0 nouveau constat.**

La boucle est stabilisée.

## Priorités

1. **Priorité absolue — contrat du vert :** constats 1 et 15 sur le transport complexe ; constat 16 sur le badge placé avant la preuve ; constats 7 et 20 sur la calculabilité de π.
2. **Priorité logique ZF :** constats 3, 8 et 25 — supprimer les recours au TAF endetté ou déclarer \(AC_\omega\).
3. **Résultats survendus :** constats 9 et 24 — ne pas déclarer la paramétrisation du cercle ni la dette géométrique soldées.
4. **Complétude des preuves :** constats 2, 4, 5 et 6.
5. **Charpente ensembliste :** constats 10 à 13.
6. **Taxonomie et notation :** constats 14, 17 à 19 et 21 à 23.