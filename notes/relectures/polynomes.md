# Relecture — ch. 17 « Les polynômes et leurs racines » (`partie-iv/polynomes.mdx`)

Relecture en cinq passes (A-E), méthode du pilote. Rapport autonome : provenance,
constats numérotés (citation → diagnostic → proposition minimale), style à part,
priorités en fin.

---

## Passe 0 — Provenance

**SHA du dépôt** (`git rev-parse HEAD` dans `/home/sfaurite/projets/cqfd`) :
`2330a69723d903d1a4b48e2871bb4980e58bb811`

Fichiers lus intégralement avec l'outil Read (aucune autre source : ni web, ni git,
ni mémoire d'une version antérieure) :

| Fichier | Lignes | Premier titre de section |
|---|---|---|
| `src/pages/maths/partie-iv/polynomes.mdx` | 194 | « Un polynôme n'est pas une expression » |
| `src/pages/maths/partie-iv/anneaux-corps.mdx` | 172 | « Deux fils qui se rejoignent » |
| `src/pages/maths/partie-iv/arithmetique.mdx` | 219 | « Le plus vieux chapitre, et le plus vivant » |
| `src/pages/maths/partie-iv/groupes.mdx` | 257 | « L'algèbre, ou l'art de ne démontrer qu'une fois » |
| `src/pages/maths/partie-ii/arithmetique-de-n.mdx` | 255 | « Qu'est-ce que 2 + 2 ? » |
| `src/pages/maths/partie-ii/complexes.mdx` | 206 | « Le scandale des « imaginaires » » |
| `src/pages/maths/methodologie.mdx` | 54 | « Les quatre niveaux » |
| `src/pages/maths/comment-lire.mdx` | 100 | « Les encadrés « Hypothèses de départ » » |
| `src/data/maths/glossary.ts` | 99 | (fichier TS, pas de section — glossaire) |

Consultés en plus par grep ciblé, pour les renvois croisés uniquement :
`partie-iii/denombrables.mdx` (l. 164-165), `partie-iii/diagonale-cantor.mdx`
(l. 151, 157, 161), `partie-v/continuite.mdx` (l. 212-226), `partie-v/derivation.mdx`,
`partie-v/integrale.mdx`, `partie-vi/synthese.mdx` (l. 70), `partie-vi/axiome-du-choix.mdx`.

**Cohérence d'ensemble (renvois dans les deux sens)** — vérifiée, aucune incohérence
bloquante :

- Numérotation : groupes = ch. 14 (polynomes l. 187 « chapitre 14 » ✓ ; groupes l. 221
  annonce « chapitre 16 » pour ℤ/pℤ ✓), arithmetique = ch. 15, anneaux-corps = ch. 16,
  polynomes = ch. 17. Denombrables = ch. 11, diagonale-cantor = ch. 12.
- Dette « au plus n racines » : denombrables l. 165 cite « par anticipation… démontré au
  chapitre sur les polynômes (chapitre 17) » ↔ polynomes l. 161 « au chapitre 11 …
  l'anticipation est honorée » ✓. Diagonale-cantor l. 151/157 s'y adosse aussi
  (« soldée au chapitre 17 ») — le corps du ch. 17 ne crédite que le ch. 11 : voir D2.
- TFA : complexes l. 197-204 (énoncé, cité sans preuve, réf., « le chapitre des polynômes
  en donnera une esquisse ») ↔ polynomes l. 171/174 (« énoncé au chapitre 9 ») ✓.
- « Bornes atteintes » promises à la partie V : continuite.mdx l. 212-220 établit le cas
  **une variable sur [a, b]** seulement — jamais la version deux variables/disque fermé
  requise par l'esquisse d'Argand : voir C1. La synthèse (ch. 27, l. 70) classe
  d'ailleurs le TFA parmi les théorèmes « cités sans preuve complète (esquisse honnête
  au ch. 17) », cohérent avec cette lecture.
- Toutes les cibles `<Prereq>` de la page existent et contiennent bien le résultat
  invoqué (Fermat, intègre/diviseurs de zéro, récurrence forte, division euclidienne de
  ℤ, TFA énoncé, Lagrange/ch. 14).

Les cinq passes ont été bouclées deux fois ; la seconde boucle complète n'a rien
produit de neuf.

---

## Passe A — Trace des dépendances

**A1. La structure d'anneau de $A[X]$ n'est jamais établie — alors que toutes les
preuves de la page s'y appuient.**
Citations : l. 101 « $A_1 := A - a_n\, b_m^{-1}\, X^{\,n-m}\, B$ » ; l. 105
« $A = B\,(a_n b_m^{-1} X^{\,n-m} + Q_1) + R$ » ; l. 107 « $B(Q - Q') = R' - R$ » ;
l. 121 « Les deux sont des *anneaux euclidiens* ».
Diagnostic : l'existence et l'unicité de la division euclidienne, l'équivalence
racine ⟺ facteur et le théorème du degré manipulent librement associativité,
commutativité, distributivité et lois du groupe additif **dans $A[X]$** (soustraire,
factoriser $B$, distribuer) ; or la page pose les deux opérations (l. 27) et ne vérifie
jamais — ni ne déclare routinier avec modèle — qu'elles font de $A[X]$ un anneau
commutatif. Le ch. 9 avait exactement ce scrupule pour ℂ (« Vérification-type : la
distributivité », complexes l. 81-83) ; ici, rien, et la seule affirmation explicite
(« anneaux euclidiens », l. 121) est dans un encart sans badge. Tous les badges verts
de la page en héritent.
Proposition minimale (voix du cours), après la l. 31 : un court encart
« Vérification-type » déroulant **une** loi de convolution coefficient par coefficient
— par exemple la distributivité : $\big((a+b)\cdot c\big)_n = \sum_k (a_k + b_k)\,
c_{n-k} = \sum_k a_k c_{n-k} + \sum_k b_k c_{n-k} = (a\cdot c)_n + (b\cdot c)_n$, par
distributivité dans $A$ et scission de la somme — suivi d'un badge vert : « Ces
formules font de $A[X]$ un anneau commutatif : chaque loi se vérifie casier par
casier sur ce modèle exact, comme au chapitre 9 pour ℂ ; l'associativité du produit,
la plus longue, réarrange la somme triple $\sum_{i+j+k=n} a_i b_j c_k$ des deux
côtés. »

**A2. Le micro-théorème d'anneau $a \cdot 0 = 0$ est utilisé deux fois et démontré
nulle part.**
Citations : l. 85 « Si $ab = 0$ avec $a \neq 0$, multiplier par $a^{-1}$ donne $b = 0$
— une ligne » ; l. 135 « $\widetilde{P}(a) = (a - a)\,\widetilde{Q}(a) + r = 0 + r$ ».
Diagnostic : la « ligne » de la l. 85 calcule $a^{-1}(ab) = a^{-1}\cdot 0$ et conclut
$b = 0$ : elle exige $a^{-1} \cdot 0 = 0$. De même l. 135, $0 \cdot \widetilde{Q}(a)
= 0$. Or ce fait n'est un axiome ni d'anneau ni de corps ; le ch. 16 ne démontre aucun
micro-théorème d'anneau (le ch. 9 l'avait calculé pour ℂ concrètement, complexes
l. 172, ce qui ne couvre pas un anneau abstrait). Même emploi tacite dans « $a^p = 0$
si $a = 0$ » (l. 61).
Proposition minimale, à insérer vers la l. 85 avant « tout corps est intègre » :
« Un micro-théorème d'anneau, d'abord, qui servira sans cesse : $a \cdot 0 = 0$ —
car $a \cdot 0 = a\,(0 + 0) = a\cdot 0 + a \cdot 0$, et la simplification dans le
groupe $(A, +)$ (théorème 3 du chapitre 14) conclut. »

**A3. Les conventions sur $-\infty$ ne sont jamais posées, et les cas du polynôme nul
échappent aux preuves.**
Citations : l. 75 « On pose $\deg 0 = -\infty$ » ; l. 93 « $\deg R < \deg B$ » ;
l. 77 « $\deg(PQ) = \deg P + \deg Q$ » ; l. 99 « par récurrence **forte** sur
$\deg A$ ».
Diagnostic : (i) la condition $\deg R < \deg B$ avec $R = 0$ n'a de sens que si
$-\infty < n$ est convenu — jamais dit ; (ii) le théorème du degré, énoncé sans
hypothèse $P, Q \neq 0$, n'est démontré que pour deux facteurs non nuls (la preuve
prend les dominants) : le cas nul exige la convention $-\infty + d = -\infty$ et le
micro-théorème $0 \cdot Q = 0$ (A2) ; (iii) la récurrence forte du ch. 5 porte sur ℕ,
et $\deg A = -\infty$ (cas $A = 0$, ou $A_1 = 0$ à la l. 103) n'y entre pas — le cas
est bien absorbé par « Si $\deg A < \deg B$ » mais seulement via la convention (i).
La preuve du corollaire « au plus $n$ racines » (l. 151) applique aussi le théorème du
degré à $(X - a)Q$ sans avoir exclu $Q = 0$ au préalable.
Proposition minimale, à la l. 75 : « On pose $\deg 0 = -\infty$, avec les deux
conventions qui font tourner les énoncés : $-\infty < n$ pour tout entier, et
$-\infty + d = -\infty$ — ainsi la condition $\deg R < \deg B$ accepte $R = 0$, la
récurrence sur le degré traite le polynôme nul dans son cas de base, et le théorème du
degré ci-dessous couvre aussi un facteur nul, où les deux membres valent $-\infty$
($0 \cdot Q = 0$ : micro-théorème ci-dessus). »

**A4. L'unicité de la division invoque tacitement $\deg(R' - R) < \deg B$, c'est-à-dire
la borne « degré d'une somme ≤ max des degrés », jamais énoncée.**
Citation : l. 107 « le membre de droite un degré $< \deg B$ ».
Diagnostic : sous-pas d'une preuve déroulée — pourquoi $\deg(R' - R) < \deg B$ ?
Parce qu'au-delà du plus grand des deux degrés, les casiers des deux termes sont
vides ; ce petit lemme n'existe nulle part.
Proposition minimale, incise à la l. 107 : « …le membre de droite un degré
$< \deg B$ — le degré d'une somme ne dépasse aucun des deux termes : au-delà, leurs
casiers sont vides casier par casier — : impossible. »

**A5. Le comptage final de la preuve « au plus $n$ racines » est invoqué sans outil.**
Citation : l. 151 « Ainsi toute racine de $P$ est $a$ ou une racine de $Q$ ; or $Q$
[…] en a au plus $n$ par hypothèse de récurrence. Total : au plus $n + 1$. »
Diagnostic : le pas « sous-ensemble de $\{a\} \cup (\text{racines de } Q)$, donc au
plus $n+1$ éléments » est un fait de cardinalité finie ; la page ne fixe même pas le
sens formel de « au plus $n$ racines » (une injection dans $n$). Les outils existent
en amont (lemmes de comptage du ch. 14, lemme des tiroirs du ch. 10) mais ne sont pas
cités — c'est pourtant LE théorème que deux chapitres attendaient.
Proposition minimale, incise à la l. 151 : « Total : au plus $n + 1$ — « au plus $k$
racines » signifiant : elles s'injectent dans $k$ ; ici, envoyons $a$ sur $n$ et toute
autre racine sur son image par l'injection de l'hypothèse de récurrence — injectif,
puisque $a$ est seul à viser $n$ (lemmes de comptage du chapitre 14). »

**A6 (frontière). L'encart « corps infini » (l. 69-71) fait trois emprunts tacites.**
Citation : l. 70 « si $\widetilde{P} = \widetilde{Q}$, le polynôme $P - Q$ s'annule en
une infinité de points ; or (corollaire démontré plus bas) […] ».
Diagnostic : (i) $\widetilde{P-Q} = \widetilde{P} - \widetilde{Q}$ suppose que
l'évaluation respecte l'opposé (homomorphisme additif — une ligne, tacite) ;
(ii) le corollaire vaut sur un anneau **intègre**, et « corps ⇒ intègre » n'est
démontré qu'à la l. 85, plus bas — non signalé, contrairement au corollaire lui-même ;
(iii) « une infinité de racines » ⇒ « plus de $n$ » demande d'extraire $n+1$ points
distincts d'un ensemble infini (ch. 10). L'encart est un plusloin qui assume déjà un
renvoi vers le bas : constat-frontière, une incise suffit.
Proposition minimale : « …s'annule en une infinité de points — l'évaluation respecte
aussi la différence, et un ensemble infini fournit toujours $n+1$ points distincts
(chapitre 10) — ; or (corollaire démontré plus bas, applicable car tout corps est
intègre — démontré plus bas aussi) […] ».

**Passe A : 6 constats** (dont 1 frontière).

---

## Passe B — Formations ensemblistes

**B1. Aucun « mot de charpente » : $A[X]$, les graphes de $+$ et $\times$,
l'évaluation $\widetilde{P}$ et l'application $P \mapsto \widetilde{P}$ ne sont
jamais formés.**
Citations : l. 25 « On note $A[X]$ leur ensemble » ; l. 56 « À tout $P = \sum a_i X^i$
on associe sa **fonction** $\widetilde{P} : A \to A$ » ; l. 70 « l'application
$P \mapsto \widetilde{P}$ est injective ».
Diagnostic : le ch. 9 fait ce travail explicitement (« Mot de charpente », complexes
l. 100) ; ici, rien. Une « suite d'éléments de $A$ » n'est même pas raccrochée au
ch. 3 (fonction $\mathbb{N} \to A$). L'ambiant existe pourtant partout : les suites
vivent dans $\mathcal{P}(\mathbb{N} \times A)$, les graphes des opérations dans
$(A[X] \times A[X]) \times A[X]$, celui de $\widetilde{P}$ dans $A \times A$, celui de
$P \mapsto \widetilde{P}$ dans $A[X] \times \mathcal{P}(A \times A)$ — séparation,
aucun remplacement nécessaire.
Proposition minimale, une phrase après la l. 25 (ou en fin de section) : « Mot de
charpente, comme au chapitre 9 : une suite est une fonction $\mathbb{N} \to A$
(chapitre 3), et $A[X]$ se forme par séparation parmi elles ; les graphes de $+$, de
$\times$, de chaque évaluation $\widetilde{P}$ — et de $P \mapsto \widetilde{P}$
lui-même — se forment par séparation dans les produits cartésiens appropriés. »

**B2. Les sommes finies $\sum$ — qui définissent le produit lui-même — ne sont jamais
formées ni déclarées.**
Citations : l. 27 « $(a \cdot b)_n := \sum_{i+j=n} a_i b_j = \sum_{k=0}^{n} a_k\,
b_{n-k}$ » ; l. 56 « $x \mapsto \sum a_i x^i$ » (borne de sommation non spécifiée) ;
l. 77 « Le coefficient de $X^{m+n}$ dans $PQ$ est $\sum_{i+j=m+n} a_i b_j$ ».
Diagnostic : l'opération centrale du chapitre est définie par une somme itérée dans un
anneau abstrait : sa définition (récursion sur la longueur), ses manipulations
(scinder, regrouper, ignorer les termes nuls — utilisées l. 77 « seul survit
$a_m b_n$ », l. 126, l. 135) et l'indépendance de $\widetilde{P}(x)$ vis-à-vis du rang
de troncature ne sont établies nulle part. Idem pour les puissances $x^i$ et le
produit itéré $(X - z_1)\cdots(X - z_n)$ de la l. 169. Le théorème de récursion
(ch. 5) est le bon outil, il suffit de le dire une fois.
Proposition minimale, à coupler avec B1 : « Les sommes finies $\sum_{k=0}^{n}$ — et
les puissances $x^i$, et les produits itérés — se définissent par le théorème de
récursion du chapitre 5 ; leurs manipulations (scinder une somme, regrouper, ignorer
des termes nuls, tronquer au-delà du support) sont des récurrences immédiates sur la
longueur, par associativité et commutativité de $+$ dans $A$ — déclarées une fois ici,
utilisées sans bruit ensuite. »

**B3. La clôture des opérations (loi interne) n'est jamais vérifiée.**
Citation : l. 25 « On note $A[X]$ leur ensemble, muni de deux opérations ».
Diagnostic : que la somme et le produit de deux suites **presque nulles** soient
presque nuls — sans quoi les « opérations » ne sont pas des opérations sur $A[X]$ —
n'est jamais dit. Pour le produit : au-delà de $N + M$, chaque terme $a_i b_j$ de la
convolution a $i > N$ ou $j > M$.
Proposition minimale, incise à la l. 27 ou dans l'encart de A1 : « — lois internes :
au-delà de la somme des deux supports, tous les casiers du produit sont vides, et la
somme se vérifie casier par casier — ».

**B4. La bonne définition du degré (existence du plus grand indice non nul) est
invoquée sans preuve.**
Citation : l. 75 « le **degré** $\deg P$ est le plus grand $n$ tel que $a_n \neq 0$ ».
Diagnostic : c'est une propriété structurelle (être bien défini) : le support est non
vide ($P \neq 0$ ⟺ un coefficient non nul, par extensionnalité des fonctions), mais son
**maximum** demande qu'il soit majoré — « fini ⇒ majoré » est un lemme tacite. Le plus
sobre : lire « presque nulle » comme « nuls à partir d'un certain rang » (ce que la
l. 48 fait déjà : « s'arrêtant après le rang $n$ »), puis invoquer le bon ordre étendu
du ch. 8 (partie non vide majorée — déjà cité par le ch. 15, arithmetique l. 63).
Proposition minimale, l. 25 : « …**presque nulle** : nuls à partir d'un certain rang
(de façon équivalente : tous nuls sauf un nombre fini). » — puis l. 75 : « …le plus
grand $n$ tel que $a_n \neq 0$ — il existe : l'ensemble de ces $n$ est non vide et
majoré, et le bon ordre étendu du chapitre 8 fournit son plus grand élément. »

**B5. Les quantificateurs du Résultat « Division euclidienne dans K[X] » sont sans
domaine.**
Citation : l. 93 « $\forall A, \ \forall B \neq 0, \ \exists!\,(Q, R) : \dots$ ».
Diagnostic : contrairement au style maison (cf. arithmetique l. 53 : « $\forall a \in
\mathbb{Z},\ \forall b \in \mathbb{N}^*$… »), ni $A$, ni $B$, ni $(Q,R)$ ne sont
typés.
Proposition minimale : « $\forall A \in K[X],\ \forall B \in K[X] \setminus \{0\},\
\exists!\,(Q, R) \in K[X]^2 : \dots$ ».

**Passe B : 5 constats.**

---

## Passe C — Contrat des badges

**C1. Le badge vert du théorème fondamental de l'algèbre (l. 171) fait deux promesses
que la page ne tient pas — le constat le plus sensible de la relecture.**
Citation : l. 171 « Démontré **modulo un ingrédient différé** : la *factorisation* à
partir d'une racine est établie ici (racine ⟺ facteur, degré, récurrence […]) ;
l'*existence* de la première racine […] est esquissée ci-dessous et sa pièce manquante
(bornes atteintes) sera soldée en partie V. »
Diagnostic : (i) « établie ici » — aucune récurrence de factorisation n'est déroulée
sur la page : les ingrédients y sont (racine ⟺ facteur, théorème du degré), mais
l'assemblage $P = c\,(X-z_1)\cdots(X-z_n)$ n'apparaît nulle part ; le contrat du
badge vert exige soit la preuve déroulée, soit un modèle **nommé** — or la récurrence
d'« au plus $\deg P$ racines » (l. 147-153), déroulée juste au-dessus, est exactement
de cette nature (extraire une racine, diviser, contrôler le degré, recommencer) et
n'est pas nommée. (ii) « sera soldée en partie V » — vérifié dans le corpus : la
partie V (continuite.mdx l. 212-220) n'établit les bornes atteintes que pour une
fonction **d'une variable sur $[a,b]$** ; la version deux variables/disque fermé
requise par Argand n'est établie nulle part dans le cours, ce que l'encart lui-même
reconnaît trois lignes plus bas (l. 177 : « bornes atteintes en deux variables
réelles […] dépassent ce chapitre ») et que la synthèse confirme (ch. 27 l. 70 : TFA
rangé parmi les théorèmes **cités** sans preuve complète). Le badge promet donc un
règlement qui n'aura pas lieu.
Proposition minimale (badge reformulé, voix du cours) : « Démontré **modulo un
ingrédient cité** : la *factorisation* à partir d'une racine se déroule par la
récurrence même d'« au plus $\deg P$ racines » ci-dessus — extraire une racine,
diviser par $(X - z_1)$, le degré descend d'un cran, recommencer ; $\mathbb{C}$ est
intègre, comme tout corps — ; l'*existence* de la première racine, le cœur
<Prereq>énoncé au chapitre 9</Prereq>, garde le statut d'une citation (réf. au
chapitre 9), dont l'esquisse d'Argand ci-dessous donne l'idée : la partie V n'établira
les bornes atteintes qu'en une variable, et le passage au disque dépasse ce cours —
la synthèse le recense. » — et, dans l'encart l. 177, remplacer « fait que nous
**renvoyons prospectivement à la partie V**, où les bornes atteintes d'une fonction
continue seront établies » par « fait dont la partie V établira la version en une
variable, sur un segment ; sa version en deux variables, celle qu'il faut ici, dépasse
ce cours ».

**C2. Le badge « évaluation respecte × » (l. 126) invoque « routinier au sens du
contrat des badges » sans modèle de même nature nommé et déroulé.**
Citation : l. 126 « c'est un réarrangement de sommes finies […] — routinier au sens du
contrat des badges, mais pas « immédiat » : de l'encre, aucune idée. »
Diagnostic : le contrat (methodologie l. 25-26) exige, pour « routinier », « le
mécanisme complet déroulé juste à côté sur un cas représentatif », le badge nommant ce
modèle. Le seul calcul déroulé de la page ($X^2$, l. 33-46) est une convolution de
coefficients — pas un réarrangement de double somme d'évaluation. Aucun modèle de la
bonne nature n'existe sur la page.
Proposition minimale : dérouler le cas représentatif en une ligne dans le texte —
« modèle sur deux binômes : $(a_0 + a_1 x)(b_0 + b_1 x) = a_0 b_0 + (a_0 b_1 + a_1
b_0)\,x + a_1 b_1 x^2$ — exactement les casiers $0, 1, 2$ de la convolution ; le cas
général répète ce geste, par récurrence sur les degrés » — et faire dire au badge :
« routinier sur le modèle des deux binômes, déroulé ci-contre ».

**C3. L'encart « ℤ et K[X] : le même théorème deux fois » (l. 110-122) affirme sans
badge ni référence des théorèmes jamais démontrés dans le cours.**
Citation : l. 116-121 « pgcd, algorithme d'Euclide | théorème de Bézout | […]
factorisation unique […] Les deux sont des *anneaux euclidiens* : une seule et même
démonstration les régit. »
Diagnostic : pgcd, Bézout, factorisation unique **dans $K[X]$** ne sont établis nulle
part (seule la division euclidienne l'est, ligne du tableau « ci-dessus ») ; « anneau
euclidien » n'est défini nulle part. Affirmation notable sans badge — hors contrat
(comment-lire l. 76 : « chaque affirmation notable porte une pastille »).
Proposition minimale, en fin d'encart : « Nous l'*affirmons* ici en survol — seule la
division euclidienne est démontrée sur cette page ; le reste de la colonne de droite
s'obtient en recopiant mot pour mot les preuves du chapitre 15, ce que nous ne
referons pas. <Badge niveau="demontre">Théorèmes classiques, cités sans preuve — la
même mécanique que ℤ, division euclidienne en tête. <a href="…">réf. ↗</a></Badge> »
(ou, plus sobre encore : requalifier la phrase en annonce explicite, sans tableau
modifié).

**C4. Le badge vert de l'écriture familière (l. 52) revendique une vérification qui
n'est pas déroulée, sans nommer son modèle — et l'unité $X^0$ n'existe pas.**
Citation : l. 48-52 « remarquons que $X^i$ est la suite valant $1$ au casier $i$ »
puis « L'écriture familière […] *est* la suite de ses coefficients — une simple
traduction, vérifiée depuis les définitions. »
Diagnostic : la vérification générale demande (i) $X^i$ = suite unité du casier $i$,
par récurrence sur $i$ (seul $X^2$ est déroulé — modèle de la bonne nature, mais non
nommé par le badge) ; (ii) $X^0$, c'est-à-dire l'unité $1 = (1, 0, 0, \dots)$ de
$A[X]$, jamais définie ni vérifiée neutre ; (iii) le produit $(a_i, 0, \dots) \cdot
X^i$ = suite valant $a_i$ au casier $i$ — une convolution jamais calculée.
Proposition minimale : à la l. 31, « Posons $X := (0,1,0,0,\dots)$ — et $X^0 := 1 :=
(1, 0, 0, \dots)$, neutre du produit : dans $(1 \cdot b)_n = \sum_k 1_k\, b_{n-k}$,
seul $k = 0$ contribue » ; et badge l. 52 reformulé : « …une simple traduction : le
mécanisme complet est celui du calcul de $X^2$ ci-dessus, répété casier par casier
($X^{i+1} = X^i \cdot X$ par récurrence, puis produit par la constante $a_i$ — même
convolution à un seul terme survivant). »

**C5. L'affirmation « $x^5 - x - 1 = 0$ n'admet aucune résolution par radicaux »
(l. 192) est une affirmation notable sans badge ni référence.**
Citation : l. 192 « certaines équations précises, comme $x^5 - x - 1 = 0$,
n'admettent d'ailleurs *aucune* résolution par radicaux. »
Diagnostic : le badge Abel–Ruffini (l. 190) couvre l'inexistence d'une formule
*générale*, pas ce fait *instancié* (qui exige de calculer le groupe de Galois de
cette équation-là). Vraie, mais nue.
Proposition minimale : accoler la référence — « …aucune résolution par radicaux —
son groupe, calculé par la théorie de Galois, est $S_5$ tout entier ; même
référence que ci-dessus. » (ou étendre l'infobulle du badge l. 190 pour couvrir
explicitement l'exemple).

**C6. L'identification $a \leftrightarrow (a, 0, 0, \dots)$ (l. 48) est posée sans
badge et sans vérification de plongement.**
Citation : l. 48 « Identifions enfin chaque $a \in A$ à la suite $(a, 0, 0, \dots)$ ».
Diagnostic : au ch. 9, l'identification analogue est adossée à un théorème de
plongement calculé (respect de $+$ et $\times$, injectivité) et porte un badge bleu
(complexes l. 67-71). Ici, rien : ni le calcul $(a,0,\dots)\cdot(b,0,\dots) =
(ab, 0, \dots)$ (une convolution à un terme), ni l'injectivité, ni le badge — alors
que la page s'appuie constamment sur les constantes (reste $r$, coefficients
$a_i X^i$, « $P$ est une constante $c$ », l. 149).
Proposition minimale : « Identifions enfin chaque $a \in A$ à la suite
$(a, 0, 0, \dots)$ — un plongement : la somme se lit casier par casier, et dans le
produit $\big((a,0,\dots)\cdot(b,0,\dots)\big)_n$, seul le terme $k = 0$ du casier
$n = 0$ survit, qui vaut $ab$ ; l'injectivité tient au premier casier.
<Badge niveau="admis">Convention d'identification, adossée à ce calcul — cinquième du
genre après $\mathbb{N} \subseteq \mathbb{Z}$, $\mathbb{Z} \subseteq \mathbb{Q}$,
$\mathbb{Q} \subseteq \mathbb{R}$ et $\mathbb{R} \subseteq \mathbb{C}$.</Badge> »

**Passe C : 6 constats.**

---

## Passe D — Vocabulaire et cohérence

**D1. « Racine » et « divise » (dans $A[X]$) ne sont définis nulle part.**
Citations : l. 128 (titre d'encart) « a est racine de P ⟺ (X − a) divise P » ;
l. 137 « $(X - a) \mid P$ (c'est-à-dire $r = 0$) ».
Diagnostic : le mot « racine » n'est posé ni sur la page ni en amont (le glossaire
n'en fait pas une entrée ; ch. 11 l'emploie informellement) ; « divise » n'est défini
qu'entre entiers (ch. 15, l. 61). La parenthèse de la l. 137 définit la divisibilité
par « $r = 0$ », ce qui n'est équivalent à « $\exists S,\ P = (X-a)S$ » que **via
l'unicité** de la division — disponible (la relecture l. 129 l'a réétablie pour ce
cas), mais non citée.
Proposition minimale, avant l'encart l. 128 : « Deux mots, une fois pour toutes :
$a$ est **racine** de $P$ lorsque $\widetilde{P}(a) = 0$ ; et $B$ **divise** $A$ dans
$A[X]$ comme au chapitre 15 : $\exists S \in A[X],\ A = BS$. » — et l. 137 : « …et
$(X - a) \mid P$ équivaut à $r = 0$ — sens direct par l'écriture $P = (X-a)Q + 0$,
sens retour par l'*unicité* de la division, réétablie ci-dessus pour ce cas — donc
à $\widetilde{P}(a) = 0$. »

**D2. La description annonce « la dette des ch. 11-12 soldée », le corps du texte ne
solde que le ch. 11.**
Citations : l. 5 « AU PLUS deg P RACINES démontré (la dette des ch. 11-12 soldée) » ;
l. 161 « au chapitre 11, pour prouver que les nombres algébriques sont dénombrables,
nous avions **cité par anticipation** ce « au plus $n$ racines » ».
Diagnostic : le ch. 12 s'adossait au même ingrédient (diagonale-cantor l. 151 :
« soldée au chapitre 17 » ; l. 157 : « modulo le même ingrédient différé ») et attend
donc son quitus ici ; le paragraphe de la l. 161 ne le mentionne pas.
Proposition minimale, l. 161 : « …nous avions **cité par anticipation** ce « au plus
$n$ racines » — et le chapitre 12 s'y adossait à son tour, pour l'existence des
transcendants. Il est maintenant démontré : l'anticipation est honorée, pour les deux
chapitres. »

**D3. Le compte « servira deux fois ci-dessous » (l. 85) oublie un emploi — au-dessus.**
Citation : l. 85 « qui servira deux fois ci-dessous ».
Diagnostic : les deux emplois d'aval sont exacts (l. 107, unicité ; l. 171, badge du
TFA). Mais l'encart de la l. 70 (plus haut dans la page) applique déjà « au plus $n$
racines » — théorème d'anneau **intègre** — à un *corps* infini : troisième emploi,
tacite et antérieur, de « corps ⇒ intègre ». Le compte est défendable stricto sensu
(« ci-dessous ») mais le lecteur de la l. 70 n'a aucun signal.
Proposition minimale : régler par A6 (incise à la l. 70 « applicable car tout corps
est intègre — démontré plus bas ») et, si l'on veut un compte exact, écrire l. 85 :
« qui servira deux fois ci-dessous — et que l'encart des corps infinis, plus haut,
escomptait déjà ».

**Passe D : 3 constats** (les nuances restantes sont regroupées dans les points de
style).

---

## Passe E — Auto-contrôle anti-faux-positifs

Chaque constat ci-dessus a été relu contre le texte complet avant émission :

- A2 : vérifié qu'aucune justification de $a \cdot 0 = 0$ n'existe ni à la l. 85, ni
  au ch. 16 (aucun micro-théorème d'anneau), ni au ch. 14 (groupes seulement) ; le
  calcul de complexes l. 172 est propre à ℂ.
- C1 : vérifié par grep que la partie V ne contient aucune version deux
  variables/disque des bornes atteintes, et que la synthèse (l. 70) classe le TFA en
  citation — le constat est corroboré par la comptabilité du cours lui-même.
- C2 : relu la l. 126 en entier — la longue incise entre tirets décrit le calcul mais
  ne le *déroule* pas et ne nomme aucun modèle ; le contrat (methodologie l. 25-26)
  exige le modèle nommé.
- A1 : cherché l'outil plus sobre — il n'y en a pas : les lois d'anneau de $A[X]$ sont
  utilisées symboliquement (factorisations, distributions), pas seulement des calculs
  de coefficients particuliers.
- La relecture de la division « dans tout anneau, diviseur unitaire » (l. 129) a été
  tracée pas à pas contre la preuve des l. 98-107 : les deux affirmations (existence :
  seule l'inversibilité du dominant ; unicité : seule la non-nullité du produit des
  dominants, plus la borne A4) sont **exactes** — aucun constat.
- Le compte des classes, les calculs $\mathbb{Z}/4$ et $\mathbb{Z}/8$ (l. 79-81,
  155-159), l'application de Fermat (l. 61 ; hypothèse $p \nmid a$ ⟺ $a \neq 0$ dans
  $\mathbb{F}_p$ : conforme), la numérotation des chapitres et les données historiques
  (Ruffini puis Abel 1824, Cardan/Ferrari, Argand) ont été vérifiés : rien à signaler.
- Constats-frontière explicitement marqués comme tels : A6, et les deux nuances
  rangées en style (caractéristique nulle, $\sqrt[5]{2}$).

**Passe E : 0 constat nouveau.** Une seconde boucle complète des passes A-D n'a rien
produit de plus.

---

## Points de style (hors constats)

1. **Définitions sans badge bleu** : $X$ (l. 31), le degré et le coefficient dominant
   (l. 75), la fonction $\widetilde{P}$ (l. 56) sont des définitions posées sans
   pastille, alors que la page badge ses définitions d'ouverture (l. 29) et que le
   style maison le fait presque partout. Uniformiser (trois badges « admis » d'un
   mot).
2. **« Algébriquement clos »** (l. 174) : glosé par « une racine suffit donc à tout »
   mais jamais défini au sens strict (tout polynôme non constant a une racine). Une
   parenthèse suffirait.
3. **Vocabulaire Galois** (l. 186-188) : « résoluble », « groupe simple », $S_5$,
   $A_5$ ne sont définis nulle part — l'encart s'annonce hors-parcours (« La preuve
   dépasse le cours »), c'est le régime des encarts-horizon du site ; acceptable, à
   garder en l'état ou préciser « vocabulaire non défini ici ».
4. **« Valables sur tout corps de caractéristique nulle »** (l. 182, frontière) : les
   radicaux des formules de Cardan/Ferrari vivent en général dans une *extension* du
   corps ; la citation couvre l'énoncé, mais « dans une extension convenable »
   serait plus exact.
5. **$\sqrt[5]{2}$** (l. 192, frontière) : la racine cinquième réelle n'est construite
   qu'en partie V (racines $n$-ièmes, ch. 20) — anticipation d'illustration, un mot
   (« construite en partie V ») la rendrait irréprochable.

---

## Priorités

1. **A1 + B2** — établir (ou abriter sous un modèle déroulé) la structure d'anneau de
   $A[X]$ et la machinerie des sommes finies : c'est le socle de *tous* les badges
   verts de la page ; un encart vérification-type (comme au ch. 9) + deux phrases de
   charpente suffisent.
2. **C1** — corriger le badge du théorème fondamental de l'algèbre : nommer la
   récurrence-modèle pour la factorisation, et retirer la promesse « soldée en
   partie V » (la partie V n'établit que le cas d'une variable ; la synthèse classe
   déjà le TFA en citation).
3. **A2** — démontrer $a \cdot 0 = 0$ (une ligne) : utilisé par « tout corps est
   intègre » et par l'évaluation en $a$.
4. **C6 + C4** — plongement des constantes (calcul + badge bleu, motif du ch. 9) et
   badge de l'écriture familière (nommer le modèle $X^2$, poser $X^0 = 1$).
5. **A3** — conventions $-\infty$ et cas du polynôme nul (théorème du degré, division).
6. **C2 + C3** — modèle déroulé pour « évaluation respecte × » ; badge/annonce
   honnête pour l'encart « anneaux euclidiens ».
7. **Incises d'une ligne** — A4 (degré d'une somme), A5 (comptage « au plus $n+1$ »),
   A6, B3 (clôture), B4 (bonne définition du degré), B5 (domaines des
   quantificateurs), D1 (racine/divise), D2 (ch. 12 crédité), D3, C5 (référence pour
   $x^5 - x - 1$).
8. **Style** — badges bleus manquants et nuances-frontière (points 1-5 ci-dessus).
