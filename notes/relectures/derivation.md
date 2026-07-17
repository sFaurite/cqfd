# Relecture — chapitre 21 « La dérivée » (`partie-v/derivation.mdx`)

Relecture en cinq passes (A–E), bouclées jusqu'à épuisement, selon le protocole
« tout démontrer depuis ZF ». Corrections ciblées uniquement.

---

## Passe 0 — Provenance

**SHA du dépôt** (`git rev-parse HEAD` dans `/home/sfaurite/projets/cqfd`) :
`2330a69723d903d1a4b48e2871bb4980e58bb811`

Fichiers lus (intégralement, outil Read uniquement — ni web, ni git, ni mémoire) :

| Fichier | Lignes | Premier titre de section |
|---|---|---|
| `src/pages/maths/partie-v/derivation.mdx` | 234 | `## La pente d'un instant` |
| `src/pages/maths/partie-v/continuite.mdx` (Prereq) | 259 | `## Une fonction n'est pas un dessin` |
| `src/pages/maths/partie-v/suites-limites.mdx` (Prereq) | 310 | `## L'analyse commence — et elle ne coûte aucun axiome` |
| `src/pages/maths/methodologie.mdx` | 54 | `## Les quatre niveaux` |
| `src/pages/maths/comment-lire.mdx` | 100 | `## Les encadrés « Hypothèses de départ »` |
| `src/data/maths/glossary.ts` | 99 | (fichier TS, pas de section ; première entrée : « Axiome ») |

**Cohérence d'ensemble — vérifiée, aucune incohérence bloquante :**

- Les deux cibles `<Prereq>` du corps (`/maths/partie-v/suites-limites`, `/maths/partie-v/continuite`) existent et sont les fichiers lus ci-dessus.
- Numérotation des chapitres, recoupée en interne : suites-limites se dit ch. 18 (continuite l. 20 le confirme), continuite est appelé ch. 20 (derivation l. 152), l'exponentielle/le logarithme ch. 23 (derivation l. 134, continuite l. 230, glossaire cohérent), l'axiome du choix ch. 25 (continuite l. 93). Tout concorde.
- Renvois dans les deux sens : continuite annonce « le théorème de Rolle, qui ouvre le chapitre suivant » et clôt sur « C'est l'objet de la dérivée » → derivation contient Rolle et la dérivée ✓ ; derivation clôt sur « le prochain chapitre : l'intégrale » → `partie-v/integrale.mdx` existe ✓ ; le rappel l. 29 (« établie au chapitre précédent ») pointe continuite, qui est bien le chapitre 20 précédant le 21 ✓.
- Glossaire : entrées « Dérivée » et « Théorème des accroissements finis » renvoient vers cette page ; leurs définitions concordent avec le contenu (le glossaire dit bien « f′ ≥ 0 ⇒ f croissante », en implication simple — voir D1).

---

## Passe A — Trace des dépendances

Traces menées preuve par preuve : prototype (x²)′, non-dérivabilité de |x|,
dérivable ⇒ continue, somme, produit, inverse, chaîne, quotient, dérivées de
base, réciproque, Fermat, Rolle, TAF, récolte (croissance, constance),
contre-exemples. Faits invoqués retrouvés en amont, au bon endroit et avec la
bonne force, **sauf les constats suivants**.

**A1. La continuité de la valeur absolue est affirmée trois fois et démontrée nulle part.**
- l. 60 : « $x \mapsto |x| \text{ est continue partout, mais non dérivable en } 0.$ » (encadré boxé) ;
- l. 64 : « elle n'a pas de trou » ;
- l. 83 (badge vert) : « La réciproque est FAUSSE : $x \mapsto |x|$ est continue en $0$ sans y être dérivable. » ;
- l. 196 (tableau de Rolle) : « $f(x)=\lvert x-\tfrac12\rvert$ | continue ».

Diagnostic : l'encart l. 52–62 ne prouve que la non-dérivabilité. La continuité
de $|\cdot|$ n'est établie ni au ch. 18 (qui définit $|x|$ et prouve l'inégalité
triangulaire, mais ne parle pas de continuité), ni au ch. 20 (qui traite $x^2$,
la partie entière, Dirichlet, constantes, identité, sommes/produits/composées,
polynômes — pas $|x|$). Le contraste-vedette du chapitre (« dérivable est
strictement plus fort que continu ») et une clause d'un badge vert reposent donc
sur un fait jamais démontré. C'est le constat le plus important de la relecture —
et il se répare en deux lignes.

Proposition minimale (dans l'encart l. 52–62, avant l'encadré boxé) :
> **Étape 2 bis — continue, elle l'est, et partout.** Pour tous $x, a$ :
> $|x| = |(x-a)+a| \le |x-a| + |a|$ et, symétriquement, $|a| \le |a-x| + |x|$
> (inégalité triangulaire du chapitre 18, et $|a-x| = |x-a|$), d'où
> $\bigl|\,|x|-|a|\,\bigr| \le |x-a|$ : le défi $\varepsilon$ est battu par
> $\delta = \varepsilon$, en tout point $a$. Le coin de $0$ n'empêche pas la
> continuité — il n'empêche que la tangente.

**A2. La définition de la dérivabilité importe la limite du ch. 20 sans sa condition d'application.**
- l. 33 : « $f$ est *dérivable en $a$* si son taux d'accroissement admet une limite finie quand $x \to a$. »

Diagnostic : au ch. 20, la notion $\lim_{x\to a}$ n'est *définie* que si $a$ est
adhérent à $D \setminus \{a\}$ (point d'accumulation) — le ch. 20 dit
explicitement qu'en un point isolé « la question de la limite ne se pose pas ».
Ici, le domaine du taux est $D_f \setminus \{a\}$ et la condition est passée
sous silence ; or c'est elle qui rend la question posable, et c'est l'unicité de
la limite (ch. 20, démontrée sous cette condition) qui légitime la notation
$f'(a)$. Le rappel l. 29–31 omet aussi cette clause du préambule de la
définition d'origine.

Proposition minimale (après le badge l. 37) :
> Sous-entendu du chapitre 20, que nous gardons : $a$ est un **point
> d'accumulation** du domaine de $f$ — sans quoi la question de la limite ne se
> pose même pas. C'est le cas de tout point d'un intervalle non réduit à un
> point, seul cadre que ce chapitre pratique ; et l'unicité de la limite
> (chapitre 20) rend la notation $f'(a)$ légitime.

**A3. Rolle et le TAF n'exigent nulle part $a \lt b$.**
- l. 177 : « $f \text{ continue sur } [a,b],\ \text{dérivable sur } ]a,b[,\ f(a)=f(b) \Longrightarrow \exists\, c \in\, ]a,b[,\ f'(c)=0$ » ;
- l. 205 : « $f$ continue sur $[a,b]$ et dérivable sur $]a,b[$ $\Rightarrow$ il existe $c \in\, ]a,b[$… » ;
- l. 207 : « Soit $k := \dfrac{f(b)-f(a)}{b-a}$ ».

Diagnostic : avec $a = b$, l'énoncé de Rolle est faux ($]a,b[$ vide, aucun $c$)
et l'étape 1 du TAF **divise par zéro** ($b - a = 0$). Aucune convention amont
du corpus ne réserve la notation $[a,b]$ au cas $a \lt b$ (le TVI du ch. 20 se
protégeait par $f(a) \lt 0 \lt f(b)$, qui force $a \neq b$ ; ici $f(a) = f(b)$
n'exclut rien). Deux caractères manquent.

Proposition minimale : l. 177, écrire « $a \lt b,\ f \text{ continue sur } [a,b],\dots$ » ;
l. 205, écrire « **Énoncé.** $a \lt b$, $f$ continue sur $[a,b]$ et dérivable sur $]a,b[$… ».

**A4 (frontière). Le pont « maximum sur $[a,b]$ en un point intérieur ⟹ maximum *local* au sens de Fermat » est tacite.**
- l. 186 : « Si le maximum *ou* le minimum est atteint en un point $c$ **intérieur** à $]a,b[$, alors $f$ y est dérivable et le théorème de Fermat donne $f'(c) = 0$. »

Diagnostic : Fermat (l. 160) exige un $\eta \gt 0$ avec
$\left]c-\eta,\,c+\eta\right[$ inclus dans le domaine. Le passage du maximum
*global* sur $[a,b]$ à ces hypothèses précises demande une demi-ligne
($\eta := \min(c-a,\, b-c) \gt 0$) que la preuve saute — alors que le chapitre a
justement pris soin de définir « intérieur » avec précision. Frontière : le pas
est routinier, mais le cours vient d'insister sur ces hypothèses-là.

Proposition minimale (l. 186, incise) :
> — c'est bien un maximum local au sens ci-dessus : $\eta := \min(c-a,\ b-c) \gt 0$
> loge $\left]c-\eta,\, c+\eta\right[$ dans $[a,b]$, et le maximum sur $[a,b]$
> est a fortiori local —

**A5 (frontière). Le contre-exemple final affirme « dérivée partout nulle » sans son demi-argument.**
- l. 232 : « la fonction valant $-1$ sur $\,]-\infty,0[\,$ et $+1$ sur $\,]0,+\infty[\,$ a une dérivée partout nulle sans être constante. »

Diagnostic : la nullité de la dérivée en $a$ demande de choisir $\delta \le |a|$
pour ne voir qu'une branche (sinon le taux $\tfrac{-2}{x-a}$ traverse le trou).
Une incise suffit ; frontière, car l'esprit (« le TAF ne peut franchir le trou »)
est déjà dans le texte trois mots plus loin.

Proposition minimale (l. 232, incise) :
> a une dérivée partout nulle — autour de chaque point de son domaine, un rayon
> $\delta \le |a|$ ne voit qu'une fonction constante, de taux nul —

**Passe A : 5 constats** (dont 2 frontière).

---

## Passe B — Formations ensemblistes

Vérifiées : les fonctions auxiliaires du chapitre ($\varphi$ de la chaîne, $H$
de la réciproque, $g = f - kx$ du TAF, le taux d'accroissement lui-même) sont
toutes des définitions par formule ou par cas sur un domaine nommé — licites par
séparation avec ambiant $D \times \mathbb{R}$, selon la convention de la
partie I (une fonction est un ensemble de couples). Pas de récursion, pas de
famille, pas de remplacement nécessaire dans ce chapitre.

**B1. La fonction dérivée $f'$ n'est jamais formée — ni même définie — alors que tout le chapitre la manipule.**
- l. 49 : « comme $a$ est quelconque : $\boxed{(x^2)' = 2x}$ » ;
- l. 91 : « $\boxed{(f+g)' = f' + g'}$ » ; l. 211 : « $g'(x) = f'(x) - k$ » ; l. 225 : « $f'\geq 0 \text{ sur un intervalle } I$ ».

Diagnostic : la définition l. 33 ne produit que le *nombre* dérivé $f'(a)$,
point par point. L'objet $f'$ — la fonction $a \mapsto f'(a)$ — est utilisé dès
la l. 49 sans avoir été formé : c'est pourtant une formation ensembliste (un
ensemble de couples, découpé par séparation dans $D \times \mathbb{R}$), et sa
fonctionnalité repose sur l'unicité de la limite (ch. 20). Une phrase suffit.

Proposition minimale (à la suite du badge l. 37, enchaînable avec la retouche A2) :
> Et lorsque $f$ est dérivable en chaque point d'une partie $D'$ de son domaine,
> l'ensemble des couples $(a, f'(a))$ pour $a \in D'$ — découpé par séparation
> dans $D' \times \mathbb{R}$ — est une **fonction**, l'unicité de la limite
> (chapitre 20) garantissant l'unicité de l'image : c'est la **dérivée** $f'$,
> et les écritures comme $(x^2)' = 2x$ parlent d'elle.

**B2 (frontière). Trace des auxiliaires : rien à exiger.** $\varphi$ (l. 121) et
$H$ (l. 138) sont définies par cas (deux morceaux, domaine explicite), $g$ du
TAF (l. 207) par formule ; toutes tombent sous la convention de la partie I.
Signalé pour trace : aucun correctif requis — au plus, l'incise de B1 les couvre
toutes d'un mot.

**Passe B : 2 constats** (dont 1 frontière).

---

## Passe C — Contrat des badges

Inventaire complet : l. 37 (admis — définition : conforme, bleue), l. 83, 86,
91, 125, 127, 130, 152, 171, 179, 217, 227, 232 (verts). Portées vérifiées une
à une contre ce qui est réellement démontré au-dessus. Le badge l. 86
(Weierstrass) relève du **troisième abri** du contrat : « nous le citons sans
donner la preuve » + référence externe — exactement le cas prévu par la
méthodologie, conforme. Le badge l. 83 est traité en A1 (sa clause « continue en
$0$ » n'était couverte par rien).

**C1. Rolle est badgé « Démonstration complète » sans signaler l'héritage $AC_\omega$ des bornes atteintes.**
- l. 179 : « Démonstration complète ci-dessous, le cas « max et min au bord » compris. » ;
- l. 184 : « par le théorème des <Prereq …>bornes atteintes</Prereq>, elle y atteint son maximum $M$ et son minimum $m$. »

Diagnostic : au ch. 20, les bornes atteintes sont badgées « Démontré dans
$\text{ZF}+AC_\omega$ », dette déclarée (et déclarée *évitable* : « une variante
purement par borne supérieure l'évite »), soldée au ch. 25. Rolle — donc le TAF,
donc toute « La récolte » — hérite silencieusement de cette dette, alors que le
bandeau d'ouverture de la partie V promet « aucune hypothèse nouvelle […] tout
se déduira de ZF ». Rien de faux n'est affirmé (la dette est déclarée là où elle
naît), mais la chaîne d'honnêteté se rompt pour le lecteur de cette page : ses
badges verts ne disent pas que le carburant contient ce supplément. Une clause
suffit.

Proposition minimale (compléter le badge l. 179) :
> Démonstration complète ci-dessous, le cas « max et min au bord » compris. Les
> bornes atteintes du chapitre 20 y entrent avec leur dette $AC_\omega$ —
> déclarée et évitable là-bas, soldée au chapitre 25 — dont Rolle, le TAF et
> leurs récoltes héritent.

**C2 (frontière). Deux résultats encadrés sans badge, là où leurs voisins en portent.**
- l. 105 : « $\boxed{(fg)' = f'g + fg'}$ » (encart produit, l. 93–107 : aucun badge) ;
- l. 115 : « $\boxed{\left(\tfrac1x\right)' = -\tfrac{1}{x^2}}$ » (encart inverse, l. 109–116 : aucun badge).

Diagnostic : la somme (l. 91) porte un badge, la chaîne et le quotient aussi
(l. 125, 127) ; le produit et l'inverse — résultats tout aussi notables — n'en
ont pas (de même, plus véniel, le prototype l. 39–50 et la valeur absolue
l. 52–62). Les preuves sont déroulées : aucun vert n'est usurpé ; c'est la
promesse « chaque affirmation notable porte une pastille » qui est inégalement
tenue sur la page. Frontière.

Proposition minimale : ajouter aux deux encarts un badge `slot="badge"` :
> produit — <Badge niveau="demontre" slot="badge">L'astuce du terme croisé, puis
> les opérations sur les limites — la continuité de $f$ venant de sa
> dérivabilité.</Badge>
> inverse — <Badge niveau="demontre" slot="badge">Simplification licite
> ($x, a \neq 0$), puis opérations sur les limites.</Badge>

**Passe C : 2 constats** (dont 1 frontière).

---

## Passe D — Vocabulaire et cohérence

Balayage : « taux d'accroissement » (défini l. 27), « nombre dérivé » (l. 33),
« maximum local » et « intérieur » (définis en toutes lettres l. 160),
« intervalle » (défini au ch. 20), « point d'accumulation » (ch. 20),
« bijection », « strictement monotone » (ch. 20), notation $f'$ uniforme,
renvois de chapitres exacts (18, 20, 23 — recoupés en passe 0), « le même
patron que la divergence de $(-1)^n$ au chapitre 18 » exact (ε = ½, inégalité
triangulaire, 2 < 1 : c'est bien le patron du ch. 18), « se démontre en trois
lignes » (l. 68) conforme (trois étapes), « tout le chapitre s'appuie dessus
(le contre-exemple $x^3$ ci-dessous, la fonction auxiliaire des accroissements
finis) » (l. 130) conforme aux deux usages cités. Entrées de glossaire visant
cette page : cohérentes (et prudentes : « ⇒ », pas « ssi »).

**D1. La description du frontmatter annonce un « ssi » que la page ne démontre pas.**
- l. 5 : « f croissante ssi f′ ≥ 0 ».

Diagnostic : la page démontre $f' \ge 0 \Rightarrow f$ croissante (l. 223–230)
et sa variante stricte, jamais la réciproque (croissante dérivable
$\Rightarrow f' \ge 0$ — qui exigerait le passage à la limite dans les
inégalités sur le taux, absent de la page). Le glossaire, lui, dit correctement
« D'où « f′ ≥ 0 ⇒ f croissante » ». Annonce non conforme au contenu.

Proposition minimale (l. 5) : remplacer « f croissante ssi f′ ≥ 0 » par
« f′ ≥ 0 ⇒ f croissante (et f′ = 0 sur un intervalle ⇒ f constante) ».

**D2. La règle de la chaîne n'énonce jamais ses hypothèses.**
- l. 119 : « On veut $(g \circ f)'(a) = g'\bigl(f(a)\bigr)\,f'(a)$. »

Diagnostic : la preuve utilise « $f$ dérivable en $a$ » (l. 125), « $g$
dérivable en $b$ » (via $\varphi(b) := g'(b)$, l. 121) et la composabilité
($f$ à valeurs dans le domaine de $g$) — trois hypothèses jamais posées, alors
que les encarts voisins (réciproque l. 136, Fermat l. 160) ouvrent par un
paragraphe « **Hypothèses.** » en règle. Le quotient (l. 127) hérite de la même
élision (le « là où $g \neq 0$ » est là, mais pas les dérivabilités).

Proposition minimale (l. 119, en tête d'encart) :
> **Hypothèses.** $f$ est dérivable en $a$, $g$ est dérivable en $b := f(a)$ —
> $g$ étant définie là où $f$ prend ses valeurs. On veut
> $(g \circ f)'(a) = g'\bigl(f(a)\bigr)\,f'(a)$.

**D3. « voisinage épointé » n'est défini nulle part en amont.**
- l. 58 : « Or tout voisinage épointé de $0$ contient des $x \gt 0$ […] **et** des $x \lt 0$ ».

Diagnostic : le terme n'apparaît ni au ch. 18, ni comme définition au ch. 20
(qui l'emploie une fois, lui aussi en passant, dans la preuve du quotient), ni
au glossaire. Le lecteur peut le deviner ; le cours ne devine pas.

Proposition minimale (l. 58, incise) :
> Or tout voisinage épointé de $0$ — l'ensemble des $x$ avec
> $0 \lt |x| \lt \delta$, le mot « épointé » disant l'exclusion du centre —
> contient des $x \gt 0$ […]

**D4 (frontière). « croissante » (au sens large) pour une fonction n'est jamais défini ; la preuve aboutit à la propriété sans la nommer.**
- l. 225 : « $f \text{ croissante sur } I$ » ; l. 230 : « donc $f(x) \leq f(y)$ ».

Diagnostic : le ch. 18 définit croissante *pour les suites*
($u_{n+1} \ge u_n$) ; le ch. 20 manipule « strictement croissante » pour les
fonctions sans la définir non plus (il l'utilise directement sous la forme
$x \lt x' \Rightarrow f(x) \lt f(x')$). La preuve l. 230 établit exactement la
bonne propriété — il ne manque que le mot disant que c'en est la définition.
Frontière.

Proposition minimale (l. 230, fin de phrase) :
> donc $f(x) \leq f(y)$ — c'est très exactement la **croissance** (au sens
> large) : les images rangées comme les arguments.

**Passe D : 4 constats** (dont 1 frontière).

---

## Passe E — Auto-contrôle anti-faux-positifs

Chaque constat ci-dessus a été relu contre le texte complet avant émission :

- A1 : aucune preuve de continuité de $|\cdot|$ « trois mots plus loin » — l'encart l. 52–62 ne contient que la non-dérivabilité ; recherche refaite dans les ch. 18 et 20 : néant. Aucun outil plus sobre : la continuité de $|x|$ ne tombe d'aucune opération démontrée (ce n'est ni un polynôme ni une composée de fonctions déjà connues continues). Confirmé.
- A2 : le rappel l. 29–31 restitue le ε-δ mais pas la clause d'adhérence, qui fait partie du préambule de la définition au ch. 20. Confirmé (constat minime, une clause).
- A3 : cherché une convention amont « $[a,b]$ suppose $a \lt b$ » dans tout le corpus : absente. La division par $b-a$ (l. 207) est réelle. Confirmé.
- C1 : vérifié que la dette est bien *déclarée* au ch. 20 (elle l'est, badge ZF+$AC_\omega$) — le constat n'est donc pas « badge vert hors abri » mais « héritage non signalé » face au bandeau « aucune hypothèse nouvelle » de la partie V ; maintenu au niveau juste.
- D1 : relu deux fois la section « La récolte » : seule l'implication directe y est démontrée. Confirmé.
- Écarté en connaissance de cause (justification trouvée sur place ou outil déjà disponible) : le « δ que l'on peut prendre ≤ η » de Fermat (l'incise y est) ; « −ε < f′(c) < ε pour tout ε ⟹ f′(c) = 0 » (couvert par « |x| ≥ 0 avec égalité seulement pour x = 0 », ch. 18, instancié en ε = |f′(c)|) ; l'égalité des limites de deux fonctions coïncidant hors de $a$ (immédiate par le $0 \lt |x-a|$ de la définition, que le rappel l. 30 souligne) ; la légitimité de $f'(1)$ au bord pour $x \mapsto x$ sur $[0,1]$ (la limite du ch. 20 quantifie sur le domaine : correct tel quel, et c'est justement l'élégance du « sans limites unilatérales ») ; la dichotomie exhaustive de Rolle (étapes 2 et 3 couvrent bien tous les cas).

**Deuxième boucle des cinq passes** (A→E rejouées sur le texte annoté des
constats) : aucun constat nouveau. Arrêt.

**Passe E : 0 constat nouveau.**

---

## Points de style (hors constats)

1. l. 30 : « ainsi que les opérations sur les limites, sont **posées** au chapitre continuité » — les opérations y sont *démontrées*, non posées ; dans un cours où « posé » = bleu, le mot détonne. Proposer : « Cette définition est posée, et les opérations sur les limites démontrées, au chapitre continuité. »
2. l. 86 : « on empile une **sciure** d'amplitude $2^{-n}$ » — sciure = poussière de bois ; l'image voulue est la dent de scie. Proposer « une scie d'amplitude $2^{-n}$ » (ou « une couche de dents de scie »).
3. l. 86 (frontière) : les constantes $2^{-n}$ / $4^n$ sont celles d'une *variante* du procédé de van der Waerden (l'original travaille en base 10) ; « une variante moderne, à la van der Waerden » serait d'une précision irréprochable. Le raisonnement de pente ($2^{-n} \times 4^n = 2^n$, croissant) est, lui, exact.
4. l. 95 : l'encart produit pourrait ouvrir par « Soient $f$ et $g$ dérivables en $a$. » (même remarque que D2, en plus véniel — l'étape 3 dit « Comme $f$ est dérivable », l'hypothèse est récupérable).
5. l. 221 : « paie enfin une **dette** que tout lycéen contracte » — emploi métaphorique d'un mot que le cours réserve à sa comptabilité d'axiomes ; le contexte lève l'ambiguïté, mais « une promesse que tout lycéen reçoit dès la Première » éviterait la collision de vocabulaire (surtout si C1 introduit la vraie dette trois sections plus loin).

---

## Priorités

1. **A1** — Continuité de $|x|$ affirmée (dont une clause de badge vert, l. 83, et l'encadré boxé l. 60) mais démontrée nulle part : ajouter les deux lignes (inégalité triangulaire du ch. 18, $\delta = \varepsilon$). Le plus proche d'une violation du contrat vert ; réparation triviale.
2. **C1** — Héritage $AC_\omega$ (bornes atteintes, ch. 20) dans Rolle → TAF → récolte, non signalé face au bandeau « partie V sans hypothèse nouvelle » : une clause dans le badge de Rolle.
3. **D1** — Description l. 5 : « f croissante ssi f′ ≥ 0 » → « f′ ≥ 0 ⇒ f croissante » (la réciproque n'est pas sur la page).
4. **B1** — Former la fonction dérivée $f'$ (séparation dans $D' \times \mathbb{R}$ + unicité de la limite) : une phrase après la définition.
5. **A3** — Ajouter $a \lt b$ aux énoncés de Rolle et du TAF (le TAF divise par $b-a$).
6. **A2** — Restituer la condition « point d'accumulation » dans la définition de la dérivabilité.
7. **D2 / D3** — Hypothèses de la règle de la chaîne ; glose de « voisinage épointé ».
8. Frontières et style (A4, A5, C2, D4, points 1–5) : au fil de l'eau.

**Bilan : A 5 (dont 2 frontière) · B 2 (dont 1 frontière) · C 2 (dont 1 frontière) · D 4 (dont 1 frontière) · E 0.**
Aucun badge vert hors des trois abris du contrat ; aucune définition badgée verte ; pas de reséquencement proposé — toutes les corrections sont des retouches locales.
