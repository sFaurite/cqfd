# Relecture — chapitre 19, « Les séries : sommer l'infini »

Rapport de relecture autonome (cinq passes, deux tours complets — le second tour
n'a rien produit de nouveau). Méthode : trace des dépendances, formations
ensemblistes, contrat des badges, vocabulaire, auto-contrôle anti-faux-positifs.

## Passe 0 — Provenance

SHA du dépôt : `2330a69723d903d1a4b48e2871bb4980e58bb811` (branche main, arbre propre).

Fichiers lus intégralement :

| Fichier | Lignes | Premier titre de section |
|---|---|---|
| `src/pages/maths/partie-v/series.mdx` | 247 | « Sommer une infinité de termes sans rien inventer » |
| `src/pages/maths/partie-v/suites-limites.mdx` | 310 | « L'analyse commence — et elle ne coûte aucun axiome » |
| `src/pages/maths/partie-ii/arithmetique-de-n.mdx` | 255 | « Qu'est-ce que 2 + 2 ? » |
| `src/pages/maths/methodologie.mdx` | 54 | « Les quatre niveaux » |
| `src/pages/maths/comment-lire.mdx` | 100 | « Les encadrés “Hypothèses de départ” » |
| `src/data/maths/glossary.ts` | 99 | (pas de section ; en-tête « Glossaire — termes du cours ») |
| `src/lib/nav/_maths.ts` | 139 | (source unique de l'ordre des chapitres) |

Sondages ciblés par grep (vérification d'existence de définitions amont, sans
lecture intégrale) : `denombrables.mdx`, `diagonale-cantor.mdx`,
`equipotence.mdx`, `reels-dedekind.mdx`, `entiers-relatifs.mdx`, `rationnels.mdx`,
`groupes.mdx`, `anneaux-corps.mdx`, `polynomes.mdx`, `exponentielle.mdx`,
`grandes-conjectures.mdx`, `synthese.mdx`.

Cohérence d'ensemble, vérifiée dans les deux sens :

- Numérotation : `series` = chapitre 19, `suites-limites` = chapitre 18
  (`_maths.ts`) ; les renvois « chapitre 18 » des lignes 123, 190 et 211 sont
  exacts, ainsi que les faits invoqués là-bas (convergente ⟹ bornée, l. 140-142
  du ch. 18 ; « le strict ne passe pas à la limite », l. 212 du ch. 18).
- Le ch. 18 s'achève sur l'annonce des séries (l. 310) ; le ch. 19 s'achève sur
  l'annonce de la continuité (ch. 20 ✓).
- Renvois entrants : ch. 23 (`exponentielle`, l. 19, 46, 52 — e, série
  géométrique, convergence absolue), ch. 26 (paquets dyadiques), ch. 27
  (irrationalité de e). Tout ce qui est cité en aval existe bien sur la page.
- Les deux `<Prereq>` du corps pointent vers `arithmetique-de-n` et
  `suites-limites`, tous deux existants et au bon endroit.

Aucune incohérence bloquante : l'analyse peut se dérouler.

---

## Passe A — Trace des dépendances

**1.** l. 23 : « la somme finie étant, comme toujours, définie de proche en
proche par le <Prereq …>théorème de récursion</Prereq> ($S_0 = u_0$,
$S_{n+1} = S_n + u_{n+1}$) »
→ Le théorème invoqué (ch. 5) n'a pas la bonne force : son pas est une fonction
*fixe* $h : X \to X$, alors qu'ici le pas dépend du rang (le terme ajouté est
$u_{n+1}$). Le cours connaît ce scrupule et l'épelle chaque fois : ch. 11
(nombres triangulaires, « version “à rang” que le chapitre 5 annonce, obtenue en
faisant évoluer le couple $(k, T_k)$… graphe par séparation ») et ch. 12 (sommes
partielles $T_n(s)$, même clause). La page 19 est la seule à citer le théorème
nu.
→ Proposition (voix du cours), à insérer après la parenthèse de la l. 23 : « —
par la version “à rang” du théorème de récursion, celle des chapitres 11 et 12 :
le couple $(n, S_n)$ évolue, le pas $(n, s) \mapsto (n+1,\ s + u_{n+1})$ étant
une fonction $\mathbb{N} \times \mathbb{R} \to \mathbb{N} \times \mathbb{R}$,
graphe formé par séparation à partir de ceux de $u$ et de $+$. »

**2.** l. 213 : « Avec $n=7$ : $R_7 < \tfrac{1}{7\cdot 5040} < 3\cdot 10^{-5}$,
et $\sum_{k=0}^{7}\tfrac{1}{k!} = 2{,}71825\ldots$, d'où $e = 2{,}71828\ldots$ »
→ **L'inférence est invalide en l'état.** Ce que la page a démontré donne
$S_7 = 2{,}7182539\ldots \le e < S_7 + 3\cdot10^{-5} < 2{,}7182824$ ; même en
minorant $R_7$ par son premier terme $1/8!$ (l'outil de l'étape 3 de
l'irrationalité), on n'obtient que $e > 2{,}7182787$. L'intervalle établi
autorise donc encore $e = 2{,}71827\ldots$ : la cinquième décimale annoncée
n'est pas acquise. Il manque une minoration un cran plus fine.
→ Proposition minimale, même outil (la somme majore ses sommes partielles, dont
la deuxième) : « Avec $n=7$ : $R_7 < \tfrac{1}{7\cdot 5040} < 3\cdot 10^{-5}$ ;
et, dans l'autre sens, $R_7$ dépasse la somme de ses deux premiers termes,
$\tfrac{1}{8!} + \tfrac{1}{9!} = \tfrac{10}{9!} > 2{,}75\cdot 10^{-5}$. Comme
$\sum_{k=0}^{7}\tfrac{1}{k!} = 2{,}7182539\ldots$, l'encadrement serre $e$ entre
$2{,}718281$ et $2{,}718283$ : $e = 2{,}71828\ldots$ »

**3.** l. 83 : « $0{,}999\ldots = \sum_{n=1}^{\infty} \frac{9}{10^{n}} =
9 \sum_{n=1}^{\infty} \left(\frac{1}{10}\right)^{n}$ » ; l. 85 : « privée de son
terme $n=0$, vaut $\tfrac{1}{1-1/10} - 1$ »
→ Deux faits sur les séries y sont invoqués sans être établis nulle part : (i)
sortir une constante d'une série convergente ($\sum c\,a_n = c \sum a_n$) ; (ii)
la série amputée de son premier terme vaut la somme moins ce terme. Les deux se
ramènent aux sommes partielles et aux opérations sur les limites du ch. 18, mais
la ligne manque — et les mêmes faits resservent tacitement aux l. 207-209
(facteur $\tfrac{1}{(n+1)!}$) et l. 230 ($x = q!\,R_q$, découpe
$e - \sum_{n=0}^{q} = R_q$). La remarque de la l. 153 (« ôter un nombre fini de
termes de tête… ») arrive deux sections trop tard et ne couvre que (ii).
→ Proposition, une parenthèse au §2 après la première égalité : « — deux
libertés à justifier une fois pour toutes : les sommes partielles de
$\sum c\,a_n$ valent $c$ fois celles de $\sum a_n$ (distributivité finie,
récurrence immédiate), et celles de la série amputée de ses premiers termes en
diffèrent d'une constante ; les opérations sur les limites du chapitre 18
transportent alors les deux égalités à la somme. »

**4.** l. 140 : « $(T_n)$ croît vers $T := \sum v_n$, et le théorème de
convergence monotone dit précisément que $T$ est le **sup** des $T_n$ : donc
$T_n \leq T$. »
→ Le théorème invoqué ne « dit » pas cela tel quel : il conclut d'une suite
croissante **et majorée**. Ici on sait $(T_n)$ *convergente* ; il faut donc la
chaîne : convergente ⟹ bornée (ch. 18, §3), puis convergence monotone
($T_n \to \sup$), puis **unicité de la limite** pour identifier $T$ au sup. La
même invocation compressée revient l. 190 et l. 230 (« c'est leur sup ») — la
justifier ici les couvre toutes.
→ Proposition : « $(T_n)$ croît vers $T := \sum v_n$ — et, comme toute suite
convergente, elle est bornée (chapitre 18) : la convergence monotone la fait
donc tendre vers le sup de ses termes, que l'unicité de la limite identifie à
$T$. Ainsi $T_n \leq T$. »

**5.** l. 134 (énoncé de comparaison : « alors $\sum u_n$ converge ») contre
l. 153 (« et sa somme est $\leq 1 + 1 = 2$ ») et l. 190
(« $\sum_{n\ge1}\tfrac{1}{n!} \leq \sum_{n\ge1}\tfrac{1}{2^{\,n-1}}$ »)
→ Le théorème démontré conclut la seule *convergence*, mais la page utilise
deux fois le bonus « et $\sum u_n \leq \sum v_n$ ». L'ingrédient est dans la
preuve ($S_n \leq T$) ; il manque la ligne « passage à la limite ».
→ Proposition, à la fin de l'encart de comparaison : « — et, en passant à la
limite dans $S_n \leq T$ (chapitre 18), la somme elle-même vérifie
$\sum u_n \leq T$ : ce bonus servira deux fois. »

**6.** l. 170 : « — dite *semi-convergente*, comme $\sum \tfrac{(-1)^{n+1}}{n}$ — »
→ Qualifier cette série de semi-convergente affirme qu'elle **converge** — fait
jamais démontré dans le cours (le critère des séries alternées n'existe pas en
amont) ni couvert par la référence, qui ne vise que le théorème de
réarrangement. Un exemple non étayé dans un encart par ailleurs scrupuleux.
→ Proposition minimale (étendre la citation, l'encart étant déjà sous le régime
« cité sans preuve ») : « comme $\sum \tfrac{(-1)^{n+1}}{n}$ — dont la
convergence, elle aussi citée sans preuve, se démontre par suites adjacentes des
sommes partielles paires et impaires (chapitre 18) — ».

**7.** l. 66 : « $0 \leq |q|^n = \frac{1}{a^n} < \frac{1}{nh}$ » ; l. 209 :
« $R_n \leq \frac{1}{(n+1)!}\cdot\frac{1}{1 - \frac{1}{n+1}} = \cdots =
\frac{1}{n\cdot n!}$ »
→ Deux quantifications manquantes : en l. 66, le majorant $\tfrac{1}{nh}$ n'est
pas défini pour $n = 0$ (division par zéro) ; en l. 209, la raison
$\tfrac{1}{n+1}$ n'est $< 1$ et la division par $n$ licite que pour $n \geq 1$.
Les usages ultérieurs ($R_q$ avec $q \geq 2$, $R_7$) respectent la contrainte,
mais elle n'est écrite nulle part.
→ Proposition : ajouter « (pour $n \geq 1$) » après la formule l. 66, et ouvrir
l'encart du reste par « Le reste après le rang $n \geq 1$ est… » (l. 203).

**8.** l. 35 : « Tous les termes intermédiaires s'annulent deux à deux (c'est le
**télescopage**) » ; l. 121 : « En empilant $k$ paquets : $S_{2^{k}} = 1 +
\sum_{j=1}^{k}\big(\cdots\big) \geq 1 + k\cdot\frac12$ »
→ Ces manipulations de sommes finies (annulation en chaîne ; découpe de
$S_{2^k}$ en blocs et empilement) sont des récurrences jamais énoncées. Le cours
s'est donné un précédent exprès : ch. 12, même identité géométrique, avec la
clause « une récurrence sur $p$ la redémontre terme à terme pour le scrupule ».
→ Proposition : l. 35, ajouter « — une récurrence sur $n$ le redémontre terme à
terme, comme au chapitre 12 » ; l. 121, ajouter « — l'empilement est une
récurrence sur $k$ : $S_{2^{k+1}} = S_{2^k} + (\text{paquet } k{+}1)$, et
chaque paquet pèse au moins $\tfrac12$ ».

**Passe A : 8 constats.**

---

## Passe B — Formations ensemblistes

**9.** l. 31 : « Soit $q \neq 1$ et $S_n = 1 + q + q^2 + \cdots + q^n =
\sum_{k=0}^{n} q^k $ »
→ Les puissances d'un **réel** n'ont jamais été formées. Le ch. 12 définit
$q^k$ *sur $\mathbb{Q}$* (« le pas “$\cdot\,q$” étant une fonction de
$\mathbb{Q}$ dans $\mathbb{Q}$ ») ; le ch. 14 les définit dans un groupe. Aucune
page amont ne pose $x^n$ pour $x \in \mathbb{R}$ — or tout le §1 (et $|q|^n$,
$a^n$, $(1+h)^n$) vit dans $\mathbb{R}$.
→ Proposition, une parenthèse à la première occurrence : « (les puissances
s'entendent comme au chapitre 12, transportées à $\mathbb{R}$ : $q^0 := 1$,
$q^{k+1} := q^k \cdot q$, le pas “$\cdot\,q$” étant une fonction
$\mathbb{R} \to \mathbb{R}$, graphe par séparation) ».

**10.** l. 179 : « $e := \sum_{n=0}^{\infty} \frac{1}{n!} = 1 + 1 + \frac{1}{2}
+ \frac{1}{6} + \frac{1}{24} + \cdots$ »
→ La **factorielle n'est définie nulle part** : aucune occurrence en amont
(vérifié par grep sur tout le cours ; le glossaire l'annonce à l'entrée
« Théorème de récursion » mais aucune page ne la pose), et la page l'utilise
sans la définir — y compris ses équations $(n+1)! = (n+1)\cdot n!$ (l. 188) et
$k! = (n+1)!\,(n+2)\cdots k$ (l. 205). Le pas dépend du rang : version « à
rang » encore.
→ Proposition, avant la l. 179 : « — la **factorielle** se définit de proche en
proche : $0! := 1$, $(n+1)! := (n+1) \cdot n!$, par la version “à rang” du
théorème de récursion (chapitres 5 et 11) — ».

**Passe B : 2 constats.**

---

## Passe C — Contrat des badges

Les badges de la page respectent l'échelle (définitions en bleu l. 25 et 81 ;
verts adossés à des preuves déroulées ou à des citations référencées l. 160 et
172). Trois constats-**frontière** :

**11.** (frontière) l. 160 : « $\sum_{n\ge1} 1/n^{2} = \pi^{2}/6$ (Euler, 1735) :
théorème avéré, cité ici hors de portée — nous n'avons encore ni $\pi$… »
→ Badge vert-citation conforme (référence externe présente), mais l'énoncé
badgé emploie $\pi$, symbole que le cours n'a pas encore construit : l'énoncé
n'est pas formulable dans le vocabulaire disponible au chapitre 19. Le badge le
reconnaît à demi (« nous n'avons encore ni $\pi$ »).
→ Proposition : préciser la destination — « ni $\pi$ (il naîtra au chapitre
23) ».

**12.** (frontière) l. 196 : « Convergence démontrée par comparaison
géométrique ; nommer cette somme $e$ est une définition. »
→ Un seul badge **vert** couvre un Résultat mixte (définition $e := \sum$ +
théorème $2 < e < 3$). Le texte du badge fait lui-même le partage des statuts —
c'est défendable — mais le ch. 5, dans la même situation, mettait deux badges
(« Deux badges, deux statuts »).
→ Proposition (optionnelle) : s'aligner sur le ch. 5 en badgeant la définition
en bleu dans le corps et le vert sur l'encadrement seul.

**13.** (frontière) l. 128 : « il faudrait de l'ordre de $10^{43}$ termes pour
que la somme dépasse seulement $100$ »
→ Affirmation notable chiffrée sans badge (l'ordre de grandeur est exact :
$e^{100-\gamma} \approx 1{,}5\cdot10^{43}$). Le texte désamorce honnêtement
(« que nous ne prouverons donc pas ici »), mais le contrat « chaque affirmation
notable porte un badge » plaiderait pour un vert-citation avec référence, ou une
formulation encore plus ouvertement imagée.

**Passe C : 3 constats (tous frontière).**

---

## Passe D — Vocabulaire et cohérence

**14.** l. 158 : « Nous savons *qu'*elle converge ; sa valeur est un trésor pour
plus tard. »
→ Annonce non tenue : aucun chapitre aval ne calcule $\pi^2/6$ (vérifié par
grep — ni `exponentielle`, ni `integrale`, ni la partie VI n'y reviennent). Dans
ce cours, « pour plus tard » promet une échéance interne (cf. « la partie III
s'en servira », « soldée en partie V »…).
→ Proposition : « sa valeur est un trésor — hors du parcours de ce cours. »

**15.** l. 236 : « Mais **aucun entier n'habite entre $0$ et $1$** :
contradiction. » (et l. 222 : « Comme $2 < e < 3$, $e$ n'est pas entier »)
→ Le pivot final de la preuve-bijou est un slogan sans justification ni
pointeur, alors que l'outil existe et est même « soldé » en amont : ch. 6,
« $z > 0 \Rightarrow z \geq 1$ » (paquet ordre × multiplication de
$\mathbb{Z}$), transporté par les plongements
$\mathbb{Z} \hookrightarrow \mathbb{Q} \hookrightarrow \mathbb{R}$ (ch. 7-8).
→ Proposition, une parenthèse l. 236 : « (un entier $x > 0$ vérifie $x \geq 1$
— chapitre 6, transporté par les plongements) ».

**16.** l. 17 : « la <Prereq …>récurrence</Prereq> légitime toute somme finie »
→ Confusion récurrence/récursion que le ch. 5 s'est donné pour mission de
dissiper : ce qui légitime la *définition* d'une somme finie est le théorème de
**récursion** (la l. 23 le nomme d'ailleurs correctement).
→ Proposition : « le théorème de récursion légitime toute somme finie » (même
lien).

Vérifications sans constat : « les trois du chapitre précédent » (l. 64) répond
exactement au « Trois faits d'usage constant » du ch. 18 ✓ ; « règle des
signes » (l. 64) disponible (ch. 6 atelier + paquet ordre×multiplication, ch. 7,
raccords du ch. 8) ✓ ; « seconde preuve d'irrationalité du cours » (l. 218)
exact — la diagonale du ch. 12 ne nomme aucun irrationnel — et « argument de
parité » conforme au ch. 8 ✓ ; entrées de glossaire « Série » et « Nombre e »
cohérentes avec la page (Euler premier prouveur, preuve de Fourier) ✓ ; dates
(Oresme ~1350, Euler 1735, Riemann 1854, Fourier 1815) plausibles et
cohérentes ✓ ; description du frontmatter conforme au contenu ✓.

**Passe D : 3 constats.**

---

## Passe E — Auto-contrôle

Candidats examinés puis **écartés** (faux positifs évités) :

- « $|q|^n \to 0$ donc $q^n \to 0$ » (l. 68) : immédiat par définition
  ($|q^n - 0| = |q|^n$), pas de lemme à réclamer.
- Décalage $(S_{n-1})$ (l. 106) : l'argument « rang décalé d'un cran » est
  modelé au ch. 18 (Héron, étape 3) — une glose suffirait, voir style.
- Formation des suites $(u_n^\pm)$, de l'ensemble $\{T_n\}$ pour le sup :
  pratique constante et déjà auditée du ch. 18 (séparation avec le graphe en
  paramètre), rien de nouveau à exiger ici.
- Compte « aux trois du chapitre précédent », « servira à bien plus » (l. 215) :
  conformes.
- Bernoulli en encart « rappel » alors qu'il est nouveau : le ch. 18 fait de
  même pour l'inégalité triangulaire — pratique établie du cours.

**Passe E : 0 constat nouveau** (les mentions « frontière » des passes C et D
sont signalées comme telles).

---

## Points de style (aucune correction exigée)

- Badge l. 74 : le renvoi « la condition nécessaire du §3 » cite un résultat
  démontré *plus bas* sur la page (non circulaire, explicite) ; « — démontrée
  plus bas, indépendamment — » lèverait toute hésitation.
- l. 115 : « paquets **dyadiques** » — gloser « (découpage par puissances de
  2) », le mot n'apparaît nulle part ailleurs dans le cours.
- l. 106 : ajouter la glose du ch. 18 « (rang décalé d'un cran) » pour
  $S_{n-1} \to S$.
- l. 190 : la notation $\sum_{n\ge1}\tfrac{1}{n!}$ est employée dès la première
  phrase alors que la convergence n'est acquise qu'à la dernière — l'ordre est
  rhétorique, tous les ingrédients étant présents.
- l. 29 : « suite géométrique » est nommée sans définition formelle — l'objet
  est explicite dans la formule qui suit, simple remarque.

---

## Priorités

1. **Constat 2** (l. 213) : « d'où $e = 2{,}71828\ldots$ » ne découle pas des
   bornes établies — seule inférence *invalide en l'état* de la page, sous
   encart de calcul ; correctif d'une phrase (minorer $R_7$ par ses deux
   premiers termes).
2. **Constat 10** (l. 179) : la factorielle, opération centrale du chapitre,
   n'est définie nulle part dans le cours — une ligne de définition (récursion
   « à rang »).
3. **Constat 9** (l. 31) : les puissances d'un réel ne sont jamais formées
   (ch. 12 ne couvre que $\mathbb{Q}$) — une parenthèse à la première
   occurrence.
4. **Constat 1** (l. 23) : sommes partielles = récursion « à rang », scrupule
   que le cours s'impose aux ch. 11-12 et que cette page omet.
5. **Constat 6** (l. 170) : la convergence de $\sum (-1)^{n+1}/n$ est affirmée
   (« semi-convergente ») sans preuve ni référence — étendre la citation.
6. **Constats 4 et 5** (l. 140, 153, 190, 230) : l'invocation compressée
   « convergence monotone ⟹ sup » et le bonus de comparaison
   $\sum u_n \leq \sum v_n$ — deux phrases les soldent pour toute la page.
7. **Constats 3, 7, 8, 15, 16 et 14** : correctifs d'une ligne chacun
   (linéarité/décalage des séries au §2 ; « $n \geq 1$ » aux l. 66 et 203 ;
   scrupules de récurrence sur les sommes finies ; pointeur ch. 6 pour « aucun
   entier entre 0 et 1 » ; récursion au lieu de récurrence l. 17 ; « trésor »
   sans échéance interne l. 158).

Bilan : 16 constats (8 en A, 2 en B, 3 en C — tous frontière —, 3 en D), aucun
ne remettant en cause la couleur d'un badge ; la seule faute de fond est le
constat 2 (décimales de $e$ annoncées au-delà de ce que l'encadrement démontré
autorise). Deuxième tour des cinq passes : rien de nouveau.
