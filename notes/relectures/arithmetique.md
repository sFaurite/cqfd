# Relecture — ch. « L'arithmétique de ℤ : division et nombres premiers » (partie IV)

Fichier relu : `src/pages/maths/partie-iv/arithmetique.mdx`.
Méthode : cinq passes (A trace des dépendances, B formations ensemblistes, C contrat des badges,
D vocabulaire/cohérence, E auto-contrôle anti-faux-positifs), bouclées jusqu'à épuisement.
Corpus strictement limité aux fichiers listés en passe 0 — ni web, ni git, ni mémoire externe.

---

## Passe 0 — Provenance

**SHA du dépôt** : `2330a69723d903d1a4b48e2871bb4980e58bb811` (branche main, arbre propre).

Fichiers lus (chemin — nombre de lignes — premier titre de section) :

| Fichier | Lignes | Premier titre |
|---|---|---|
| `src/pages/maths/partie-iv/arithmetique.mdx` | 219 | « Le plus vieux chapitre, et le plus vivant » |
| `src/pages/maths/partie-ii/entiers-relatifs.mdx` | 258 | « Une soustraction qui n'existe pas encore » |
| `src/pages/maths/partie-ii/arithmetique-de-n.mdx` | 255 | « Qu'est-ce que 2 + 2 ? » |
| `src/pages/maths/partie-ii/reels-dedekind.mdx` | 395 | « Le dernier pas : combler les trous de ℚ » |
| `src/pages/maths/partie-ii/rationnels.mdx` | 215 | « La division en attente » |
| `src/pages/maths/methodologie.mdx` | 54 | « Les quatre niveaux » |
| `src/pages/maths/comment-lire.mdx` | 100 | « Les encadrés “Hypothèses de départ” » |
| `src/data/maths/glossary.ts` | 99 | (fichier TS : tableau `GLOSSAIRE`) |

**Cohérence des renvois, dans les deux sens** :

- Ligne 21/37/91 → `entiers-relatifs` : intégrité (Resultat l. 225–230 de ch. 6), représentants/forme
  canonique (l. 195–204), paquet « ordre × multiplication » (l. 236–256). Présents, à la force invoquée.
- Lignes 43/75/165 → `arithmetique-de-n` : bon ordre (l. 219–222 de ch. 5), descente infinie
  (l. 247–251), récurrence forte (l. 242–245). Présents.
- Ligne 63 → `reels-dedekind` « bon ordre étendu à ℤ, démontré au chapitre 8 » : présent, l. 224 de
  ch. 8, énoncé exactement sous la forme invoquée (« toute partie non vide et majorée de ℤ admet un
  plus grand élément »). Numérotation (ch. 5/6/7/8 pour arithmétique-de-ℕ/ℤ/ℚ/ℝ) cohérente.
- Ligne 171 → `rationnels` « régularité multiplicative, affichée en tête du chapitre 7 » : présente,
  l. 25 de ch. 7, dans le bloc « Quatre faits » en tête de chapitre. Conforme.
- Sens retour : la promesse du ch. 5 (« c'est lui qui fournira […] la division euclidienne », l. 224)
  est tenue ici ; le glossaire (Division euclidienne, Identité de Bézout, Nombre premier, Théorème
  fondamental de l'arithmétique) renvoie vers la page relue — ces entrées ne comptent donc pas comme
  définitions amont (règle du mandat) ; une divergence d'énoncé glossaire↔page est relevée en D8.

Aucune incohérence bloquante : l'analyse peut se dérouler.

**Constat d'ensemble avant le détail** : aucun badge vert de la page n'est *hors des trois abris*
(preuve déroulée / routinier sur modèle déroulé / citation référencée) — pas de violation du contrat
au sens le plus grave. En revanche plusieurs preuves déroulées ont des sous-pas manquants (A3, A4),
deux « équivalences » n'ont qu'un sens démontré (A2, C3), et deux objets porteurs — la suite des
restes, les produits finis — ne sont jamais formés (A1, B2).

---

## Passe A — Trace des dépendances

**A1. La terminaison de l'algorithme d'Euclide s'appuie sur une suite jamais formée.**
Ligne 75 : « En itérant, les restes forment une suite $b > r_1 > r_2 > \cdots \ge 0$ strictement
décroissante dans $\mathbb{N}$ : c'est très exactement la descente infinie […] qui interdit qu'elle
se poursuive sans fin ».
Diagnostic : la descente infinie du ch. 5 est un **schéma sur des formules** (une instance par
formule $Q$, paramètres admis). Pour l'instancier ici, il faut la suite des restes **comme objet**
(en paramètre de $Q$) — or elle n'est jamais construite : ni la fonction « reste » (le pas de
l'itération doit être une *fonction*, le scrupule même que le ch. 8 s'impose pour $n \cdot x$), ni la
suite par le théorème de récursion. De même, « le dernier reste non nul est le pgcd » itère le lemme
« de proche en proche » sur cette suite inexistante. « Très exactement » survend l'écart.
Proposition minimale (voix du cours), à insérer dans l'encart après « Terminaison » :
> Pour dire « en itérant » en bonne charpente : la division fournit pour chaque couple un *unique*
> reste — son graphe $\operatorname{reste} := \{((x,y),r) \in (\mathbb{Z}\times\mathbb{N})\times\mathbb{N} :
> (y \neq 0\ \text{et}\ \exists q \in \mathbb{Z},\ x = yq + r\ \text{et}\ 0 \le r < y)\ \text{ou}\ (y = 0\ \text{et}\ r = 0)\}$
> se forme par séparation, total et univoque par le théorème ci-dessus (la convention
> $\operatorname{reste}(x,0) := 0$ totalise). Le théorème de récursion du chapitre 5, appliqué au pas
> $(x,y) \mapsto (y,\ \operatorname{reste}(x,y))$ — une fonction de $\mathbb{Z}\times\mathbb{N}$ dans
> lui-même — forme la suite des couples issus de $(a,b)$ ; les restes en sont les secondes
> composantes. Si aucun n'était nul, chaque division suivante se ferait par un reste non nul et
> l'ensemble des restes — séparation, le graphe de la suite en paramètre, le geste du chapitre 8 —
> serait une partie non vide de $\mathbb{N}$ dont le plus petit élément $r_N$ serait battu par
> $r_{N+1} < r_N$ : c'est ici que la descente conclut. Et le lemme, propagé par récurrence le long
> des couples, garde $\mathrm{pgcd}$ constant : le dernier reste non nul est bien le pgcd.

**A2. L'équivalence « premiers entre eux » n'a qu'un sens démontré.**
Ligne 111 : « En particulier, $a$ et $b$ sont **premiers entre eux** ($\mathrm{pgcd} = 1$) si et
seulement s'il existe $u, v$ avec $au + bv = 1$. »
Diagnostic : le sens ⇒ est bien un cas particulier de Bézout ; le sens ⇐ n'en est **pas** un, et
n'est démontré nulle part (ni badgé). Il servira pourtant en aval (inversibilité modulo $n$).
Proposition : « — dans un sens, c'est Bézout ; dans l'autre, si $au + bv = 1$, tout diviseur commun
$c$ divise $1$ (linéarité), donc $c \le 1$ (borne des diviseurs) : et $1$, diviseur commun, est le
plus grand. » (+ badge vert d'une ligne.)

**A3. Réduction tacite « diviseur positif $\notin \{1, n\}$ ⇒ $1 < e < n$ » — deux occurrences.**
Ligne 139 (lemme préalable) : « Ce $p$ est premier : s'il avait un diviseur $e$ avec $1 < e < p$… » ;
ligne 165 (existence TFA) : « soit il a un diviseur $a$ avec $1 < a < n$ ».
Diagnostic : conclure « $p$ est premier » (resp. ouvrir la dichotomie « premier ou diviseur dans la
fourchette ») exige de savoir que tout diviseur positif autre que $1$ et $n$ tombe dans $]1, n[$ —
c'est la **borne des diviseurs** ($e \le n$, donc $< n$ s'il en diffère) plus $e > 0,\ e \neq 1
\Rightarrow e > 1$ ; et il faut $p \ge 2$ (de $p > 1$, $p - 1 \ge 1$). Rien de tout cela n'est dit :
sous-pas invoqués, à tracer (mandat ★).
Proposition (l. 139) : « — et tout diviseur positif de $p$ autre que $1$ et $p$ tombe bien dans cette
fourchette : $e \le p$ par la borne des diviseurs, donc $e < p$, et $e \ge 1$ avec $e \neq 1$ donne
$e > 1$ ; enfin $p > 1$ donne $p \ge 2$ : $p$ est premier au sens défini. » Écho d'une demi-ligne au
même endroit de la l. 165.

**A4. Existence du TFA : le cas $b \le 0$ du cofacteur n'est pas exclu.**
Ligne 165 : « le cofacteur $b$ de l'écriture $n = ab$ vérifie lui aussi $1 < b < n$ — $b = 1$
donnerait $n = a$, et $b \ge n$ donnerait $n = ab \ge 2n > n$. »
Diagnostic : les deux exclusions écrites ne suffisent que si $b > 0$ est déjà acquis ; or $b \in
\mathbb{Z}$, et $b \le 0$ n'est écarté nulle part. Dichotomie tacite dans une preuve sous badge vert.
Proposition, calquée sur la formule de la ligne 61 : « — un $b \le 0$ rendrait $ab \le 0 < n$ (règle
des signes), $b = 1$ donnerait $n = a$, et $b \ge n$ donnerait… ».

**A5. « Régularité de l'addition » : fait jamais établi pour ℤ sous ce nom.**
Ligne 47 : « Donc $q = q'$, puis $r = r'$ par régularité de l'addition. »
Diagnostic : la régularité démontrée au ch. 5 est celle de $\mathbb{N}$ ; l'équation $bq + r = bq + r'$
vit dans $\mathbb{Z}$. Le bon outil, disponible et plus sobre, est l'opposé du ch. 6.
Proposition : « puis $r = r'$ en ajoutant l'opposé de $bq$ aux deux membres — dans $\mathbb{Z}$, la
soustraction fait le travail que la régularité faisait dans $\mathbb{N}$. »

**A6 (frontière). Liste vide dans Euclide.** Ligne 141 : « Supposons les premiers en nombre fini :
$p_1, \dots, p_k$ » — le cas $k = 0$ (aucun premier) n'est pas couvert par « $p$ est l'un des
$p_i$ » ; il est réglé par le lemme préalable lui-même ($2 \ge 2$ a un diviseur premier). Un mot
suffirait ; signalé sans exigence.

**A7 (frontière). Bon ordre de ℕ appliqué à des parties de ℤ≥0.** Lignes 43, 93, 139 : $E$, $I^+$ et
les diviseurs $> 1$ vivent dans $\mathbb{Z}$ ; le bon ordre s'y applique via l'identification
$\mathbb{N} \subseteq \mathbb{Z}$ (convention du ch. 6, plongement préservant l'ordre). Le ch. 7
mettait un nod explicite (« via le plongement ») ; ici rien. Trois mots à la première occurrence
suffiraient ; l'identification étant une convention déclarée en amont, constat-frontière seulement.

**Passe A : 5 constats (+ 2 frontières).**

---

## Passe B — Formations ensemblistes

**B1. Aucune séparation n'est nommée de tout le chapitre.**
Lignes 39 ($E = \{a - bq : q \in \mathbb{Z}\} \cap \mathbb{N}$, écrit en image), 63 (« l'ensemble de
leurs diviseurs communs »), 91 ($I = \{au + bv : u, v \in \mathbb{Z}\}$, image encore), 139
(« l'ensemble des diviseurs de $n$ qui dépassent $1$ »).
Diagnostic : tous ces ensembles se forment par séparation **avec ambiant tout trouvé** ($\mathbb{Z}$,
forme bornée $\{x \in \mathbb{Z} : \exists q \in \mathbb{Z},\ x = a - bq\}$, etc.) — aucun
remplacement nécessaire — mais le chapitre ne le dit jamais, là où les ch. 6–8 le disent à chaque
pas ou posent un moule déclaré une fois. Le mot de charpente du ch. 6 ne couvre explicitement que
ses opérations et « les deux quotients à venir, $\mathbb{Q}$ et $\mathbb{Z}/n\mathbb{Z}$ ».
Proposition minimale : à la première occurrence (l. 39), une incise déclarée pour tout le chapitre :
« — séparation dans $\mathbb{Z}$, l'ambiant tout trouvé ($\{x \in \mathbb{Z} : \exists q \in
\mathbb{Z},\ x = a - bq\}$), puis intersection avec $\mathbb{N}$ ; tous les ensembles de ce chapitre
se forment sur ce moule, nous ne le redirons pas. »

**B2. Les produits finis $p_1 p_2 \cdots p_k$ — et « être un produit de premiers » — ne sont jamais
formés.** Lignes 143 ($N = p_1 \cdots p_k + 1$), 147 (« $p \mid p_1 \cdots p_k$ »), 165 (« produits
de premiers », « produit d'un seul facteur »), 171 (« $p_1 \cdots p_r = q_1 \cdots q_s$ », « étendu
par récurrence à un produit de plusieurs facteurs »), 177 (l'énoncé du TFA).
Diagnostic : un produit itéré sur une liste finie exige (i) la notion de liste (fonction depuis
$\{1, \dots, k\}$ — le « fini » est celui de la **partie III**, jamais citée par la page alors que
l'hypothèse d'Euclide « en nombre fini » en relève aussi) ; (ii) le théorème de récursion dans sa
version à pas dépendant du rang — précisément la version *annoncée* au ch. 5 (« la partie III s'en
servira ») ; (iii) deux lemmes par récurrence sur $k$ : chaque facteur divise le produit (c'est ce
qui porte l'étape 2 d'Euclide et l'unicité du TFA), et un produit d'entiers $\ge 1$ est $\ge 1$
(c'est ce qui porte « $N \ge 2$ », affirmé sans justification l. 145). Tout cela est invoqué
tacitement dans **deux théorèmes-phares sous badge vert**.
Proposition minimale, un mot de charpente avant l'encart d'Euclide :
> Que désigne $p_1 p_2 \cdots p_k$ ? Une liste finie est une fonction $f$ de $\{1, \dots, k\}$ dans
> $\mathbb{Z}$ — le « fini » au sens de la partie III — et son produit se forme par le théorème de
> récursion du chapitre 5, dans sa version à pas dépendant du rang, annoncée là-bas : $\Pi(0) := 1$,
> $\Pi(i+1) := \Pi(i) \cdot f(i+1)$. Deux faits suivent par récurrence sur $k$, les seuls qui
> serviront : *chaque facteur divise le produit*, et *un produit d'entiers $\ge 1$ est $\ge 1$* —
> d'où, ci-dessous, $N \ge 2$. « Être un produit de premiers » signifiera : être le produit d'une
> telle liste à valeurs premières.
(+ un lien Prereq vers la partie III pour « fini/infini ».)

**B3. L'exponentiation $p^{\alpha}$ n'est jamais définie.**
Ligne 177 (Resultat TFA) : « $n = p_1^{\,\alpha_1} \cdots p_m^{\,\alpha_m}$ ».
Diagnostic : aucune définition de $z^\alpha$ pour $\alpha$ quelconque dans tout le corpus amont
($z^2$ seul est en usage) ; c'est une récursion de plus, non faite. Voir aussi D6 (l'énoncé en
puissances excède ce que l'esquisse prouve).
Proposition : énoncer le Resultat en produit simple (voir D6) — ou définir en une ligne :
« $p^0 := 1$, $p^{S(\alpha)} := p^{\alpha} \cdot p$ — récursion du chapitre 5. »

**B4 (frontière). Valeur absolue.** Ligne 37 : définie par cas, employée seulement ponctuellement
($|a|$ pour un $a$ fixé) — usage licite sans former le graphe ; si un jour elle est passée à un
théorème comme fonction, le graphe (séparation dans $\mathbb{Z} \times \mathbb{Z}$) devra être formé.
Signalé, rien d'exigé.

**Passe B : 3 constats (+ 1 frontière).** (La suite des restes, non formée, est comptée en A1.)

---

## Passe C — Contrat des badges

**C1. Les définitions du chapitre n'ont pas de badge bleu.**
Lignes 37 (valeur absolue), 61 (« $b$ **divise** $a$, noté $b \mid a$ »), 63 (le pgcd — dont la
définition n'est d'ailleurs jamais *posée* : « D'où l'existence du pgcd $\mathrm{pgcd}(a,b)$ » saute
du théorème d'existence à la notation, sans phrase de définition ni développement de l'acronyme),
111 (« premiers entre eux »), 115 (« premier »).
Diagnostic : la méthodologie donne le 🔵 aux définitions ; les ch. 6–8 badgent toutes les leurs. Ici,
la seule définition badgée est la convention « $1$ n'est pas premier » (l. 183, correcte). Faute de
taxonomie par omission — le lecteur ne peut pas distinguer ce qui est posé de ce qui est prouvé.
Proposition : un badge bleu d'une ligne sur chacune, et pour le pgcd la phrase manquante : « Ce plus
grand élément est, par définition, le **pgcd** — *plus grand commun diviseur* — de $a$ et $b$. »

**C2. L'encart « Le cœur de l'algorithme » (l. 65–77) ne porte aucun badge.**
Diagnostic : il contient un lemme démontré, la terminaison et « $\mathrm{pgcd}(x, 0) = x$ » — des
affirmations notables sans pastille, seul cas du chapitre.
Proposition : après l'encart (une fois A1 réglé), un badge vert avec facture : « Lemme par double
linéarité, déroulé ; terminaison par la suite des restes formée par récursion et la descente
infinie ; $\mathrm{pgcd}(x,0) = x$ par la borne des diviseurs. »

**C3. Le badge du lemme d'Euclide affirme une caractérisation dont seule une implication est
démontrée.** Ligne 131 : « C'est **cette** propriété — pas “n'avoir que deux diviseurs” — qui
**caractérise** le nombre premier ».
Diagnostic : la réciproque (un $n \ge 2$ vérifiant la propriété d'Euclide est premier) n'est prouvée
nulle part. Elle tient en une ligne, avec des outils de la page.
Proposition : soit adoucir (« qui fait vraiment travailler le nombre premier »), soit ajouter :
« — et elle le caractérise bel et bien : si $n = ab$ avec $1 < a, b < n$, alors $n \mid ab$ mais
$n \nmid a$ ni $n \nmid b$, car $n \mid a$ donnerait $n \le a < n$ par la borne des diviseurs. »

**C4 (frontière). Facture du badge l. 61 légèrement incomplète** : « les lois de $\mathbb{Z}$ et la
règle des signes de l'encart précédent » — les preuves utilisent aussi le point (v) du ch. 6
($z > 0 \Rightarrow z \ge 1$, pour « $|a| \ge 1$ » et « $m \ge 1$ ») et la miette $(-x)z = -(xz)$.
Un mot (« et le paquet ordre × multiplication du chapitre 6 ») rendrait la facture exacte.

**C5 (frontière). Resultat TFA (l. 179), badge vert appuyé sur une esquisse pour l'unicité.**
L'abri est défendable (premier pas intégralement déroulé, itération de même nature, encart
honnêtement titré « esquisse ») mais gagnerait à être nommé dans les termes du contrat : dans
l'encart, « De proche en proche » → « par récurrence sur $r$, le nombre de facteurs » (le cours
refuse ailleurs les points de suspension non soldés, cf. ch. 7) ; dans le badge, « unicité par le
lemme d'Euclide, premier pas déroulé, itération par récurrence sur le nombre de facteurs ».

**Passe C : 3 constats (+ 2 frontières).**

---

## Passe D — Vocabulaire et cohérence

**D1. Le compte « trois fois » du fil rouge est faux.**
Ligne 25 : « elle va servir **trois fois** » (division, terminaison d'Euclide, Bézout) ; le corps
numérote « premier service » (l. 43), « deuxième service » (l. 75), « troisième service ! » (l. 93) —
puis la l. 139 invoque le bon ordre une **quatrième** fois, sans numéro (« le bon ordre lui donne un
plus petit élément $p$ »), et la récurrence forte (l. 165) en est une cinquième, indirecte.
Proposition : « elle va servir **quatre fois** » avec le quatrième item (« …et le plus petit
*diviseur dépassant 1* d'un entier sera son plus petit facteur premier ») ; l. 139 : « (**quatrième
service**) ». Adapter « les trois portes » en conséquence.

**D2. « La démonstration qui clôt ce chapitre » (l. 19) : inexact.**
L'infinitude des premiers ne clôt pas le chapitre — suivent le théorème fondamental (avec ses
démonstrations) puis la répartition. Proposition : « Le joyau de ce chapitre — l'infinité des
nombres premiers — a été écrit par Euclide… ».

**D3. $\mathbb{N}^*$ n'est défini nulle part dans le corpus.**
Lignes 35, 53, 91 : « $b \in \mathbb{N}^*$ », « $I \cap \mathbb{N}^*$ ». Le ch. 7 définit
$\mathbb{Z}^* = \mathbb{Z} \setminus \{0\}$, mais $\mathbb{N}^*$ n'apparaît dans aucune page amont
lue ni au glossaire. Proposition, première occurrence : « $b \in \mathbb{N}^*$ — les naturels non
nuls, sur le modèle de $\mathbb{Z}^*$ du chapitre 7 ».

**D4. La notation $\mathrm{pgcd}(a,b)$ suppose l'unicité du plus grand élément — jamais dite.**
Ligne 63. Le ch. 8 s'imposait ce scrupule pour $\sup$ (« c'est cette unicité qui légitime la
notation »). Proposition : « — unique : deux plus grands éléments se majorent mutuellement, et
l'antisymétrie les identifie ; d'où la *notation* $\mathrm{pgcd}(a,b)$. » (Se combine avec C1.)

**D5. La description annonce « lemme d'Euclide/Gauss » ; Gauss est absent du corps.**
Frontmatter l. 5. Le lemme de Gauss ($d \mid ab$ et $\mathrm{pgcd}(d,a) = 1 \Rightarrow d \mid b$)
n'est ni énoncé ni nommé — alors même que les étapes 2–4 de l'encart le démontrent en passant (seule
la coprimalité y sert, pas la primalité). Proposition : soit retirer « /Gauss » de la description,
soit ajouter une remarque d'une ligne après l'encart : « Le même calcul, primalité mise à part,
démontre le *lemme de Gauss* : si $d \mid ab$ et $\mathrm{pgcd}(d,a) = 1$, alors $d \mid b$ — seule
la coprimalité a servi aux étapes 2 à 4. »

**D6. L'énoncé du TFA en puissances excède ce que la preuve établit.**
Ligne 177 : « $n = p_1^{\,\alpha_1} \cdots p_m^{\,\alpha_m}$ de manière unique à l'ordre des facteurs
près ». Outre $p^\alpha$ non défini (B3), la forme en puissances exige les $p_i$ **distincts** (sinon
$2^2 \cdot 3$ et $2^1 \cdot 2^1 \cdot 3$ seraient deux écritures) et un regroupement des facteurs
égaux — étapes jamais faites ; l'esquisse prouve l'unicité *des listes de premiers* à l'ordre près.
Proposition : énoncer le Resultat conformément à la preuve — « $\forall n \ge 2$, $n = p_1 \cdots
p_r$, produit de premiers, unique à l'ordre des facteurs près » — et garder les puissances en
remarque, avec la définition d'une ligne de B3 et « en regroupant les facteurs égaux ».

**D7. La section « répartition » emploie des notations d'aval sans le dire.**
Lignes 191–197 : $\pi(x)$ (« le *nombre* de premiers $\le x$ » — cardinal fini, partie III),
$\sim$ (équivalence asymptotique), $\ln$, $x \to +\infty$ : rien de tout cela n'est défini en amont
(l'analyse arrive en partie V). Le badge-citation couvre la *preuve*, pas la *langue* de l'énoncé.
Proposition, une parenthèse d'honnêteté sous le Resultat : « (Le logarithme et l'équivalence
asymptotique $\sim$ n'arrivent qu'en partie V, et compter les premiers $\le x$ relève du “fini” de la
partie III : l'énoncé est cité pour le paysage — sa langue, comme sa preuve, vit en aval de ce
chapitre.) »

**D8. Glossaire ≠ page sur la division euclidienne.**
`glossary.ts` l. 66 : « Pour a et b > 0, unique écriture… » — la page démontre le théorème pour
**tout** $a \in \mathbb{Z}$ (et c'est cette force-là que Bézout utilise, avec $a$ quelconque).
Proposition : « Pour a ∈ ℤ et b > 0, unique écriture a = bq + r avec 0 ≤ r < b. »

**D9 (frontière). « Sans en changer une ligne » / « intacte depuis 23 siècles ».**
Lignes 19 et 153. La démonstration des *Éléments* (IX.20) est directe — toute liste finie de
premiers en omet un — et non par l'absurde comme l'encart (« Supposons les premiers en nombre
fini »). La légende de la vidéo (l. 135) décrit d'ailleurs la version directe, en léger décalage
avec l'encart. Pour un cours qui revendique l'exactitude : « nous en reproduirons l'idée, intacte »
serait irréprochable. Signalé comme frontière (simplification historique répandue).

**D10 (frontière). La promesse « forme irréductible » du ch. 7 n'est pas soldée ici.**
Ch. 7, l. 185/201 : « On ne l'appellera “forme irréductible” que plus tard, quand le pgcd aura donné
un sens précis à “sans diviseur commun” (partie IV) ». Le pgcd est né dans ce chapitre ; la page n'y
revient pas. Le lieu de solde peut être un chapitre ultérieur de la partie IV (hors corpus de cette
relecture) — à vérifier là-bas ; sinon, deux lignes ici (via le lemme de Gauss de D5) suffiraient.

**Passe D : 8 constats (+ 2 frontières).**

---

## Passe E — Auto-contrôle

Candidats examinés puis **rejetés** (pour mémoire, afin qu'une relecture future ne les rouvre pas) :

- $-(-x) = x$ dans $\mathbb{Z}$ (utilisé l. 41 via $a - b(-|a|)$) : immédiat sur la définition du
  ch. 6, $-[(a,b)] := [(b,a)]$ — outil sobre disponible, pas de constat.
- Trichotomie du carré (l. 37) : couverte par la forme canonique, citée par le lien Prereq.
- « $\mathrm{pgcd}(p,a) = 1$ » (l. 121) : le pas tacite « le pgcd est $\ge 1$ car $1$ est diviseur
  commun » est à trois mots du texte — pas de constat.
- « $2a \ge 0$ si $a \ge 0$ », « $r - b < r$ », « la somme de deux $\ge 0$ est $\ge 0$ » (l. 41–47,
  91) : micro-pas d'une ligne dont les outils exacts (compatibilité additive, ch. 5/6) sont cités à
  proximité — pas de constat.
- Les vérifications numériques (17 = 5·3+2 ; 252/198 → 18 ; 30031 = 59 × 509 ; 4×10¹⁸ ; 246 ;
  Hadamard–La Vallée Poussin 1896 ; Zhang 2013/Polymath8b 2014) : toutes recontrôlées, exactes.

Reclassés **frontière** plutôt que constat : A6 (liste vide), A7 (identification $\mathbb{N} \subseteq
\mathbb{Z}$), B4 (valeur absolue), C4 (facture l. 61), C5 (abri de l'unicité), D9 (histoire), D10
(promesse du ch. 7).

Une seconde itération complète des passes A→D après rédaction n'a rien produit de neuf.

**Passe E : 0 constat nouveau.**

---

## Points de style (hors constats)

1. L. 37 : la « règle des signes minimale » re-démontre le point (i) du paquet « ordre ×
   multiplication » du ch. 6, que le chapitre utilise par ailleurs tacitement (le (v) en A3/C4).
   Citer le paquet une fois pour toutes serait plus cohérent — mais la re-dérivation autonome est
   défendable pédagogiquement ; au choix de l'auteur.
2. L. 121 : « $p \nmid a$ » jamais glosé — « ($p$ ne divise pas $a$) » à la première occurrence.
3. « Théorème de Bézout » (page) vs « Identité de Bézout » (glossaire) : deux noms pour le même
   énoncé ; harmoniser ou assumer (usage courant des deux).
4. Imports `Hypotheses` et `Tournant` (l. 10, 13) inutilisés sur la page — sans effet, comme
   ailleurs dans le cours.

---

## Priorités

1. **B2** — former les produits finis et les listes (mot de charpente + Prereq partie III) : porte
   deux théorèmes-phares sous badge vert (infinitude, TFA).
2. **A1** — former la suite des restes (fonction reste + récursion) pour que la descente infinie
   s'applique comme annoncé ; à défaut, adoucir « très exactement ». (Puis C2 : badger l'encart.)
3. **A4 + A3** — combler les sous-pas manquants des preuves vertes (cas $b \le 0$ ; réductions par
   la borne des diviseurs, deux occurrences ; $p \ge 2$).
4. **C3 + A2** — les deux « équivalences » à un seul sens démontré (« caractérise » du badge
   d'Euclide ; réciproque de « premiers entre eux ») : une ligne chacune.
5. **C1 + D4** — badges bleus des cinq définitions ; poser la définition du pgcd et l'unicité qui
   légitime sa notation.
6. **B3 + D6** — énoncer le TFA en produit simple (ou définir $p^\alpha$ et dire le regroupement).
7. **D1, D2, D3, D5, D7, D8** — corrections d'une ligne chacune (compte « trois fois », « clôt »,
   $\mathbb{N}^*$, « /Gauss », notations d'aval du TNP, glossaire).
8. Frontières à trancher au fil de l'eau : A6, A7, B4, C4, C5, D9, D10 (D10 : vérifier le solde de
   la promesse « forme irréductible » lors de la relecture d'anneaux-corps ou de polynômes).
