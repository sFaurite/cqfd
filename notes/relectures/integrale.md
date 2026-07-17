# Relecture — ch. 22, « L'intégrale de Riemann » (`partie-v/integrale.mdx`)

Relecture en cinq passes (A–E), méthode du pilote. Rapport autonome : provenance,
constats numérotés (citation → diagnostic → proposition minimale), points de
style, priorités.

---

## Passe 0 — Provenance

**SHA du dépôt** : `2330a69723d903d1a4b48e2871bb4980e58bb811` (branche main, arbre propre).

Fichiers lus (chemin — lignes — premier titre de section) :

| Fichier | Lignes | Premier titre |
|---|---|---|
| `src/pages/maths/partie-v/integrale.mdx` | 255 | « L'aire : la construire, pas la supposer » |
| `src/pages/maths/partie-ii/reels-dedekind.mdx` | 395 | « Le dernier pas : combler les trous de ℚ » |
| `src/pages/maths/partie-ii/arithmetique-de-n.mdx` | 255 | « Qu'est-ce que 2 + 2 ? » |
| `src/pages/maths/partie-v/suites-limites.mdx` | 310 | « L'analyse commence — et elle ne coûte aucun axiome » |
| `src/pages/maths/partie-v/continuite.mdx` | 259 | « Une fonction n'est pas un dessin » |
| `src/pages/maths/partie-v/derivation.mdx` | 234 | « La pente d'un instant » |
| `src/pages/maths/methodologie.mdx` | 54 | « Les quatre niveaux » |
| `src/pages/maths/comment-lire.mdx` | 100 | « Les encadrés “Hypothèses de départ” » |
| `src/data/maths/glossary.ts` | 99 | (fichier TS, pas de titre — glossaire du cours) |

**Cohérence d'ensemble** (renvois dans les deux sens) :

- Les cinq `<Prereq>` du corps pointent vers les cinq chapitres ci-dessus ; tous existent.
- Numérotation implicite cohérente : 8 = réels, 18 = suites, 20 = continuité, 21 = dérivée,
  22 = intégrale ; « chapitre 8, §4 » (borne inf) et « chapitre 8, §6 » (densité) existent bien
  aux sections dites ; « chapitre 25 » (dettes de choix) est le renvoi standard du cours.
- Amont → aval : `derivation.mdx` se clôt sur « le sujet du prochain chapitre : l'intégrale » ;
  `integrale.mdx` se clôt sur l'exponentielle et π (ch. 23), conforme au glossaire.
- Glossaire : « Intégrale de Riemann » et « Théorème fondamental de l'analyse » pointent vers la
  page relue et leur contenu correspond au texte. Conformément à la règle ★, ces deux entrées ne
  comptent pas comme définitions amont — la page les définit elle-même, tout est cohérent.
- Deux vérifications hors corpus, strictement limitées au dépôt local, pour éviter des faux
  positifs : (i) la formule $\sum_{k=1}^n k = \frac{n(n+1)}{2}$ n'apparaît **dans aucun** chapitre
  du cours (grep sur `src/pages/maths/`) ; (ii) `partie-v/series.mdx` (ch. 19, hors corpus) fonde
  bien les sommes finies par le théorème de récursion et déroule un télescopage. Ces deux faits
  servent aux constats A-1 et A-4.

Aucune incohérence bloquante : l'analyse peut se dérouler.

---

## Passe A — Trace des dépendances

**A-1 (ligne 76) — le renvoi de la somme de Gauss est faux : le fait n'est démontré nulle part.**
> « On utilise $\sum_{k=1}^{n} k = \frac{n(n+1)}{2}$, démontrée par récurrence au chapitre sur
> l'arithmétique de $\mathbb{N}$ »

Le chapitre `arithmetique-de-n.mdx` (relu intégralement) ne contient ni cette formule, ni aucune
somme indexée, ni même le symbole $\Sigma$ : il couvre récursion, $+$, $\times$, lois, ordre, bon
ordre, récurrence forte, descente. Un grep sur tout le cours confirme que la formule n'est
démontrée **dans aucun chapitre**. Le premier calcul de la page — le résultat vedette
$\int_0^1 x\,dx = \tfrac12$, badge vert ligne 90 « Démontré depuis la seule définition et
$\sum k = \frac{n(n+1)}{2}$ » — repose donc sur un lemme jamais établi : preuve juste appuyée sur
un renvoi vide, c'est un constat, pas un succès.
**Proposition minimale** (voix du cours) : dérouler la récurrence sur place, en remplaçant la
parenthèse fautive de l'étape 4 par :
« On utilise $\sum_{k=1}^{n} k = \frac{n(n+1)}{2}$ — récurrence immédiate, déroulons-la une fois
pour toutes : pour $n = 0$, somme vide et $\frac{0\cdot1}{2}$ valent $0$ ; et si
$\sum_{k=1}^{n} k = \frac{n(n+1)}{2}$, alors
$\sum_{k=1}^{n+1} k = \frac{n(n+1)}{2} + (n+1) = \frac{(n+1)(n+2)}{2}$. (Et donc
$\sum_{j=0}^{n-1} j = \frac{(n-1)n}{2}$.) » — et ajuster le badge de la ligne 90 en conséquence
(« …et $\sum k = \frac{n(n+1)}{2}$, récurrence déroulée à l'étape 4 »).

**A-2 (lignes 205, 239) — $\int_a^a f$ n'est jamais défini, mais il est utilisé.**
> « **Étape 3.** En $x = a$ : $F(a) = \int_a^a f = 0$ »

La définition de §1 exige une subdivision $a = x_0 < \dots < x_n = b$, donc $a < b$ : pour $a = a$,
aucune subdivision n'existe et $\underline{I}$, $\overline{I}$ sont des bornes sur l'ensemble
vide — l'écriture $\int_a^a f$ n'a pas de sens dans l'appareil de la page. Or elle porte :
(i) la valeur $F(a)$ dans le corollaire (étape 3) ; (ii) la définition même de $F(x) = \int_a^x f$
au point $x = a$ ; (iii) les cas limites de Chasles (« pour $a \le c \le b$ », qui autorise
$c = a$ ou $c = b$, où le scindement « une subdivision passant par $c$ » dégénère) ; (iv) le cas
$x + h = a$ de l'étape 0 du TFA. L'étape 0 pose la convention des bornes renversées mais pas celle
des bornes égales.
**Proposition minimale** : compléter l'étape 0 : « posons aussi $\int_u^u f := 0$ — la tranche de
largeur nulle ne porte aucune aire ; avec elle, Chasles vaut y compris pour $c = a$ ou $c = b$, et
$F(a) = 0$ ». (Le badge bleu de l'étape 0 couvre alors deux conventions, ce qui règle du même coup
le compte du titre — voir D-5.)

**A-3 (ligne 186) — l'intégrabilité de $|f|$ est présupposée, jamais établie ni déclarée.**
> « **Valeur absolue.** De $-|f| \le f \le |f|$, la croissance donne
> $-\int|f| \le \int f \le \int|f|$ »

La croissance (démontrée trois lignes plus haut) s'applique à des **fonctions intégrables** — c'est
le chapeau du §5 (« Pour toutes fonctions intégrables sur $[a,b]$ »). Appliquée aux couples
$(-|f|, f)$ et $(f, |f|)$, elle exige que $|f|$ soit intégrable : ce fait n'est ni démontré, ni
déclaré routinier, ni cité — et il n'est pas gratuit (l'argument standard passe par l'oscillation :
$M_k(|f|) - m_k(|f|) \le M_k(f) - m_k(f)$). Le badge vert de la ligne 190 (« Démontré. ») couvre
donc un énoncé dont un maillon n'est dans aucun des trois abris — voir C-5.
**Proposition minimale** : insérer avant la ligne « Valeur absolue » : « — en supposant $|f|$
intégrable elle aussi : c'est automatique pour $f$ continue ($|f| = |\cdot| \circ f$, composée de
continues, et $\big||x|-|y|\big| \le |x-y|$ par examen des signes) ; pour $f$ intégrable
quelconque, l'oscillation de $|f|$ sur chaque morceau est majorée par celle de $f$ — vérification
de même nature que le lemme de la tenaille, que nous déclarons sans la dérouler. » — et faire dire
au badge cette facture exacte.

**A-4 (lignes 30, 74, 110, 162, 182, 205) — l'algèbre des sommes finies n'est ni fondée ni renvoyée.**
> « $S(D,\sigma) = \sum_k 1\cdot(x_k - x_{k-1}) = b - a = 1 $ » ;
> « $\varepsilon' \sum_{k=1}^{n}(x_k - x_{k-1}) = \varepsilon'(b-a)$ »

La page manipule des sommes finies (linéarité terme à terme, comparaison, réindexation
$\sum_{k=1}^n(k-1) = \sum_{j=0}^{n-1} j$, homogénéité, et deux fois le **télescopage**
$\sum(x_k - x_{k-1}) = b - a$) sans jamais dire où l'objet $\sum$ vit. Le cours le fonde en
réalité au ch. 19 (« la somme finie étant, comme toujours, définie de proche en proche par le
théorème de récursion »), qui déroule aussi un télescopage — mais la page relue n'y renvoie
jamais, et le ch. 19 n'apparaît dans aucun `<Prereq>` de la page.
**Proposition minimale** : à la première somme (ligne 30), une incise : « — sommes finies définies
de proche en proche par le théorème de récursion, comme au
<Prereq href="/maths/partie-v/series">chapitre 19</Prereq> ; leurs lois (linéarité, comparaison
terme à terme, télescopage $\sum_{k=1}^n (x_k - x_{k-1}) = x_n - x_0$) s'obtiennent par la même
récurrence — ». Une phrase suffit à solder les six usages.

**A-5 (lignes 141) — sous-pas tacites de la preuve de Heine, et un renvoi manquant.**
> « Comme $|x_{\varphi(n)} - y_{\varphi(n)}| < \tfrac{1}{\varphi(n)} \to 0$, la sous-suite
> $(y_{\varphi(n)})$ converge vers le **même** $\ell$. Par continuité de $f$ en $\ell$,
> $f(x_{\varphi(n)}) \to f(\ell)$ »

Quatre sous-pas s'invoquent tacitement, tous disponibles en amont mais non cités :
(i) $\tfrac{1}{\varphi(n)} \to 0$ exige $\varphi(n) \ge n$ — « une extraction croît au moins comme
son indice », démontré au ch. 20 (encart bornes atteintes) — puis les gendarmes ;
(ii) $y_{\varphi(n)} \to \ell$ passe par $y = (y - x) + x$, inégalité triangulaire et opérations du
ch. 18 ; (iii) « $\ell \in [a,b]$ » n'est pas dans l'énoncé encadré de Bolzano–Weierstrass — il se
récupère par passage à la limite dans les inégalités (ch. 18, §5) sur $a \le x_{\varphi(n)} \le b$ ;
(iv) « Par continuité de $f$ en $\ell$, $f(x_{\varphi(n)}) \to f(\ell)$ » est exactement le **sens
direct de la caractérisation séquentielle** (ch. 20) — le seul des deux sens qui soit de ZF pur,
ce qui mérite d'être dit ici, précisément parce que la page tient par ailleurs une comptabilité
fine du choix ; (v) la contradiction finale ($\ge \varepsilon$ contre $\to 0$) est un passage à la
limite dans les inégalités.
**Proposition minimale** : deux incises — après « $\to 0$ » : « ($\varphi(n) \ge n$, comme toute
extraction — ch. 20 — puis gendarmes ; et $\ell \in [a,b]$ par passage à la limite dans les
inégalités) » ; après « Par continuité de $f$ en $\ell$ » : « (sens direct de la caractérisation
séquentielle, ch. 20 — celui de ZF pur) ».

**A-6 (ligne 84) — les deux convergences de l'étape 6 ne sont pas justifiées.**
> « Quand $n \to \infty$, $\dfrac{n-1}{2n} \to \dfrac12$ et $\dfrac{n+1}{2n} \to \dfrac12$. »

Le passage à la limite dans les inégalités est cité, mais pas ce qui fait converger les deux
bornes ; au standard de la page (chaque sous-pas justifié), il manque un mot.
**Proposition minimale** : « — car $\tfrac{n\pm1}{2n} = \tfrac12 \pm \tfrac{1}{2n}$, avec
$\tfrac1n \to 0$ et les opérations du chapitre 18 — ».

**A-7 (ligne 49) — l'hypothèse « non vide » de la borne supérieure est passée sous silence.**
> « Puisque les sommes inférieures forment un ensemble majoré, elles ont une borne supérieure »

Le théorème du ch. 8 exige « non vide **et** majorée ». Non-vacuité vraie mais non dite : il faut
au moins une subdivision.
**Proposition minimale** : « forment un ensemble **non vide** (la subdivision à deux points
$a < b$ en témoigne) et majoré ».

**A-8 (ligne 156) — l'existence d'une subdivision de pas $< \delta$ invoque Archimède tacitement.**
> « Choisissons $\sigma$ dont tous les morceaux ont une largeur $< \delta$ (une subdivision
> régulière avec $n$ assez grand convient). »

« $n$ assez grand » = $n > \tfrac{b-a}{\delta}$, c'est l'archimédianité (rappelée au ch. 18).
**Proposition minimale** : « (une subdivision régulière convient : l'archimédianité — ch. 18 —
fournit $n > \tfrac{b-a}{\delta}$, donc un pas $\tfrac{b-a}{n} < \delta$) ».

**A-9 — signalement-frontière : $a < b$ n'est jamais posé.** La définition des subdivisions
l'impose implicitement ($x_0 < x_n$), et l'étape « $\varepsilon' = \varepsilon/(b-a)$ » (ligne 152)
divise par $b - a$. Tout est correct si l'on convient qu'un segment $[a,b]$ de ce chapitre vérifie
$a < b$ — un mot au §1 (« Fixons $a < b$ et $f : [a,b] \to \mathbb{R}$ bornée ») fermerait la
porte. Frontière : aucune preuve n'est fausse, mais la lettre du texte ne le dit nulle part.

**Passe A : 8 constats (+ 1 signalement-frontière A-9).**

---

## Passe B — Formations ensemblistes

**B-1 (lignes 26, 40, 49) — ni l'ensemble des sommes de Darboux ni l'objet « subdivision » ne sont
formés ; et l'union $\sigma_1 \cup \sigma_2$ est illicite au pied de la lettre.**
> « Une **subdivision** $\sigma$ de $[a,b]$ est une suite finie $a = x_0 < x_1 < \dots < x_n = b$ » ;
> « $\sigma^* = \sigma_1 \cup \sigma_2$ leur raffinement commun » ;
> « Puisque les sommes inférieures forment un ensemble majoré »

Trois scrupules que le cours honore partout ailleurs (cf. $S_x$ au ch. 8, formé par séparation
avec ambiant nommé) : (i) l'ensemble $\{s(f,\sigma) : \sigma\}$ sur lequel on prend le sup n'est
jamais formé — il faut un ambiant pour les $\sigma$ et le graphe de $\sigma \mapsto s(f,\sigma)$ ;
(ii) une subdivision est définie comme *suite*, mais la ligne 40 prend l'**union** de deux suites,
opération qui n'a de sens direct que pour des *ensembles* de points (l'union de deux suites
croissantes n'est pas une suite : il faudrait retrier) ; (iii) le sup se prend donc sur un ensemble
dont l'existence est affirmée, pas construite.
**Proposition minimale** (une retouche à la ligne 26 et une phrase après la ligne 47) : définir
« une subdivision de $[a,b]$ est une **partie finie** de $[a,b]$ contenant $a$ et $b$ — qu'on
énumère en croissant $a = x_0 < \dots < x_n = b$, l'ordre total de $\mathbb{R}$ s'en chargeant » ;
puis : « Ces subdivisions forment un ensemble — séparation dans $\mathcal{P}([a,b])$, “fini” au
sens de la partie III — ; à chacune, les sommes finies du chapitre 19 associent $s(f,\sigma)$ et
$S(f,\sigma)$, et les graphes $\sigma \mapsto s(f,\sigma)$, $\sigma \mapsto S(f,\sigma)$ se forment
par séparation dans (subdivisions) $\times\, \mathbb{R}$ ; l'ensemble des sommes inférieures est
alors l'image de ce graphe, une séparation dans $\mathbb{R}$. » Avec cette version, l'union
$\sigma_1 \cup \sigma_2$ de la ligne 40 devient licite telle quelle.

**B-2 — frontière : le graphe de $F$.** $F(x) = \int_a^x f$ (ligne 203) est une fonction sur
$[a,b]$ ; son graphe $\{(x,v) \in [a,b] \times \mathbb{R} : v = \underline{I}(f, [a,x])\}$ se forme
par séparation, l'unicité venant de $\underline{I} = \overline{I}$. Rien de faux, rien d'écrit non
plus ; une demi-phrase (« fonction dont le graphe se forme par séparation dans
$[a,b] \times \mathbb{R}$, l'intégrale étant unique ») suffirait. Frontière, la page étant déjà
dense à cet endroit.

**Passe B : 1 constat (+ 1 frontière B-2).**

---

## Passe C — Contrat des badges

**C-1 (ligne 225) — le badge du théorème fondamental invoque les « gendarmes » que la preuve
désavoue explicitement.**
> Badge : « Démontré : encadrement par bornes atteintes + gendarmes. » —
> mais ligne 219 : « (Aucun « théorème des gendarmes pour les fonctions » n'a été nécessaire — le
> cours ne l'a établi que pour les suites : l'argument ε-δ direct suffit […]) »

Le badge contredit la preuve qu'il couvre *et* la description du frontmatter (« démontré en ε-δ
direct »). La facture d'un badge doit décrire ce qui est réellement démontré au-dessus de lui.
**Proposition minimale** : « Démontré : encadrement par bornes atteintes + ε-δ direct (pas de
gendarmes pour les fonctions — le cours ne les a que pour les suites). »

**C-2 (ligne 176) — l'abri « routinier » de la linéarité/Chasles n'a pas de modèle déroulé pour
son mécanisme le plus délicat, l'échange inf/sup.**
> « un facteur $\alpha < 0$ **échange** inf et sup. Routinières au sens du contrat — le mécanisme
> est celui du lemme de la tenaille, aucune idée neuve »

Le contrat n'admet « routinier » que si un modèle **de même nature** est déroulé. Le mécanisme des
raffinements l'est (lemme de la tenaille, sur la page) et le jeu d'ε sur un sup l'est en amont
(ch. 18, convergence monotone, étape 2). Mais l'échange inf/sup sous un facteur négatif — que le
badge désigne lui-même comme le point non gratuit — n'a de modèle déroulé nulle part dans le
corpus (le ch. 18 dit « appliquez le théorème à $(-u_n)$ » sans dérouler non plus).
**Proposition minimale** : dérouler l'échange en une ligne dans le badge ou juste avant :
« ($m$ minore $-f$ sur un morceau si et seulement si $-m$ majore $f$ : donc
$\inf(-f) = -\sup f$, et le facteur $\alpha < 0$ échange bien $m_k$ et $M_k$ — une ligne, le reste
est la tenaille) ».

**C-3 (lignes 125–127, 229) — deux définitions sans badge bleu.**
> « La **continuité uniforme** déplace le $\delta$ **avant** le $\forall x$ » ;
> « Appelons **primitive** de $f$ toute fonction $G$ dérivable telle que $G' = f$ »

La continuité uniforme est *la* définition nouvelle du chapitre (les ch. 20 et 21 badgent en bleu
leurs définitions homologues, ε-δ et dérivée) ; « primitive » est une définition nue en plein
texte. Ni l'une ni l'autre ne porte de badge. (Les définitions auxiliaires du §1 — subdivision,
sommes de Darboux, raffinement — peuvent être considérées comme couvertes par le badge bleu du
Résultat ligne 55, mais un badge après la ligne 127 et un après la ligne 229 alignent la page sur
la taxonomie du cours.)
**Proposition minimale** : après la formule de la ligne 127 :
`<Badge niveau="admis">Définition — un seul δ pour tout l'intervalle ; c'est l'ordre des
quantificateurs qui change, rien d'autre.</Badge>` ; après la ligne 229 :
`<Badge niveau="admis">Définition — le théorème ci-dessus vient d'exhiber la première :
F elle-même.</Badge>`.

**C-4 (ligne 146) — le badge de Heine tait le cadre ZF+AC$_\omega$ que sa propre preuve paie.**
> « Heine démontré par l'absurde via Bolzano–Weierstrass. »

Le paragraphe « Honnêteté » (ligne 143) dit tout, exactement et à la bonne place — mais le badge,
lui, ne porte pas la facture, alors que le précédent du cours la porte (ch. 20, bornes atteintes :
« Démontré dans ZF+AC$_\omega$ »).
**Proposition minimale** : « Heine démontré par l'absurde via Bolzano–Weierstrass — dans
ZF+AC$_\omega$ pour cette preuve-ci (dette de méthode ci-dessus, soldée au ch. 25). »
*Frontière, au sein du même encart* : « des preuves sans choix existent, qui désignent des témoins
rationnels canoniques » est une affirmation sans preuve ni référence ; le précédent du ch. 20
(« une variante purement par borne supérieure l'évite ») l'admet au même degré d'informalité — à
signaler, pas à corriger.

**C-5 (ligne 190) — badge vert dont la portée excède ce qui est démontré au-dessus.**
> « Démontré. La positivité est le pivot du théorème fondamental. »

Ce badge couvre les trois énoncés de l'encart, dont $|\int f| \le \int |f|$, qui repose sur
l'intégrabilité de $|f|$ — hors des trois abris tant que A-3 n'est pas réglé. C'est la déclinaison
« badge » du constat A-3 : une seule correction (celle d'A-3) solde les deux, à condition que le
badge énonce la facture (« …la valeur absolue sous l'hypothèse d'intégrabilité de $|f|$, déclarée
ci-dessus »).

**Passe C : 5 constats.**

---

## Passe D — Vocabulaire et cohérence

**D-1 — frontière : « sous-suite » et $\varphi$ jamais définis en amont.**
> (ligne 141) « elle admet une sous-suite $(x_{\varphi(n)})$ convergeant vers un $\ell$ »

Le ch. 18 énonce Bolzano–Weierstrass avec le mot « sous-suite » et construit une extraction
$n_k$ concrète, mais ne définit jamais le terme (ni le glossaire) ; la page relue introduit de
surcroît la notation $\varphi$, absente du ch. 18. Tout lecteur comprend ; la lettre du contrat
(« chaque terme technique défini en amont ») n'est pas satisfaite. Correction d'une incise :
« une **sous-suite** — la composée $x \circ \varphi$ pour $\varphi : \mathbb{N} \to \mathbb{N}$
strictement croissante, comme l'extraction $n_k$ construite au ch. 18 ».

**D-2 (lignes 5, 62, 88) — la notation « $dx$ » n'est posée nulle part.**
> « ### 2. Le premier calcul, à la main : $\int_0^1 x\,\mathrm{d}x = \tfrac12$ »

La page note l'intégrale $\int_a^b f$ partout, sauf au §2 où surgit l'écriture de Leibniz
$\int_0^1 x\,dx$ (titre, encart, Résultat, description) sans un mot. Une définition manquante au
sens strict — la notation suppose d'identifier « la fonction $x \mapsto x$ » sous le signe somme.
**Proposition minimale** : au début du §2 : « (L'écriture $\int_0^1 x\,\mathrm{d}x$, héritée de
Leibniz, désigne $\int_0^1 f$ pour $f : x \mapsto x$ — le “$\mathrm{d}x$” ne fait que nommer la
variable ; nous y reviendrons avec le calcul des primitives.) »

**D-3 (ligne 205) — formulation inversée de l'application de Chasles.**
> « la relation de Chasles (appliquée sur $[a, x+h] \subseteq [a, x]$ quand $h < 0$) »

Pour $h < 0$, Chasles s'applique **sur $[a, x]$**, scindé au point intermédiaire $x+h$ ; l'écriture
actuelle décrit une inclusion, pas une application, et intervertit le rôle des deux segments.
**Proposition minimale** : « (appliquée sur $[a,x]$, scindé en $c = x+h$, quand $h < 0$) ».

**D-4 — frontière : « segment » et la notation $[a,b]$ héritées sans définition dans le corpus.**
La page (et déjà les ch. 18, 20, 21) manie « segment » et $[a,b] = \{x : a \le x \le b\}$ sans
qu'aucune page du corpus ne les pose (le ch. 20 définit « intervalle », pas « segment »). Formation
licite en une séparation évidente ; si aucun chapitre hors corpus ne la pose, une ligne au ch. 18
serait le bon endroit — hors du périmètre de la présente page, d'où le statut frontière.

**D-5 (lignes 5, 205) — « deux conventions à poser » : le compte contredit le badge qui suit.**
> « **Étape 0 — deux conventions à poser.** […] <Badge niveau="admis">Convention d'orientation,
> posée à l'instant ; l'intégrale de la constante, elle, est un calcul.</Badge>

Le titre annonce deux conventions ; le badge — qui a raison — établit que la première (l'intégrale
d'une constante) est un *calcul*, non une convention. La description du frontmatter répète le
compte fautif (« conventions (constante, bornes renversées) posées »). Un compte non conforme au
contenu, au sens du contrat.
**Proposition minimale** : titre « **Étape 0 — un calcul et une convention.** » ; description
« convention (bornes renversées) posée, intégrale d'une constante calculée ». — Et si A-2 est
retenu, l'étape 0 porte bien *deux* conventions (bornes égales, bornes renversées) : ajuster alors
titre et description d'un même geste.

**Passe D : 3 constats (+ 2 frontières D-1, D-4).**

---

## Passe E — Auto-contrôle anti-faux-positifs

Candidats examinés puis **écartés** (la justification était sur la page ou en amont) :

1. « L'inf sur une partie est plus grand que sur le tout » (ligne 36) : la justification est dans
   la parenthèse même — pas de constat (une retouche « au moins aussi grand » en style).
2. Monotonie « ajouter les points un à un » (ligne 36) : la récurrence est nommée par la phrase
   elle-même — pas de constat.
3. Le socle et le TFA reposent transitivement sur AC$_\omega$ via les bornes atteintes (ch. 20) :
   dette déclarée **sur place** au ch. 20 et soldée au ch. 25 — conforme au contrat, pas de
   re-déclaration exigible ici (les choix $\xi_k, \zeta_k$, en nombre fini, ne coûtent rien).
4. « Le cours ne l'a établi que pour les suites » (gendarmes, ligne 219) : vérifié exact dans tout
   le corpus — le constat porte sur le *badge* (C-1), pas sur cette phrase.
5. Étape 2 du TFA, cas $h < 0$ : le double renversement (bornes puis division par $h < 0$) a été
   recalculé — correct, la compensation annoncée est réelle.
6. Passage à la limite de l'étape 6 (§2) : les deux versions (minorée/majorée) existent bien au
   ch. 18 §5 — seule la convergence des bornes manquait (A-6).
7. Densités des rationnels (ch. 8 §6) et des irrationnels (ch. 20) : les deux renvois sont exacts,
   au bon endroit et avec la bonne force.
8. $\underline{I} \le \overline{I}$ « donné par le lemme » (ligne 49) : c'est un double jeu de
   borne (fixer $\sigma_2$, puis minorant) — deux sous-pas réels mais du niveau des évidences que
   la page s'autorise ailleurs ; rétrogradé en style plutôt qu'en constat.

Outils plus sobres vérifiés avant chaque réclamation : pour A-1, aucune récurrence déjà déroulée ne
fournit la formule ; pour A-2, aucune lecture de la définition ne donne sens à $\int_a^a$ ; pour
A-3, la voie « $f$ continue » exige elle-même la continuité de $|\cdot|$ (affirmée sans preuve au
ch. 21), d'où la proposition qui la déroule en une incise.

**Passe E : 0 constat** (passe de contrôle ; 8 candidats écartés, 4 rétrogradés en frontière au fil
des passes A–D).

**Bouclage** : une seconde itération complète des passes A→E sur le texte n'a rien produit de
nouveau. Arrêt.

---

## Points de style (hors constats)

- Ligne 102 : « un morceau $[x_{k-1}, x_k]$ de largeur **strictement positive** » — tous les
  morceaux le sont par définition ; l'insistance peut laisser croire au cas contraire.
- Ligne 110 : « $= b - a = 1$ » alors que le cadre est $[0,1]$ fixé — écrire « $= 1 - 0 = 1$ » ou
  annoncer d'emblée le cas général.
- Ligne 36 : « l'inf sur une partie est plus grand que sur le tout » — « au moins aussi grand »
  ($\ge$, pas $>$).
- Ligne 211 : « puis division par $|h|$ » — c'est par $h$ que le taux divise ; la compensation est
  dite, mais la lettre gagnerait à dire « division par $h$ — qui renverse l'encadrement pour
  $h < 0$, renversement que la convention de l'étape 0 compense ».
- Ligne 49 : « Le lemme donne $\underline{I} \le \overline{I}$ » — une incise « (toute somme
  supérieure majore $\underline{I}$, qui minore donc les sommes supérieures, donc leur inf) »
  expliciterait le double jeu de bornes.
- Ligne 96 : « indicatrice des rationnels » — mot jamais introduit ; sans gravité, la définition
  affichée suit immédiatement, et le ch. 20 dit « fonction de Dirichlet » ($\mathbf{1}_\mathbb{Q}$
  là-bas, $D$ ici : harmoniser serait un plus).

---

## Priorités

1. **A-1** — renvoi faux pour $\sum k = \frac{n(n+1)}{2}$ : le fait n'est démontré nulle part dans
   le cours ; dérouler la récurrence sur place (casse la chaîne du premier résultat vert de la
   page).
2. **A-2** — poser $\int_u^u f := 0$ à l'étape 0 : fonde $F(a)$, les cas limites de Chasles et le
   cas $x+h = a$ du TFA.
3. **A-3 + C-5** — intégrabilité de $|f|$ présupposée sous badge vert : la déclarer/facturer
   (violation potentielle du contrat du vert, le constat le plus grave possible tant qu'il n'est
   pas soldé).
4. **C-1** — badge du théorème fondamental : « gendarmes » contredit la preuve et la description ;
   remplacer par « ε-δ direct ».
5. **C-2** — abri « routinier » de la linéarité : dérouler l'échange inf/sup en une ligne.
6. **B-1 + A-4** — formations : subdivisions comme parties finies (rend $\sigma_1 \cup \sigma_2$
   licite), formation de l'ensemble des sommes, renvoi au ch. 19 pour les sommes finies et le
   télescopage.
7. **C-3, C-4, D-5** — badges bleus manquants (continuité uniforme, primitive), facture
   ZF+AC$_\omega$ du badge de Heine, compte « deux conventions ».
8. **Mineurs** — A-5 (incises de Heine), A-6 (convergences de l'étape 6), A-7 (« non vide »),
   A-8 (Archimède pour le pas), D-2 (« dx »), D-3 (formulation Chasles) ; frontières A-9, B-2,
   D-1, D-4 signalées sans correction exigée.
