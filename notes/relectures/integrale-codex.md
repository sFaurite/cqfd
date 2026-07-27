# Rapport de relecture

Aucune source extérieure, aucun historique Git et aucune version antérieure n’ont été consultés.

## Passe 0 — Provenance

SHA relu : `cdfe899203488b0c26225984e62ff0a30ec7f5d1`.

Fichiers lus intégralement :

1. `src/pages/maths/partie-v/integrale.mdx` — 255 lignes — premier titre : « L'aire : la construire, pas la supposer ».
2. `src/pages/maths/partie-ii/reels-dedekind.mdx` — 395 lignes — « Le dernier pas : combler les trous de ℚ ».
3. `src/pages/maths/partie-ii/arithmetique-de-n.mdx` — 255 lignes — « Qu'est-ce que 2 + 2 ? ».
4. `src/pages/maths/partie-v/suites-limites.mdx` — 310 lignes — « L'analyse commence — et elle ne coûte aucun axiome ».
5. `src/pages/maths/partie-v/continuite.mdx` — 259 lignes — « Une fonction n'est pas un dessin ».
6. `src/pages/maths/partie-v/derivation.mdx` — 234 lignes — « La pente d'un instant ».
7. `src/pages/maths/methodologie.mdx` — 54 lignes — « Les quatre niveaux ».
8. `src/pages/maths/comment-lire.mdx` — 100 lignes — « Les encadrés “Hypothèses de départ” ».
9. `src/data/maths/glossary.ts` — 99 lignes — aucun titre de section, le fichier n’étant pas du Markdown.

Cohérence des renvois :

- La propriété des bornes supérieure et inférieure invoquée ligne 26 est démontrée dans `reels-dedekind.mdx`, lignes 173–200.
- La densité de $\mathbb Q$ dans $\mathbb R$ invoquée ligne 104 est démontrée dans `reels-dedekind.mdx`, lignes 362–380.
- La récurrence invoquée ligne 76 est fondée dans `arithmetique-de-n.mdx`.
- Le passage à la limite dans les inégalités et Bolzano–Weierstrass, invoqués lignes 84 et 141, figurent dans `suites-limites.mdx`, lignes 212 et 287–306.
- La densité des irrationnels et les bornes atteintes figurent dans `continuite.mdx`, lignes 51–55 et 212–222.
- Le corollaire « dérivée nulle sur un intervalle $\Rightarrow$ constante » figure dans `derivation.mdx`, lignes 230–232.
- En sens retour, `derivation.mdx`, ligne 234, annonce l’intégrale comme chapitre suivant ; le glossaire renvoie à la page relue pour « Intégrale de Riemann » et « Théorème fondamental de l’analyse », lignes 86–87.

Aucune incohérence de provenance ou de renvoi n’impose l’arrêt.

---

## Passe A — Trace des dépendances

1. « Fixons $f:[a,b]\to\mathbb R$ bornée » ; « en $n$ morceaux » ; « $\varepsilon'=\varepsilon/(b-a)$ » — [lignes 26, 68 et 152](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:26>)  
   → Les constructions non dégénérées exigent $a<b$ et $n\geq1$. Sans cela, $1/n$ et $\varepsilon/(b-a)$ peuvent être dépourvus de sens. Le même oubli revient dans la preuve de Heine avec $\delta=1/n$, ligne 137.  
   → Proposition minimale : « Fixons désormais $a<b$. Une subdivision de $[a,b]$ comporte $n\geq1$ morceaux. Dans toutes les suites construites avec $1/n$, l’indice part de $n=1$. »

2. « $\sigma^*=\sigma_1\cup\sigma_2$ leur raffinement commun » — [ligne 40](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:40>)  
   → Une union de graphes de suites n’est pas elle-même une suite : il faut ordonner l’ensemble fini des points. Cette propriété structurelle est utilisée sans être vérifiée.  
   → Proposition minimale : « L’union des ensembles de points de $\sigma_1$ et $\sigma_2$ est finie ; l’ordre total de $\mathbb R$ permet d’en énumérer les éléments dans l’ordre strictement croissant. Cette énumération est la subdivision $\sigma^*$. »

3. « $|x_n-y_n|\to0$, et pourtant $|f(x_n)-f(y_n)|=1$ […] Aucun $\delta$ unique » — [ligne 130](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:130>)  
   → La conclusion utilise tacitement une caractérisation séquentielle de la continuité uniforme, jamais démontrée dans le corpus. Un argument direct plus sobre suffit.  
   → Proposition minimale : « Prenons $\varepsilon=\tfrac12$. Pour tout $\delta>0$, Archimède fournit $n\geq1$ tel que $\tfrac1{n(n+1)}<\delta$. Alors $|x_n-y_n|<\delta$, mais $|f(x_n)-f(y_n)|=1\geq\varepsilon$ : aucun $\delta$ ne convient. »

4. « On obtient $x_n,y_n$ » ; « cette preuve-ci paie $\mathrm{AC}_\omega$ » — [lignes 137–146](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:137>)  
   → La trace exacte est : négation de l’uniformité, choix dénombrable des couples, Bolzano–Weierstrass, $1/\varphi(n)\to0$, inégalité triangulaire, opérations sur les limites et sens direct « continue $\Rightarrow$ séquentiellement continue ». Tous les sous-pas sont disponibles en amont, sauf que la preuve affichée vit dans $\mathrm{ZF}+\mathrm{AC}_\omega$. L’existence alléguée de preuves ZF à témoins canoniques n’est ni déroulée ni assortie d’une référence précise.  
   → Proposition minimale : « La preuve qui précède est une preuve dans $\mathrm{ZF}+\mathrm{AC}_\omega$. Le théorème est bien un théorème de ZF, mais sa preuve sans choix doit être déroulée ici ou citée précisément ; en attendant, la dette porte sur la preuve affichée. »

5. « Une subdivision régulière avec $n$ assez grand convient » ; « atteint ses bornes » — [lignes 156–158](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:156>)  
   → Deux faits sont tacites : Archimède fournit $n$ tel que $(b-a)/n<\delta$ ; le recours aux bornes atteintes importe la dette $\mathrm{AC}_\omega$ de `continuite.mdx`. Ce second outil est en outre inutile.  
   → Proposition minimale : « Par Archimède, choisissons $n\geq1$ tel que $(b-a)/n<\delta$. Prenons dès l’étape 1 la tolérance $\eta=\varepsilon/(2(b-a))$. Sur chaque morceau, $|f(x)-f(y)|<\eta$ pour tous $x,y$ ; la définition de l’infimum et du supremum donne alors $M_k-m_k\leq\eta$. Ainsi $S-s\leq\eta(b-a)=\varepsilon/2<\varepsilon$. »  
   Il faut aussi établir préalablement que $f$ est bornée : avec la tolérance $1$, une subdivision finie assez fine et le maximum de la liste finie des valeurs aux extrémités donnent une borne globale. Cette voie reste dans ZF et évite les bornes atteintes.

6. « Linéarité » ; « Relation de Chasles » ; « routinières au sens du contrat » — [lignes 171–176](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:171>)  
   → Constat le plus grave. Ces deux théorèmes ne sont ni démontrés, ni cités précisément, ni ramenés à un modèle déroulé de même nature. Le lemme de raffinement ne démontre ni le jeu d’$\varepsilon$ pour $f+g$, ni l’échange inf/sup sous un scalaire négatif, ni l’intégrabilité des restrictions nécessaire à Chasles. Croissance en dépend ligne 184, puis le théorème fondamental dépend de croissance et de Chasles.  
   → Correction minimale ciblée : insérer d’abord le critère de Darboux  
   « $f$ est intégrable si et seulement si, pour tout $\varepsilon>0$, une subdivision $\sigma$ vérifie $S(f,\sigma)-s(f,\sigma)<\varepsilon$. »  
   Le sens direct se démontre en prenant une subdivision presque optimale pour le sup inférieur et une autre pour l’inf supérieur, puis leur raffinement commun ; le retour est exactement l’inégalité de la ligne 164. Dérouler ensuite :

   - pour la somme,
     \[
     s(f,\sigma)+s(g,\sigma)\leq s(f+g,\sigma)
     \leq S(f+g,\sigma)\leq S(f,\sigma)+S(g,\sigma),
     \]
     puis raffiner en commun des subdivisions presque optimales ;
   - pour $\alpha f$, traiter $\alpha\geq0$, puis écrire explicitement l’échange de l’infimum et du supremum lorsque $\alpha<0$ ;
   - pour Chasles, ajouter $c$ à une subdivision, écrire
     \[
     s_{[a,b]}=s_{[a,c]}+s_{[c,b]},\qquad
     S_{[a,b]}=S_{[a,c]}+S_{[c,b]},
     \]
     puis appliquer le critère aux deux restrictions et recoller leurs subdivisions.

7. « De $-|f|\leq f\leq|f|$, la croissance donne… » — [lignes 186–190](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:186>)  
   → L’expression $\int|f|$ suppose que $|f|$ est intégrable. Ce fait n’a pas été démontré.  
   → Proposition minimale : « Sur chaque morceau,
   \[
   \bigl||f(x)|-|f(y)|\bigr|\leq|f(x)-f(y)|\leq M_k-m_k,
   \]
   donc l’oscillation de $|f|$ est au plus celle de $f$. Le critère de Darboux montre que $|f|$ est intégrable. Nous pouvons alors appliquer la croissance à $-|f|\leq f\leq|f|$. »

8. « Par croissance […] Avec cette convention, la relation de Chasles […] » — [lignes 203–225](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:203>)  
   → La preuve $\varepsilon$-$\delta$ locale est correcte, y compris pour $h<0$, mais elle repose sur les deux résultats non démontrés de la ligne 176. Elle importe aussi inutilement les bornes atteintes.  
   → Proposition minimale, après avoir soldé linéarité/Chasles : « Si $0<|h|<\delta$, tout $y\in J_h$ vérifie
   \[
   f(x)-\varepsilon<f(y)<f(x)+\varepsilon.
   \]
   Par croissance et par le calcul de l’intégrale d’une constante,
   \[
   f(x)-\varepsilon<
   \frac{F(x+h)-F(x)}h<
   f(x)+\varepsilon,
   \]
   les signes se compensant pour $h<0$. »  
   Cette version supprime entièrement le recours aux extrema. Le corollaire de Newton–Leibniz est ensuite correctement tracé vers le théorème fondamental, la linéarité de la dérivation et le TAF.

Traces soldées sans autre constat : calcul de $\int_0^1x\,dx$ une fois les indices précisés ; preuve de Dirichlet ; positivité seule ; passage final de Newton–Leibniz une fois $\int_a^a f$ explicité.

**Passe A : 8 constats.**

---

## Passe B — Formations ensemblistes

1. « $\{f(x):x\in[x_{k-1},x_k]\}$ » — [ligne 26](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:26>)  
   → L’image n’est pas formée. Aucun remplacement n’est nécessaire : $\mathbb R$ est déjà un ambiant.  
   → Proposition minimale : « Le morceau $J_k$ est formé par séparation dans $\mathbb R$, puis
   \[
   f[J_k]=\{y\in\mathbb R:\exists x\in J_k,\ (x,y)\in f\}
   \]
   par séparation dans $\mathbb R$. »

2. « $m_k$ », « $M_k$ », puis les sommes — [lignes 26–30](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:26>)  
   → Les familles finies des infimums et supremums ne sont pas formées.  
   → Proposition minimale : « L’unicité des bornes permet de former, par séparation dans $\{1,\dots,n\}\times\mathbb R$, les graphes $k\mapsto m_k$ et $k\mapsto M_k$. Les sommes finies sont alors les valeurs des récursions usuelles sur ces deux fonctions. »

3. « Les sommes inférieures forment un ensemble » ; « $\sup_\sigma$ » — [lignes 40–49](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:40>)  
   → L’ensemble des subdivisions et les images $s(f,\sigma)$, $S(f,\sigma)$ ne sont pas formés.  
   → Proposition minimale : « Les graphes des suites finies de points de $[a,b]$ vivent dans $\mathcal P(\mathbb N\times[a,b])$ ; la séparation y découpe l’ensemble $\mathrm{Sub}(a,b)$ des subdivisions. Les graphes $\sigma\mapsto s(f,\sigma)$ et $\sigma\mapsto S(f,\sigma)$ se forment par séparation dans $\mathrm{Sub}(a,b)\times\mathbb R$. Enfin
   \[
   L_f=\{r\in\mathbb R:\exists\sigma\in\mathrm{Sub}(a,b),\,r=s(f,\sigma)\},
   \]
   et de même pour $U_f$, sont des séparations dans $\mathbb R$. »

4. « $D(x)=1$ si $x\in\mathbb Q$, $0$ sinon » — [ligne 98](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:98>)  
   → La formule définit les valeurs, mais le graphe de la fonction n’est pas formé.  
   → Proposition minimale : « Son graphe est la séparation dans $[0,1]\times\{0,1\}$ donnée par
   \[
   (x\in\mathbb Q\land y=1)\ \lor\ (x\notin\mathbb Q\land y=0).
   \]
   La logique classique assure totalité et unicité. »

5. « On obtient $x_n,y_n$ » — [ligne 137](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:137>)  
   → Avant de passer à $\mathrm{AC}_\omega$, il faut former la famille des ensembles de témoins.  
   → Proposition minimale : « Pour $n\geq1$, posons
   \[
   A_n=\{(x,y)\in[a,b]^2:|x-y|<1/n,\ |f(x)-f(y)|\geq\varepsilon\}.
   \]
   Le graphe $n\mapsto A_n$ se forme par séparation dans
   $\mathbb N_{\geq1}\times\mathcal P([a,b]^2)$ ; chaque fibre est non vide. C’est à cette famille précise que $\mathrm{AC}_\omega$ est appliqué. »

6. « $\alpha f+\beta g$ », « $g-f$ », « $|f|$ », restrictions à $J_h$, puis « $F(x)=\int_a^x f$ » — [lignes 173–203](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:173>)  
   → Plusieurs fonctions sont passées à l’intégrale sans formation de leurs graphes ; $F$ est utilisée comme fonction sans preuve structurelle.  
   → Proposition minimale : « Les fonctions point par point se forment par séparation dans $[a,b]\times\mathbb R$, l’unicité venant des opérations de $\mathbb R$ ; les restrictions $f|_J$ sont des sous-graphes de $f$. Enfin
   \[
   \Gamma_F=\{(x,y)\in[a,b]\times\mathbb R:y=\int_a^x f\}
   \]
   est formé par séparation ; l’intégrabilité des restrictions assure la totalité et l’unicité de l’intégrale assure l’univocité. »

**Passe B : 6 constats.**

---

## Passe C — Contrat des badges

1. Définitions inline de « subdivision », « somme de Darboux », « raffine », « continuité uniforme » et « primitive » — [lignes 26, 28, 36, 125 et 229](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:26>)  
   → Ce sont des définitions notables laissées sans badge bleu.  
   → Proposition minimale : ajouter après chaque bloc un badge bref du type : « Définition — nous nommons cette structure ; son existence ou sa formation vient d’être justifiée séparément. »

2. « Démontré depuis la seule définition et $\sum k=\dots$ » — [ligne 90](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:90>)  
   → Portée inexacte : la preuve utilise aussi la complétude, le lemme de la tenaille et le passage à la limite dans les inégalités.  
   → Proposition minimale : « Démontré depuis la définition de Darboux, la complétude de $\mathbb R$, le lemme de la tenaille, la somme des premiers entiers et le passage à la limite dans les inégalités. »

3. « Heine démontré » ; « Théorème-socle démontré » ; « arraché à ZF par la seule déduction » — [lignes 146, 166 et 249](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:146>)  
   → Les preuves affichées utilisent $\mathrm{AC}_\omega$ : directement pour Heine, et via le théorème des bornes atteintes pour le socle. La dette est signalée, mais la facture des badges et la conclusion finale l’effacent.  
   → Proposition minimale : « Démontré ici dans $\mathrm{ZF}+\mathrm{AC}_\omega$ ; dette de méthode déclarée. Le théorème est un théorème de ZF, mais sa preuve sans choix doit encore être déroulée ou citée précisément. »  
   Après la correction sans extrema proposée en A.5, seul Heine conserve cette dette.

4. « Routinières au sens du contrat — le mécanisme est celui du lemme de la tenaille » — [ligne 176](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:176>)  
   → Violation maximale du badge vert : aucun modèle de même nature n’est déroulé et aucune référence précise n’est donnée. Le badge doit être retiré jusqu’à insertion des preuves proposées en A.6. Une reformulation de l’infobulle ne suffirait pas.

5. « Démontré. La positivité est le pivot » couvrant aussi $\left|\int f\right|\leq\int|f|$ — [ligne 190](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:190>)  
   → La portée excède la preuve, puisque l’intégrabilité de $|f|$ manque.  
   → Proposition minimale : conserver le vert seulement après insertion du micro-lemme d’A.7, et préciser : « Positivité et croissance démontrées ; l’intégrabilité de $|f|$ découle du contrôle de son oscillation par celle de $f$. »

6. Badge bleu unique couvrant convention et calcul — [ligne 205](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:205>)  
   → Deux statuts sont mêlés : l’orientation est une convention bleue ; l’intégrale d’une constante est un résultat calculé.  
   → Proposition minimale : placer un vert après le calcul de la constante — « Calcul démontré directement : toutes les sommes valent $c(v-u)$ » — puis un bleu après les conventions $\int_v^u=-\int_u^v$ et $\int_u^u=0$.

7. « encadrement par bornes atteintes + gendarmes » — [ligne 225](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:225>)  
   → La ligne 219 vient précisément de dire qu’aucun théorème des gendarmes n’est utilisé. La facture omet en outre Chasles et croissance.  
   → Proposition minimale : « Démontré par Chasles, croissance et encadrement $\varepsilon$-$\delta$ direct ; aucun théorème des gendarmes pour les fonctions n’est invoqué. »

**Passe C : 7 constats.**

---

## Passe D — Vocabulaire et cohérence

1. « aire » pour une fonction quelconque — [lignes 18–21 et 55](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:18>)  
   → L’intégrale de Darboux est signée. Si $f$ prend des valeurs négatives, elle n’est pas l’aire géométrique de la région comprise entre la courbe et l’axe.  
   → Proposition minimale : « Lorsque $f\geq0$, cette valeur est l’aire sous la courbe. Pour une fonction de signe quelconque, elle mesure une aire algébrique : les régions sous l’axe comptent négativement. »

2. « $f$ bornée » — [ligne 26](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:26>)  
   → Aucune définition amont d’une fonction bornée n’apparaît dans le corpus ; seules les suites bornées sont explicitées.  
   → Proposition minimale : « Dire que $f$ est bornée signifie qu’il existe $B\geq0$ tel que, pour tout $x\in[a,b]$, $|f(x)|\leq B$ ; autrement dit, son image est à la fois minorée et majorée. »

3. « $M_k=\sup D$ » ; « $S(D,\sigma)=b-a=1$ » — [lignes 104–110](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:104>)  
   → $\sup D$ désigne normalement le supremum de toute l’image, pas celui du morceau ; $a,b$ ne sont pas réassignés à $0,1$ dans ce paragraphe.  
   → Proposition minimale : écrire
   \[
   M_k=\sup D([x_{k-1},x_k]),\qquad
   m_k=\inf D([x_{k-1},x_k]),
   \]
   puis
   \[
   S(D,\sigma)=\sum_k(x_k-x_{k-1})=x_n-x_0=1.
   \]

4. « $f$ continue $\Longrightarrow F(x)=\dots$ est dérivable » ; « Soit $G$ une primitive quelconque de $f$ continue » — [lignes 223 et 233](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:223>)  
   → Le domaine et la quantification de $x$ disparaissent dans le résultat ; la seconde phrase est grammaticalement ambiguë.  
   → Proposition minimale :
   \[
   f\text{ continue sur }[a,b]\Longrightarrow
   F:[a,b]\to\mathbb R,\quad F(x)=\int_a^x f,
   \text{ est dérivable sur }[a,b]\text{ au sens relatif au domaine, et }F'(x)=f(x).
   \]
   Puis : « Soit $f$ continue sur $[a,b]$, et soit $G$ une primitive quelconque de $f$ sur cet intervalle. »

**Passe D : 4 constats.**

### Points de style, regroupés

- Ligne 130, $1/x$ ne « plonge » pas au voisinage droit de $0$ : elle « monte » ou « explose ».
- Ligne 58, « regardez l’écart fondre » devrait être limité aux fonctions intégrables proposées par le composant.
- Uniformiser l’écriture entre $\int_a^b f$ et $\int_a^b f(x)\,dx$, ou annoncer explicitement que la première est l’abréviation fonctionnelle de la seconde.

---

## Passe E — Auto-contrôle anti-faux-positifs

1. **Frontière** — « $F(a)=\int_a^a f=0$ » — [ligne 239](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/integrale.mdx:239>)  
   → On peut défendre cette égalité en autorisant une subdivision à zéro morceau et la somme vide. Le texte ne dit toutefois jamais que $n=0$ est admis lorsque les deux bornes coïncident. Je ne la classe donc pas comme erreur franche.  
   → Proposition minimale : « Pour compléter les conventions, posons $\int_u^u f:=0$ ; c’est aussi la valeur de l’unique somme vide sur le segment dégénéré. »

Faux positifs retirés après relecture :

- Le passage à la limite de la ligne 84 est correct : les deux versions, minorée et majorée, du théorème amont suffisent.
- La compensation des signes pour $h<0$, lignes 205–213, est correcte.
- La conclusion $\overline I-\underline I\leq S-s$, ligne 164, découle bien de $s\leq\underline I\leq\overline I\leq S$.
- Le passage de $(F-G)'=0$ à la constance, ligne 237, possède exactement les hypothèses du TAF sur l’intervalle.

**Passe E : 1 constat frontière.**

Second balayage complet A→E : **0 constat nouveau** dans chacune des cinq passes. La liste est stable.

---

## Priorités

1. **Critique — contrat vert :** remplacer immédiatement le badge vert des lignes 171–176 par les preuves effectives de linéarité et de Chasles. Tant que ce point demeure, croissance et théorème fondamental ne sont pas correctement fondés.

2. **Haute — statut ZF :** qualifier exactement les preuves utilisant $\mathrm{AC}_\omega$, ou dérouler une preuve ZF de Heine. Éviter les bornes atteintes dans les deux preuves où elles sont inutiles.

3. **Haute — charpente ZF :** former l’ensemble des subdivisions, les graphes des sommes, les ensembles de sommes et la fonction $F$ par séparation dans les ambiants nommés.

4. **Moyenne — lemme manquant :** démontrer que $|f|$ est intégrable avant d’écrire $\int|f|$.

5. **Moyenne — domaine et conventions :** annoncer $a<b$, les indices $n\geq1$, puis poser séparément le cas dégénéré $\int_a^a f=0$.

6. **Basse — cohérence éditoriale :** distinguer aire géométrique et aire algébrique, définir « fonction bornée », corriger la notation de la preuve de Dirichlet et ajuster les infobulles.