# Relecture — Chapitre 18 « Suites et limites » (`partie-v/suites-limites.mdx`)

Rapport autonome. Méthode : cinq passes (A trace des dépendances, B formations
ensemblistes, C contrat des badges, D vocabulaire/cohérence, E auto-contrôle),
bouclées jusqu'à épuisement. Corrections ciblées uniquement, dans la voix du cours.

---

## Passe 0 — Provenance

SHA du dépôt (`git rev-parse HEAD` dans `/home/sfaurite/projets/cqfd`) :
**`2330a69723d903d1a4b48e2871bb4980e58bb811`**

Fichiers lus intégralement :

| Fichier | Lignes | Premier titre de section |
|---|---|---|
| `src/pages/maths/partie-v/suites-limites.mdx` (cible) | 310 | « L'analyse commence — et elle ne coûte aucun axiome » |
| `src/pages/maths/partie-ii/reels-dedekind.mdx` | 395 | « Le dernier pas : combler les trous de ℚ » |
| `src/pages/maths/partie-i/relations-fonctions.mdx` | 150 | « Relier les objets entre eux » |
| `src/pages/maths/partie-ii/rationnels.mdx` | 215 | « La division en attente » |
| `src/pages/maths/partie-ii/arithmetique-de-n.mdx` | 255 | « Qu'est-ce que 2 + 2 ? » |
| `src/pages/maths/partie-iv/arithmetique.mdx` | 219 | « Le plus vieux chapitre, et le plus vivant » |
| `src/pages/maths/partie-iv/groupes.mdx` | 257 | « L'algèbre, ou l'art de ne démontrer qu'une fois » |
| `src/pages/maths/methodologie.mdx` | 54 | « Les quatre niveaux » |
| `src/pages/maths/comment-lire.mdx` | 100 | « Les encadrés “Hypothèses de départ” » |
| `src/data/maths/glossary.ts` | 99 | (fichier TS, pas de section) |

Fichiers consultés par extraits ciblés (vérification de renvois numérotés du
chapitre relu — pas des dépendances `<Prereq>`) :

| Fichier | Lignes | Premier titre | Vérification |
|---|---|---|---|
| `partie-ii/complexes.mdx` | 206 | « Le scandale des “imaginaires” » | « deux positifs de même carré sont égaux » (l. 135) — **présent et démontré** |
| `partie-iii/equipotence.mdx` | 154 | « Peut-on compter l'infini ? » | fini/infini définis (l. 59), « ℕ est infini » démontré (l. 87) |
| `partie-iii/denombrables.mdx` | 170 | « Dénombrable : l'infini que l'on peut mettre en file » | version « à rang » du théorème de récursion, formée explicitement (l. 90, 158) |
| `partie-iii/diagonale-cantor.mdx` | 163 | « Tout serait-il dénombrable ? » | 2^n ≥ n+1 « récurrence immédiate » (l. 96) ; notation [0,1] posée par séparation (l. 71) |

Cohérence d'ensemble vérifiée :

- **Numérotation des chapitres** recoupée dans les deux sens : ch. 3 = relations-fonctions,
  ch. 5 = arithmétique de ℕ, ch. 7 = rationnels, ch. 8 = réels, ch. 9 = complexes,
  ch. 10 = équipotence, ch. 12 = diagonale, ch. 14 = groupes, ch. 15 = arithmétique de ℤ.
  Tous les renvois numérotés de la page cible tombent juste (« chapitre 15 » → valeur
  absolue de ℤ ; « chapitre 14 » → additivité des cardinaux finis, lemme B ; « chapitre 12 »
  → 2^k ≥ k+1 ; « chapitre 9 » → deux positifs de même carré ; « chapitre 8 » → racine de 2).
- **Renvois amont → cible** : ch. 7 annonce que l'archimédianité « garantit que les 1/n
  descendent sous tout seuil » — tenu ; le glossaire (Limite, Convergence monotone, B–W,
  Archimède) est cohérent avec le contenu de la page.
- **Chaîne de la page** : la page annonce « les séries » en chapitre suivant —
  `partie-v/series.mdx` existe.

Aucune incohérence bloquante : l'analyse peut commencer. (Note neutre : le
`gitStatus` d'ouverture de session affichait un HEAD antérieur ; le SHA
ci-dessus est celui retourné par `git rev-parse HEAD` au moment de la lecture.)

---

## Passe A — Trace des dépendances : 10 constats

**A-1.** l. 172 : « *alors $|a_n b_n| \le M |b_n| < \varepsilon$* » ; l. 182 :
« $\left| \frac{1}{v_n} - \frac{1}{\ell'} \right| = \frac{|\ell' - v_n|}{|v_n|\,|\ell'|}$ ».
— Ces deux calculs (et le produit qui s'appuie sur le lemme) utilisent la
**multiplicativité de la valeur absolue** $|xy| = |x|\,|y|$ (et sa conséquence
$|1/x| = 1/|x|$). Or la l. 42 n'établit que trois faits : $|x| \ge 0$,
$|-x| = |x|$, $|x| \le c \iff -c \le x \le c$. La multiplicativité n'est
démontrée nulle part en amont (le ch. 15 ne la donne pas non plus pour ℤ) : le
§4 entier repose sur un fait jamais établi.
→ *Proposition minimale* (l. 42) : passer de « Trois faits d'usage constant » à
« **Quatre faits** d'usage constant », en ajoutant : « et $|xy| = |x|\,|y|$ —
quatre cas de signes, la règle des signes de $\mathbb{R}$ faisant chaque fois le
calcul ; en particulier $|1/x| = 1/|x|$ pour $x \neq 0$, les deux membres ayant
même produit avec $|x|$. »

**A-2.** l. 180 : « *il suffit de traiter $\dfrac{1}{v_n} \to \dfrac{1}{\ell'}$
pour $\ell' \neq 0$* ». — Aucune hypothèse ne garantit $v_n \neq 0$ : si un
$v_5$ est nul, l'objet $(1/v_n)$ **n'existe pas** comme suite (l'inverse du
ch. 8 n'est défini que sur $\mathbb{R} \setminus \{0^*\}$). Le rang à partir
duquel $|v_n| > |\ell'|/2$ ne sauve pas les premiers termes.
→ *Proposition* : « Supposons de plus $v_n \neq 0$ pour tout $n$ — la suite
$(1/v_n)$ existe alors en bonne et due forme ; l'hypothèse est d'ailleurs
presque gratuite : $|v_n| > |\ell'|/2 > 0$ à partir d'un rang, comme on va le
voir. » (Chez Héron, elle est satisfaite : $x_{n+1} \ge 1$.)

**A-3.** l. 182 : « $\le \frac{2}{|\ell'|^2}\,|v_n - \ell'| \longrightarrow 0$ ». —
La conclusion est elliptique : le lemme « bornée × tend vers 0 » ne s'applique
pas (la borne $2/|\ell'|^2$ sur $1/(|v_n||\ell'|)$ n'est acquise qu'*à partir
d'un rang*, alors que le lemme exige une borne globale), et les gendarmes
n'arrivent qu'au §5. Il manque la ligne $\varepsilon$ finale.
→ *Proposition* : clore par « — et pour $\varepsilon > 0$, dès que $n$ dépasse
à la fois le rang de $|v_n| > |\ell'|/2$ et un rang où
$|v_n - \ell'| < \tfrac{\varepsilon\,|\ell'|^2}{2}$, l'exigence est tenue :
$\left|\tfrac{1}{v_n} - \tfrac{1}{\ell'}\right| < \varepsilon$. »

**A-4.** l. 226 : « *Par **croissance**, pour tout $n \ge n_0$ : $u_n \ge u_{n_0}$* » ;
même geste tacite l. 281 (« $v_n \le v_0$ », « tous les suivants le
resteraient ») et l. 304 (« $a_j \geq a_k$ … pour $j \geq k$ »). — La croissance
donnée est $u_{n+1} \ge u_n$ ; le saut à $u_n \ge u_{n_0}$ pour tout $n \ge n_0$
est une **récurrence tacite**, invoquée quatre fois dans le chapitre sans
jamais être déroulée.
→ *Proposition* (une fois, au §6, avant l'étape 3) : « Micro-lemme, qui servira
jusqu'à la fin du chapitre : si $(u_n)$ croît, alors $u_m \le u_n$ dès que
$m \le n$ — récurrence sur le témoin $k$ de $m + k = n$ : pour $k = 0$ c'est la
réflexivité, et $u_{m+k+1} \ge u_{m+k} \ge u_m$ par transitivité. (Version
décroissante symétrique.) »

**A-5.** l. 212 : « *Si $u_n \geq c$ **pour tout** $n$ et $u_n \to \ell$, alors
$\ell \geq c$* ». — Aux l. 281 et 304, ce passage à la limite est appliqué à des
inégalités qui ne valent qu'**à partir d'un rang** ($v_n - u_n \le v_N - u_N$
pour $n \ge N$ ; $a_j \ge a_k$ pour $j \ge k$) : l'énoncé du §5 est trop faible
pour ses deux derniers usages.
→ *Proposition* (l. 212, après la parenthèse sur le strict) : « Et il suffit
que l'hypothèse vaille à partir d'un rang $N$ : la même preuve par l'absurde
choisit son $u_n$ au-delà de $N$ *et* du rang de convergence. »

**A-6.** l. 269 : « *chaque $x_n$ dépasse $\sqrt2$ (…), **donc** tout minorant
rationnel $m$ vérifie $m \leq \sqrt2$* ». — Non-sequitur : de « chaque $x_n$
dépasse $\sqrt2$ », rien ne borne les minorants par $\sqrt2$ (un minorant
pourrait a priori se loger entre $\sqrt2$ et l'infimum). La vraie raison est
que $\sqrt2$ **est** l'infimum de la suite — c'est le jumeau du §6 (l. 241) qui
le dit ; et ce jumeau lui-même affirme « converge, vers $\inf\{u_n\}$ » sans
dérouler la réflexion $\inf S = -\sup(-S)$ (deux lignes jamais écrites).
→ *Proposition en deux temps.* (i) l. 241, compléter : « … converge, vers
$\inf\{u_n\}$ — car la limite $s$ de $(-u_n)$ est $\sup\{-u_n\}$, et $-s$ est
un minorant de $\{u_n\}$ ($s \ge -u_n$ donne $-s \le u_n$) que tout minorant
$m$ minore ($-m$ majore $\{-u_n\}$, donc $s \le -m$, donc $m \le -s$) : $-s$
est le plus grand minorant, et les opérations du §4 donnent $u_n \to -s$. »
(ii) l. 269, remplacer le « donc » fautif : « chaque $x_n$ dépasse $\sqrt2$ (…)
— voilà qui fera de tout rationnel sous $\sqrt2$ un minorant ; et tout minorant
rationnel $m$ vérifie $m \leq \sqrt2$, car $\sqrt2$, limite de la suite, en est
l'infimum (jumeau du §6) — le plus grand des minorants. » (Cette route évite un
quatrième usage du passage à la limite, préservant le compte « servira trois
fois » du §5.)

**A-7.** l. 267–269 : « *Une limite rationnelle $\ell$ vérifierait de même
$\ell^2 = 2$* » ; l. 273 : « *Dans $\mathbb{Q}$, le théorème … est donc FAUX* ». —
La **convergence au sens de $\mathbb{Q}$** n'est définie nulle part : la
définition $\varepsilon$–$N$ du §2 vit dans $\mathbb{R}$, et « de même »
sous-entend refaire les opérations du §4 à l'intérieur de $\mathbb{Q}$, ce qui
n'a pas été fait.
→ *Proposition* (étape 4) : « Précisons le sens des mots : converger *dans*
$\mathbb{Q}$, c'est la même définition $\varepsilon$–$N$, avec $\ell$ et les
exigences $\varepsilon$ rationnels. Le pont est immédiat : toute exigence
réelle se raffine en une exigence rationnelle (densité, ch. 8), donc une limite
au sens de $\mathbb{Q}$ est aussi une limite au sens de $\mathbb{R}$ — et
l'unicité du §3, avec l'étape 3, donnerait $\ell = \sqrt2 \notin \mathbb{Q}$. »

**A-8.** l. 92 : « *Choisissons un $n \ge N$ **pair*** » — aucune justification ;
l. 94 : « *un $n \ge N$ **impair** (il en existe, $N$ n'étant pas le dernier
entier)* » — la parenthèse ne suffit pas (exister au-delà de $N$ ne donne pas la
parité voulue).
→ *Proposition* (une ligne pour les deux étapes) : « Parmi $N$ et $N+1$, l'un
est pair et l'autre impair — si $N = 2k$, alors $N+1 = 2k+1$ ; si $N = 2k+1$,
alors $N+1 = 2(k+1)$ (le lemme de parité du ch. 8) — et tous deux sont
$\geq N$. »

**A-9.** l. 298 : « *si les deux n'en portaient qu'un nombre fini, leur réunion
$I_k$ aussi, par l'additivité des cardinaux finis du chapitre 14* ». — Le
lemme B du ch. 14 exige des ensembles **disjoints** ; or les deux moitiés
partagent leur milieu, et les deux ensembles d'indices peuvent se chevaucher
(les $n$ tels que $u_n$ tombe pile au milieu). Il faut « une réunion de deux
finis est finie », qui combine lemme 0 *et* lemme B.
→ *Proposition* : « — les deux moitiés se partagent leur milieu, mais une
réunion de deux finis reste finie : $B \setminus A \subseteq B$ est fini
(lemme 0 du chapitre 14) et $A \cup (B \setminus A)$, disjointe, retombe sur
l'additivité — ». Au passage, nommer l'objet compté : « les indices d'une
moitié $J$ forment $E_J := \{n \in \mathbb{N} : u_n \in J\}$, séparation dans
$\mathbb{N}$ » (sert aussi aux constats B-2 et D-5).

**A-10.** l. 302 : « *puis $n_1 > n_0$ avec $u_{n_1} \in I_1$ (possible : $I_1$
contient une infinité d'indices)* ». — Le pas « infini ⟹ non majoré » n'est
établi nulle part : il passe par le lemme 0 du ch. 14 (un ensemble d'indices
majoré par $n_k$ est inclus dans l'entier $n_k + 1$, donc fini).
→ *Proposition* : « (possible : un ensemble d'indices majoré par $n_k$ serait
inclus dans l'entier $n_k + 1$, donc fini — lemme 0 du chapitre 14 — alors que
$I_{k+1}$ en contient une infinité) ».

**Passe A : 10 constats.**

---

## Passe B — Formations ensemblistes : 5 constats

**B-1.** l. 247–253 (Héron) : « *$x_{n+1} = \frac{1}{2}\left( x_n + \frac{2}{x_n} \right)$* »,
puis étape 0 : « *Par récurrence : $x_0 = 1 > 0$ ; et si $x_n > 0$…* ». — Le pas
$x \mapsto \tfrac12(x + 2/x)$ **n'est pas une fonction sur $\mathbb{R}$**
(division par $x$) : le théorème de récursion du ch. 5 exige $h : X \to X$. La
récurrence de l'étape 0 porte sur une suite… qui n'existe qu'une fois la
récursion légitimée : l'argument est le bon, mais dans le mauvais ordre. C'est
le scrupule du cours lui-même (ch. 5 ; ch. 8, « le pas “$\oplus x$” est bien
une fonction » ; ch. 10, graphe de $T \mapsto g[f[T]]$).
→ *Proposition* (réécrire l'étape 0 sans en changer la substance) : « **Étape 0
— la récursion est légitime, et la suite strictement positive.** Le pas divise
par $x_n$ : appliquons le théorème de récursion sur l'ambiant
$X := \{x \in \mathbb{R} : x > 0\}$ (séparation dans $\mathbb{R}$), germe $1$,
pas $h : x \mapsto \tfrac12\!\left(x + \tfrac2x\right)$ — dont le graphe
$\{(x, y) \in X \times X : y = \tfrac12(x + 2/x)\}$ se forme par séparation,
l'inverse étant défini sur $\mathbb{R}^*$ (ch. 8). Et $h$ envoie bien $X$ dans
$X$ : si $x > 0$, alors $\tfrac2x > 0$, et la moitié d'une somme de deux
positifs est $> 0$. La suite vit donc dans $X$ tout entière : chaque division
est licite. »

**B-2.** l. 298 : « *On itère : $I_k$ de longueur $\tfrac{b-a}{2^k}$* » et
l. 302 : « *c'est le théorème de récursion, une fois encore, qui légitime la
construction de proche en proche* ». — Deux défauts. (i) La suite d'intervalles
n'est jamais **formée** : la dichotomie est une récursion dont le pas doit être
une fonction. (ii) L'extraction cite la récursion *simple* du ch. 5, alors que
son pas dépend du rang ($n_{k+1}$ dépend de $n_k$ **et** de $I_{k+1}$) : il
faut la version « **à rang** », celle que les ch. 11–12 nomment et forment
explicitement (couple qui évolue, graphe par séparation).
→ *Proposition.* (i) Après la règle explicite : « Formons ce que “on itère”
promet : la suite des extrémités $k \mapsto (a_k, b_k)$ naît du théorème de
récursion sur $X := \{(x, y) \in \mathbb{R}^2 : x \le y\}$, de germe $(a, b)$
et de pas $(x, y) \mapsto (x, m)$ si $E_{[x, m]}$ est infini, $(m, y)$ sinon —
$m := \tfrac{x+y}2$ —, graphe par séparation dans $X \times X$, la suite $u$ en
paramètre ; et $I_k := [a_k, b_k]$. » (ii) À l'extraction : « … et c'est le
théorème de récursion — dans sa version “à rang” du chapitre 5, celle des
chapitres 11 et 12, le couple $(k, n_k)$ évoluant — qui légitime la
construction de proche en proche. »

**B-3** *(léger)*. l. 54 : « *si $\mathbb{N}$ était majoré dans $\mathbb{R}$, il
aurait une borne supérieure $s$* ». — La partie de $\mathbb{R}$ à laquelle la
complétude s'applique n'est pas formée ($\mathbb{N}$ n'est une partie de
$\mathbb{R}$ que via les identifications). Le ch. 8 a formé exactement cet
ensemble : $S_x$, séparation dans $\mathbb{R}$ avec le graphe de
$n \mapsto n \cdot x$ en paramètre.
→ *Proposition* : « si $\mathbb{N}$ était majoré dans $\mathbb{R}$ —
c'est-à-dire si l'ensemble $S_1$ des multiples $n \cdot 1$, formé par
séparation au chapitre 8 (§6), l'était — il aurait une borne supérieure $s$… »

**B-4.** §4 et suite : $(u_n + v_n)$, $u_n v_n$, $(-u_n)$, $v_n - u_n$, les
suites constantes, les décalées $(x_{n+1})$, la suite $(-1)^n$ — aucune de ces
suites fabriquées n'est **formée** (graphe, totalité), alors qu'une suite « EST
une fonction » (§1) et que le ch. 7 pose le geste (« graphe par séparation …
nous ne le redirons pas à chaque fois »).
→ *Proposition* (un mot de charpente unique, en tête du §4) : « Mot de
charpente, une fois pour toutes : les suites que nous fabriquons — somme,
produit, opposée terme à terme, suite constante, suite décalée
$n \mapsto u_{n+1}$ — sont des fonctions en bonne et due forme : graphes par
séparation dans $\mathbb{N} \times \mathbb{R}$, les opérations de $\mathbb{R}$
(ch. 8) et les suites de départ en paramètres. Deux conventions au passage :
une suite définie à partir du rang $1$, comme $\tfrac1n$, est la fonction sur
$\mathbb{N}$ qui l'accompagne une fois décalée — et la convergence ignore le
décalage : si $u_n \to \ell$, alors $u_{n+1} \to \ell$ (le même $N$ sert,
$n \ge N$ donnant $n + 1 \ge N$), et réciproquement. Nous ne le redirons pas. »

**B-5.** l. 297 : « *Soit $u_n \in [a, b]$ pour tout $n$* » — la notation
$[a,b]$ (et la « longueur ») n'est posée nulle part ; le ch. 12 a posé $[0,1]$
localement, par séparation, précisément parce qu'elle n'existait pas.
→ *Proposition* (première ligne de l'encart B–W) : « — notation posée ici,
le geste du chapitre 12 : $[a, b] := \{x \in \mathbb{R} : a \le x \le b\}$,
séparation dans $\mathbb{R}$, et sa *longueur* est $b - a$ — ».

**Passe B : 5 constats.**

---

## Passe C — Contrat des badges : 3 constats

**C-1.** l. 42 : « *<Badge niveau="demontre">Définition par totalité de l'ordre,
propriétés par disjonction de cas.</Badge>* ». — Un badge **vert** dont le
libellé commence par « Définition » : la définition de $|x|$ est rangée sous le
badge des théorèmes. Le contrat est net (« les DÉFINITIONS sont bleues »), et
le ch. 5 fournit le moule du double statut (« la *définition* est posée —
admis —, sa *légitimité* est démontrée »).
→ *Proposition* : scinder — « <Badge niveau="admis">Définition : les deux cas
s'excluent et s'épuisent, l'ordre de $\mathbb{R}$ étant total.</Badge>
<Badge niveau="demontre">Les quatre faits, par disjonction de cas.</Badge> »
(« quatre » : voir A-1).

**C-2.** l. 291 : « *Démontré par dichotomie (**esquisse détaillée**
ci-dessous)* » contre l. 306 : « ***Preuve complète**, déterministe* ». — Les
deux badges du même théorème se contredisent sur la nature de ce qui est
offert. Après les correctifs A-9, A-10 et B-2, l'encart est une preuve.
→ *Proposition* : l. 291, écrire « Démontré par dichotomie (preuve ci-dessous),
sans axiome du choix. »

**C-3** *(léger)*. l. 281 : la définition « *Deux suites … sont **adjacentes**
si…* » est fondue dans un paragraphe dont l'unique badge est vert (« Démontré
via la convergence monotone ») : la définition n'a pas sa marque bleue —
contrairement à l'usage de la page (§1, §2) et du cours.
→ *Proposition* : insérer après la définition
« <Badge niveau="admis">Définition — un nom pour une paire de suites en
tenaille.</Badge> », le badge vert existant gardant la portée du théorème.
(Les définitions créées par D-1 et D-2 recevront de même leur badge bleu.)

**Passe C : 3 constats.**

---

## Passe D — Vocabulaire et cohérence : 6 constats

**D-1.** l. 289 : « *$(u_n)$ admet une **sous-suite** convergente* ». — Le terme
« sous-suite » n'est défini nulle part en amont (l'entrée de glossaire
« Théorème de Bolzano–Weierstrass » renvoie à cette page même : elle ne compte
pas), et l'énoncé encadré en dépend.
→ *Proposition* (avant le Résultat) : « Un mot d'abord : une **sous-suite** de
$(u_n)$ est une suite $k \mapsto u_{\varphi(k)}$ où
$\varphi : \mathbb{N} \to \mathbb{N}$ est strictement croissante — la composée
$u \circ \varphi$, fonction en bonne et due forme (ch. 3). <Badge
niveau="admis">Définition : on ne garde que certains termes, dans l'ordre.</Badge> »

**D-2.** l. 140 (« *toute suite convergente est **bornée*** »), l. 172, l. 289 :
« bornée » n'est jamais défini pour une suite — pas plus que « minorée »
(l. 241) ; le §6 définit « majorée » entre parenthèses, seule des trois.
→ *Proposition* (l. 140) : « — une suite est **bornée** s'il existe $M$ avec
$|u_n| \le M$ pour tout $n$ ; *minorée* et *majorée* se disent comme pour les
parties (ch. 8) — » ; et dans l'encart B–W, une ligne de pont : « bornée
signifie $|u_n| \le M$, c'est-à-dire $u_n \in [-M, M]$ (l'équivalence du
quatrième fait de la valeur absolue) : soit donc $u_n \in [a, b]$… »

**D-3.** l. 140 : « *(inégalité triangulaire, **ci-dessous**)* ». — Elle est
**au-dessus** (rappel des l. 110–116). Renvoi inversé.
→ *Proposition* : « (inégalité triangulaire, ci-dessus) ».

**D-4.** l. 267 : « *deux positifs de même carré sont égaux (chapitre 9)* » —
exact (complexes, corollaire du module, démontré intégralement), mais sans lien
alors que la page lie ses autres renvois.
→ *Proposition* : « (<Prereq href="/maths/partie-ii/complexes">chapitre 9</Prereq>) ».

**D-5.** l. 298 : « *contient $u_n$ pour une **infinité** d'indices (tous)* ». —
« Infini » au sens technique (ch. 10 : non équipotent à un entier) porte toute
la dichotomie, et « (tous) » utilise « $\mathbb{N}$ est infini » (démontré
ch. 10) ; ni la notion ni le fait ne sont liés.
→ *Proposition* : « pour une <Prereq
href="/maths/partie-iii/equipotence">infinité</Prereq> d'indices (tous —
$\mathbb{N}$ est infini, chapitre 10) ».

**D-6** *(léger)*. l. 102 : « *$(-1)^n$ **diverge*** » — le verbe n'est jamais
défini.
→ *Proposition* (l. 100, fin de l'étape 5) : « Donc aucun $\ell$ ne convient —
la suite ne converge vers rien : on dit qu'elle **diverge**. »

**Passe D : 6 constats.**

---

## Passe E — Auto-contrôle : 0 constat ferme, 5 signalements « frontière »

Chaque constat ci-dessus a été relu contre le texte complet du passage avant
émission. Candidats **rejetés** comme faux positifs :

- Le renvoi *en avant* à l'inégalité triangulaire (l. 96, « voir ci-dessous ») :
  signalé honnêtement, et le rappel se démontre depuis les seuls faits de la
  l. 42, déjà disponibles à cet endroit — pas un constat.
- Réclamer un outil pour l'extraction de B–W : la version « à rang » du théorème
  de récursion **est** disponible (formée aux ch. 11–12) — B-2 est une
  correction de citation, pas une dette nouvelle.
- Le compte « servira **trois** fois » (l. 212) : vérifié exact (Héron
  étape 3 ; adjacentes ; B–W). Le correctif A-6 choisit la route de l'infimum
  précisément pour ne pas le fausser. A-1 impose en revanche de corriger
  « Trois faits » en « Quatre faits » (l. 42) — inclus dans A-1/C-1.
- La formation de $S = \{u_n : n \in \mathbb{N}\}$ (l. 222) : c'est l'image
  directe $u[\mathbb{N}]$, formée par séparation au ch. 3 — licite ; voir
  frontière (2).

Signalements **frontière** (utiles, non comptés comme fautes) :

1. l. 140 : « un maximum de liste finie existe, par récurrence sur sa
   longueur » — récurrence nommée non déroulée ; précédent accepté ailleurs
   (« récurrence immédiate », ch. 12). Une ligne d'hérédité (« le plus grand
   des deux, par totalité ») fermerait tout débat.
2. l. 222 : nommer $S$ pour ce qu'il est — « l'image directe $u[\mathbb{N}]$ du
   chapitre 3 » — alignerait la page sur le scrupule du $S_x$ (ch. 8, ch. 12).
3. l. 53–57 : le rappel archimédien redémontre ce que le ch. 8 (§6) fournit
   déjà (et que le ch. 12 a redémontré aussi). Légitime pour un « rappel » ;
   une incise « déjà acquis au ch. 8, §6 — en voici la lecture directe »
   réconcilierait les trois occurrences.
4. l. 267 : « (même définition, rang décalé d'un cran) » — mécanisme nommé,
   fermé par la convention du correctif B-4.
5. §4 : deux micro-faits tacites et routiniers (une suite constante converge
   vers sa valeur ; $u_n \to \ell \iff u_n - \ell \to 0$) — une incise les
   nommerait au moment du produit.

**Passe E : 0 constat.**

Une **seconde boucle complète** des cinq passes, menée après rédaction, n'a
produit aucun constat nouveau (seuls les regroupements ci-dessus). Arrêt.

---

## Points de style (hors constats)

- Frontmatter : « Définition ε/N » vs corps « définition ε–N » — uniformiser
  sur ε–N.
- l. 241 : « dans un $\mathbb{Q}$ privé de bornes supérieures » — le
  contre-exemple exhibe un infimum manquant ; « privé de complétude » (ou
  « de bornes — supérieures comme inférieures ») serait plus exact.
- l. 118 : la notation $\lim u_n$ n'est introduite qu'en creux ; après
  l'unicité, une incise « on note désormais $\lim u_n$ cette unique limite »
  fermerait le geste.
- l. 36 : la bande $]\ell - \varepsilon, \ell + \varepsilon[$ relève du
  registre imagé avant toute notation d'intervalle — acceptable comme image ;
  après B-5, un renvoi devient possible.

---

## Priorités

1. **A-1** — la multiplicativité $|xy| = |x||y|$, fait porteur de tout le §4,
   jamais établie (avec la mise à jour « Quatre faits » et le badge C-1).
2. **A-2 + A-3** — quotient : l'objet $(1/v_n)$ peut ne pas exister ; la
   conclusion « ⟶ 0 » est elliptique.
3. **B-1 + B-2** — pas de récursion non fonctionnels (Héron sur
   $\mathbb{R}_{>0}$ ; intervalles et extraction de B–W, version « à rang ») :
   le scrupule central du cours.
4. **A-6 + A-7** — Héron, étape 4 : non-sequitur du minorant (et la réflexion
   inf/sup du jumeau), convergence « dans $\mathbb{Q}$ » non définie — c'est le
   contre-exemple obligatoire du chapitre.
5. **A-5 + A-4** — passage à la limite « à partir d'un rang » et micro-lemme de
   monotonie : chacun sert plusieurs preuves de la page.
6. **D-1 + D-2** — « sous-suite » et « bornée » : termes de l'énoncé de B–W
   sans définition amont.
7. **A-8, A-9, A-10** — sous-pas manquants ($(-1)^n$ ; réunion de finis non
   disjoints ; infini ⟹ non majoré).
8. **C-2, C-1, C-3** puis **D-3, D-4, D-5, B-3, B-5, D-6** et le style —
   cohérence des badges, renvois, notations.
