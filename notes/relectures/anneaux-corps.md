# Relecture — chapitre 16 « Anneaux, corps et arithmétique modulaire »

Fichier relu : `src/pages/maths/partie-iv/anneaux-corps.mdx`
Méthode : cinq passes (A trace des dépendances, B formations ensemblistes, C contrat des badges, D vocabulaire/cohérence, E auto-contrôle), bouclées jusqu'à épuisement.

---

## Passe 0 — Provenance

**SHA du dépôt** : `2330a69723d903d1a4b48e2871bb4980e58bb811` (git rev-parse HEAD dans `/home/sfaurite/projets/cqfd`).

Fichiers lus intégralement (chemin — lignes — premier titre de section) :

| Fichier | Lignes | Premier titre |
|---|---|---|
| `src/pages/maths/partie-iv/anneaux-corps.mdx` (chapitre relu) | 172 | « Deux fils qui se rejoignent » |
| `src/pages/maths/methodologie.mdx` | 54 | « Les quatre niveaux » |
| `src/pages/maths/comment-lire.mdx` | 100 | « Les encadrés « Hypothèses de départ » » |
| `src/data/maths/glossary.ts` | 99 | (pas de titre — interface `TermeGlossaire`) |
| `src/pages/maths/partie-iv/groupes.mdx` | 257 | « L'algèbre, ou l'art de ne démontrer qu'une fois » |
| `src/pages/maths/partie-iv/arithmetique.mdx` | 219 | « Le plus vieux chapitre, et le plus vivant » |
| `src/pages/maths/partie-i/relations-fonctions.mdx` | 150 | « Relier les objets entre eux » |
| `src/pages/maths/partie-ii/entiers-relatifs.mdx` | 258 | « Une soustraction qui n'existe pas encore » |
| `src/pages/maths/partie-ii/rationnels.mdx` | 215 | « La division en attente » |
| `src/pages/maths/partie-ii/reels-dedekind.mdx` | 395 | « Le dernier pas : combler les trous de ℚ » |
| `src/pages/maths/partie-ii/complexes.mdx` | 206 | « Le scandale des « imaginaires » » |
| `src/pages/maths/partie-iii/equipotence.mdx` | 154 | « Peut-on compter l'infini ? » |
| `src/pages/maths/partie-ii/arithmetique-de-n.mdx` | 256 | « Qu'est-ce que 2 + 2 ? » |

Les huit chapitres `<Prereq>` du corps sont : groupes, arithmetique, relations-fonctions, entiers-relatifs, rationnels, reels-dedekind, complexes, equipotence — tous lus. `arithmetique-de-n.mdx` a été lu en plus, pour tracer des dépendances de second ordre (théorème de récursion, bon ordre, et surtout la question des puissances — voir A3). Recherches ciblées dans `src/pages/maths/` (grep sur « puissance », « factorielle », « composé ») pour vérifier des définitions amont ; vérification que le jeu `modulo` existe dans `MathsCalculEquationnel.astro` (il existe, ligne 11 de ce composant).

**Cohérence des renvois, dans les deux sens** — vérifiée, rien de bloquant :
- `groupes.mdx` L221 promet « Au chapitre 16, ℤ/pℤ privé de 0 sera un groupe à p−1 éléments, et Lagrange y donnera — en trois lignes — le petit théorème de Fermat » → tenu (numérotation vérifiée sur l'arborescence : partie I = ch. 1–3, partie II = 4–9, partie III = 10–13, partie IV : groupes = 14, arithmetique = 15, **anneaux-corps = 16**, polynomes = 17 ; le renvoi « chapitre 10 » vers equipotence est correct).
- `arithmetique.mdx` L219 annonce le chapitre des congruences → c'est bien celui-ci ; le chapitre l'appelle « chapitre précédent » ✓.
- `entiers-relatifs.mdx` L104 déclare que le moule de charpente « vaudra pour les deux quotients à venir du cours, ℚ et ℤ/nℤ » → le présent chapitre est le débiteur de cette promesse (voir B1 : il ne l'encaisse jamais explicitement).
- Glossaire : les entrées « Anneau », « Arithmétique modulaire (ℤ/nℤ) », « Petit théorème de Fermat » pointent vers la page relue — elles ne comptent donc pas comme définitions amont, et la page les définit bien toutes trois.
- Le renvoi de fin de page vers « les polynômes » correspond au chapitre suivant (`polynomes.mdx` existe).

---

## Passe A — Trace des dépendances

Traces menées à terme et **sans constat** (je les consigne pour mémoire) : la relation d'équivalence (L44 — n | 0, linéarité du ch. 15 pour symétrie et transitivité, algèbre de ℤ du ch. 6) ; « ℤ n'est pas un corps » (L38 — dichotomie m ≥ 1 / m ≤ 0 par totalité + point (v) du ch. 6, compatibilité multiplicative (ii) du ch. 6) ; le bien-défini des deux opérations (L52–68 — pur calcul dans ℤ) ; le compte des classes (L70 — division euclidienne du ch. 15, borne des diviseurs « lue à l'envers », encadrement) ; les deux sens de « n composé ⟺ diviseurs de zéro » (L82–92 — borne des diviseurs, lemme d'Euclide) ; le sens direct et la réciproque du théorème central (L110–128 — pgcd(a,p) = 1, Bézout, réduction modulo p) ; l'ossature Lagrange de la preuve de Fermat (corollaire « l'ordre d'un élément divise l'ordre du groupe » du ch. 14, loi des exposants, récurrence x^{dm} = (x^d)^m explicitée sur la page).

**A1.** L72 : « Munies de ces opérations, les $n$ classes $[0], [1], \dots, [n-1]$ forment un anneau (commutatif, unitaire) **fini** » — sous l'hypothèse courante $n \geq 1$ posée L42.
→ **Contradiction interne et clause manquante.** Notre convention (L30) exige $1 \neq 0$ dans tout anneau. Or (i) pour $n = 1$, la page elle-même dit le contraire onze lignes plus bas (L111 : « pour $n = 1$, toutes les classes coïncident et $[1] = [0]$ : ce n'est même pas un anneau au sens de notre convention ») — L72 affirme donc, pour $n = 1$, ce que L111 réfute ; (ii) pour $n \geq 2$, la clause $[1] \neq [0]$ n'est **jamais établie** sur la page, alors qu'elle est nécessaire trois fois : pour le mot « anneau » (L72), pour le mot « corps » (L127), et **explicitement** dans la preuve de Fermat (L150 : « leur produit vaut $[1] \neq [0]$ »). Elle tombe pourtant en une ligne du compte de L70 ($[0]$ et $[1]$ sont deux des $n$ classes deux à deux distinctes dès que $n \geq 2$).
→ *Proposition minimale* (L72) : « Munies de ces opérations, et **pour $n \geq 2$**, les $n$ classes $[0], [1], \dots, [n-1]$ forment un anneau (commutatif, unitaire) **fini** : neutre $[0]$, unité $[1]$ — distincte de $[0]$, ce sont deux des $n$ classes deux à deux distinctes du compte ci-dessus : la clause $1 \neq 0$ de notre convention est acquise —, opposé de $[a]$ égal à $[-a]$. Le cas $n = 1$, où toutes les classes coïncident, s'exclut de lui-même ; le théorème central y reviendra. »

**A2.** L150 : « Son ordre est $p - 1$ : c'est le compte des classes, démontré plus haut, moins la classe nulle. »
→ **Comptage murmuré.** Le compte de L70 donne $|\mathbb{Z}/p\mathbb{Z}| = p$ ; mais « moins la classe nulle » est exactement le genre de soustraction cardinale que le ch. 14 refusait de murmurer (« Deux lemmes de comptage, démontrés plutôt que murmurés »). Il faut soit une bijection directe, soit le lemme B du ch. 14. Rien des deux n'est sur la page. (Au passage, ce pas fournit aussi la **finitude** de $(\mathbb{Z}/p\mathbb{Z})^*$, requise pour que « l'ordre d'un élément » du ch. 14 existe et que Lagrange s'applique.)
→ *Proposition minimale* : « Son ordre est $p - 1$ : les classes non nulles sont exactement $[1], \dots, [p-1]$ — le compte ci-dessus —, et $k \mapsto [k+1]$ transporte sur elles l'étalon $p-1 = \{0, \dots, p-2\}$ : injective par le compte (et l'injectivité du successeur), surjective par le compte encore. »

**A3.** L144 (énoncé) et L150 (fin de preuve) : « $[a]^{p-1} = \dots = [1]$, c'est-à-dire $a^{p-1} \equiv 1 \pmod{p}$. »
→ **Le pont final n'est pas tracé, et son matériau manque en amont.** Trois faits tacites : (i) la puissance **entière** $a^{p-1}$ (pour $a \in \mathbb{Z}$, éventuellement négatif) n'est définie **nulle part** dans le cours — le ch. 12 définit $q^k$ dans $\mathbb{Q}$ (« $q^0 := 1$, $q^{k+1} := q^k \cdot q$ », avec le scrupule du pas-fonction), le ch. 14 définit $a^k$ dans un **groupe** ; $(\mathbb{Z}, \times)$ n'est ni l'un ni l'autre (vérifié par grep sur tout `src/pages/maths/`) ; (ii) la compatibilité $[a^k] = [a]^k$ entre la puissance de $\mathbb{Z}$ et la puissance du groupe $(\mathbb{Z}/p\mathbb{Z})^*$ — une récurrence d'une ligne sur la définition des opérations — n'est ni énoncée ni faite ; (iii) $[1]^m = [1]$, utilisé dans la chaîne, est une autre micro-récurrence non signalée (la page ne déroule que $x^{dm} = (x^d)^m$).
→ *Proposition minimale*, une phrase avant le $\blacksquare$ : « — où $a^{p-1}$ s'entend au sens du produit itéré dans $\mathbb{Z}$, $a^0 := 1$ et $a^{k+1} := a^k \cdot a$, le moule de récursion du chapitre 12 transporté tel quel ; deux récurrences d'une ligne sur la définition des opérations donnent $[a^k] = [a]^k$ (car $[a^{k+1}] = [a^k \cdot a] = [a^k][a]$) et $[1]^m = [1]$, et la congruence annoncée est exactement $[a^{p-1}] = [1]$. »

**A4.** L53–55 : « Supposons $[a] = [a']$ et $[b] = [b']$. Par définition, $n \mid (a - a')$ et $n \mid (b - b')$ ».
→ **« Par définition » est inexact.** L'égalité de deux classes n'entraîne l'équivalence des représentants que par le théorème de partition du ch. 3 (le fait « $[a] = [a']$ entraîne $a \sim a'$ » y est démontré, dans l'encart du « bien défini », via la réflexivité). Ce n'est pas la définition de la congruence.
→ *Proposition minimale* : « Supposons $[a] = [a']$ et $[b] = [b']$ : des classes égales ont leurs représentants équivalents (chapitre 3), donc $n \mid (a - a')$ et $n \mid (b - b')$ ».

**A5.** L83 et L89 : « Soit $n \geq 2$ composé : $n = ab$ avec $1 \lt a \lt n$ et $1 \lt b \lt n$ » puis « Comme tout entier $n \geq 2$ est premier ou composé, les deux implications se referment ».
→ **« Composé » n'est défini nulle part en amont** (grep : seul ce chapitre l'emploie ; le glossaire n'a pas d'entrée), et la **dichotomie** « premier ou composé » — c'est-à-dire : tout $n \geq 2$ non premier s'écrit $n = ab$ avec $1 \lt a, b \lt n$ — est un fait, pas un décret. Son mécanisme est intégralement déroulé au ch. 15 (existence de la factorisation, L165 : le diviseur $a$ avec $1 \lt a \lt n$ et le cofacteur $b$ encadré), mais rien ne l'invoque ici.
→ *Proposition minimale* (L83) : « Soit $n \geq 2$ **composé** — c'est-à-dire non premier ; le chapitre précédent, en démontrant l'existence de la factorisation, a établi que cela s'écrit exactement $n = ab$ avec $1 \lt a \lt n$ et $1 \lt b \lt n$ ». La phrase de L89 sur la dichotomie devient alors un simple rappel de vocabulaire.

**A6 — frontière.** L133–137 (encart « plus loin » sur la caractéristique) : la somme itérée « $[1] + \dots + [1]$ ($p$ fois) $= [p]$ » est une récurrence tacite (le « $p$ fois » demande le théorème de récursion), et « ces corps sont de caractéristique nulle » pour ℚ, ℝ, ℂ demande $n \cdot 1 \neq 0$ (récurrence sur la positivité, composante à composante pour ℂ) — vrai, routinier, jamais déroulé. Encart hors-programme et non badgé : signalé, sans exiger de correction ; une demi-phrase « récurrences immédiates » suffirait.

**A7 — frontière.** L154–159 (encart « Une preuve directe, sans groupes ») : le produit $[a][2a]\cdots[(p-1)a] = [1][2]\cdots[p-1]$ repose sur (i) le produit itéré d'une liste (récursion, non définie), (ii) l'**invariance d'un produit fini par permutation** des facteurs — commutativité généralisée, jamais établie dans le cours —, (iii) la factorielle $(p-1)!$, définie nulle part avant la partie V. L'encart s'annonce comme « l'idée d'une preuve élémentaire » et n'est pas badgé : le cadrage couvre l'esquisse. Signalé ; si l'on veut durcir, une demi-phrase « — réordonner et itérer un produit fini : récurrences que nous ne déroulons pas — » garderait l'honnêteté du geste.

**Passe A : 5 constats** (A1–A5), plus 2 frontières (A6, A7).

---

## Passe B — Formations ensemblistes

**B1.** L42 et L50–68 : la relation $\equiv \pmod n$ est définie par une formule, le quotient est pris, et les opérations $[a]+[b] := [a+b]$, $[a] \times [b] := [ab]$ sont posées — mais **rien sur la page ne forme ces objets** : ni la relation comme ensemble de couples (séparation dans $\mathbb{Z} \times \mathbb{Z}$, formule $\exists k \in \mathbb{Z},\ a - b = nk$, bornée), ni les graphes des deux opérations et de l'opposé. Le ch. 6 avait précisément pré-déclaré ce dû (« le même mot de charpente vaudra pour les deux quotients à venir du cours, ℚ et ℤ/nℤ ») et le ch. 7 l'avait encaissé pour ℚ en une phrase explicite — ici, pour le troisième quotient, la promesse n'est jamais réclamée. S'y ajoute une imprécision : L50 invoque « le théorème du « bien défini » du chapitre 3 », énoncé pour une fonction d'**une** variable, alors que les opérations en prennent deux — c'est exactement la nuance que le ch. 6 signalait et résolvait en formant le graphe directement.
→ *Proposition minimale*, une phrase après la définition des opérations (ou en fin d'encart L67) : « Mot de charpente, réglé d'avance : le moule du chapitre 6 — relation formée par séparation dans $\mathbb{Z} \times \mathbb{Z}$, graphes des deux opérations et de l'opposé formés de même, totalité par existence de représentants, univocité par la bien-définition ci-dessus (c'est elle qui transpose à deux variables le théorème du chapitre 3) — avait été étendu là-bas, mot pour mot, à ce troisième quotient ; nous l'encaissons ici. »

Vérifié sans constat : le quotient lui-même (existence par parties + séparation, ch. 3, correctement invoqué via le lien « classes d'équivalence ») ; $(\mathbb{Z}/p\mathbb{Z})^*$ comme partie (séparation triviale, sur le modèle $\mathbb{N}^*$, $\mathbb{Z}^*$, $\mathbb{Q}^*$ établi en amont) ; les puissances $[a]^k$ dans le groupe (récursion, scrupule payé au ch. 14) ; le pas de la récursion des puissances entières relève de A3.

**Passe B : 1 constat.**

---

## Passe C — Contrat des badges

**C1.** L72 : `<Badge niveau="demontre">Structure d'anneau héritée de ℤ, classe par classe.</Badge>`
→ Deux volets. **(a)** La portée du badge dépasse le démontré : il couvre « anneau » pour $n \geq 1$, faux pour $n = 1$ (voir A1) et incomplet pour $n \geq 2$ ($1 \neq 0$ jamais tiré). C'est le constat le plus sérieux de la relecture — un badge vert dont l'énoncé couvert est, en l'état, partiellement faux. **(b)** La vérification « héritée classe par classe » est une vérification routinière au sens du contrat (methodologie L25–27) : elle exige un **modèle de même nature déroulé juste à côté, et nommé par le badge**. Or aucune identité n'est déroulée sur la page (le modèle le plus proche — « Exemple type, le neutre multiplicatif » — vit au ch. 6, sur un autre quotient). Une ligne suffit : « Modèle, la distributivité : $[a]([b]+[c]) = [a][b+c] = [a(b+c)] = [ab+ac] = [ab]+[ac]$ — trois lectures de la définition et une loi de $\mathbb{Z}$ ; chaque autre identité suit le même moule », et le badge la nomme.

**C2.** L42, L53, L80, L130 : la définition de la congruence, celles des deux opérations, celle des diviseurs de zéro et la notation $\mathbb{F}_p$ ne portent **aucun badge bleu**, alors que les deux définitions d'ouverture (anneau, corps) en portent et que les chapitres 5, 6 et 7 badgent systématiquement leurs choix définitionnels (modèle exact : le Resultat « Addition de ℤ » du ch. 6, badgé admis « la définition est un choix ; sa légitimité vient d'être démontrée »). Le pivot du chapitre — la définition des opérations sur les classes — mérite au minimum ce traitement.
→ *Proposition minimale* : un badge admis sur la définition des opérations (« Deux définitions posées par choix ; leur légitimité — l'indépendance des représentants — est le théorème ci-dessus »), et, si l'on veut l'uniformité complète, un badge admis sur la définition de la congruence.

**C4 — frontière.** L38 : « ℚ, ℝ et ℂ sont des corps — nous l'avions démontré, ensemble après ensemble ». Pour ℝ (et en partie ℂ), l'associativité, la commutativité et la distributivité ont été **condensées** en amont sous l'abri « routinier sur modèle déroulé » — que les ch. 8 et 9 déclarent honnêtement (badges à facture, référence Landau, « corps » y restait informel). L'affirmation est donc défendable (les badges amont sont les abris), mais « démontré » lisse cette nuance au moment précis où le mot devient officiel. Une demi-phrase la garderait : « — intégralement pour ℚ, et pour ℝ et ℂ aux vérifications routinières près que ces chapitres déclaraient sur modèle ». Frontière : signalé, sans exigence.

Conformes, vérifiés un à un : L44 (preuve dans le texte), L70 (preuve dans le texte), L91 (deux sens déroulés), L106 (preuve en encart), L146/L150 (preuve déroulée — modulo A2/A3, qui relèvent de la trace, pas de la couleur), L163 (abri 3 : cité avec référence externe, exactement le modèle du théorème des nombres premiers au ch. 15), et les deux admis L32/L36 (définitions bleues ✓).

**Passe C : 2 constats** (C1, C2), plus 1 frontière (C4).

---

## Passe D — Vocabulaire et cohérence

**D1.** L34 : « il existe $a^{-1}$ avec $a\,a^{-1} = 1$ », puis L150 : « **l'**inverse d'une classe non nulle ».
→ La notation $a^{-1}$ et l'article défini supposent l'**unicité** de l'inverse, jamais établie pour un anneau/corps : le théorème 2 du ch. 14 vaut dans un *groupe*, pas dans le monoïde multiplicatif d'un anneau — et les ch. 7 (ℚ) et 9 (ℂ) faisaient chacun la ligne d'unicité avant d'écrire $x^{-1}$. La même ligne vaut ici, mot pour mot.
→ *Proposition minimale*, après la définition du corps : « — unique, d'ailleurs, comme au chapitre 7 : si $a\,b = 1 = a\,c$, alors $b = b(a\,c) = (b\,a)\,c = c$ ; la notation $a^{-1}$ est donc licite. »

**D2.** Glossaire (`glossary.ts` L70–71) : l'entrée « Anneau » omet la clause $1 \neq 0$ que la convention de la page (L30) inclut ; l'entrée « Arithmétique modulaire (ℤ/nℤ) » dit « un anneau fini à n éléments » **pour tout n** — faux pour $n = 1$ au sens de cette même convention (même surextension qu'en A1).
→ *Proposition minimale* : « Anneau » : « … Dans ce cours : commutatif, unitaire et avec 1 ≠ 0. ℤ en est un. » ; « Arithmétique modulaire » : « … un anneau fini à n éléments pour n ≥ 2 (« l'horloge »)… ».

Vérifiés sans constat : « groupe abélien », « théorème de Lagrange », « loi des exposants », « lemme d'Euclide », « théorème de Bézout », « division euclidienne », « borne des diviseurs », « linéarité », « intégrité », « théorème du bien défini », « classes d'équivalence » — tous définis en amont, au bon endroit et sous le nom cité ; « diviseurs de zéro » et « caractéristique » définis sur place ; les comptes annoncés collent (le « troisième quotient » est bien le troisième ; « la preuve tient en trois lignes » honore la promesse du ch. 14 ; le badge de L70 annonce l'usage du compte pour Fermat et il a lieu) ; « composé » est traité en A5.

**Passe D : 2 constats.**

---

## Passe E — Auto-contrôle anti-faux-positifs

Chaque constat a été relu contre le passage complet et contre l'amont :
- A1 : relu L72 **et** L111 — la restriction $n \geq 2$ n'apparaît nulle part à L72, et aucune ligne de la page ne tire $[1] \neq [0]$ du compte ; le constat tient.
- A2 : « moins la classe nulle » n'est adossé à aucun lemme ; le ch. 14 fournit lemme 0/lemme B mais rien ne les invoque ; tient.
- A3 : grep exhaustif — les seules définitions de puissances sont ℚ (ch. 12), groupe (ch. 14), exposant réel (ch. 23) ; aucune ne couvre $a^{p-1}$, $a \in \mathbb{Z}$ ; et aucune ligne ne relie $[a]^k$ à $[a^k]$ ; tient. (Outil plus sobre envisagé : lire $a^{p-1}$ dans ℚ via l'identification — mais la congruence exige $n \mid (a^{p-1} - 1)$ **dans ℤ**, et le détour coûterait plus cher que la ligne proposée.)
- A4, A5, B1, C1, C2, D1, D2 : relus de même ; pour B1, vérifié que ni L50, ni l'encart L52–68, ni l'atelier L168 ne mentionnent la charpente.
- Les points où la justification « manquante » était en fait présente trois mots plus loin ont été retirés avant rédaction (exemples : la non-nullité de $[a]$ à L83 est justifiée entre tirets ; le cas $n = 1$ du théorème central est réglé à L111 pour le *théorème* — c'est L72 seul qui déborde ; l'inverse non nul à L150 est justifié entre tirets, seule sa dépendance à $[1] \neq [0]$ manque).
- Les constats utiles mais discutables sont étiquetés **frontière** (A6, A7, C4) et n'entrent pas dans les priorités.

**Passe E : 0 constat nouveau.**

**Seconde boucle des cinq passes** menée sur le chapitre entier après stabilisation de la liste : aucun constat supplémentaire.

---

## Points de style (à part, aucun n'exige de correction)

1. L44, badge : « **Trois** vérifications d'une ligne, **via la linéarité** » — la réflexivité passe par $n \mid 0$, non par la linéarité ; le texte adjacent est exact, le badge compresse un peu fort (« deux via la linéarité, la troisième par $n \mid 0$ »).
2. L102, label du Resultat : « Corps finis $\mathbb{F}_p$ » — la notation $\mathbb{F}_p$ n'est introduite qu'à L130.
3. L100 (titre de section) parle de $p$, le Resultat L104 de $n$ — le renommage $p := n$ n'arrive qu'en cours de preuve.
4. L30 : la convention déclare « unitaire » alors que la définition L28 contient déjà le neutre $1$ — redondance ; et la distributivité n'y est donnée que d'un côté (licite une fois la commutativité conventionnée, une demi-phrase pourrait le dire).
5. L163 : « la difficulté — crue mais non démontrée — de retrouver les deux premiers » : l'énoncé est de nature conjecturale ; la prose le dit honnêtement, mais un badge 🟡 serait dans l'esprit de la mosaïque du ch. 15.
6. L10 et L13 : `Hypotheses` et `Tournant` importés, jamais utilisés.

---

## Priorités

1. **A1/C1(a)** — L72 : « anneau » affirmé pour $n \geq 1$, contredit par L111 pour $n = 1$, et clause $[1] \neq [0]$ jamais établie alors qu'elle sert trois fois (L72, L127, L150). Portée d'un badge vert au-delà du démontré : à corriger en premier.
2. **A3** — L144/L150 : le pont « $[a]^{p-1} = [1]$, c'est-à-dire $a^{p-1} \equiv 1 \pmod p$ » repose sur des puissances entières jamais définies et deux micro-récurrences non tracées ($[a^k] = [a]^k$, $[1]^m = [1]$). Une phrase suffit.
3. **A2** — L150 : $|(\mathbb{Z}/p\mathbb{Z})^*| = p - 1$ murmuré (« moins la classe nulle ») contre le standard de comptage du ch. 14. Une phrase.
4. **B1** — L50 : la charpente du troisième quotient (relation et graphes) jamais encaissée, et « bien défini » à une variable invoqué pour des opérations binaires — le moule du ch. 6 attend d'être cité. Une phrase.
5. **C1(b)** — L72 : vérification routinière sans modèle déroulé ni nommé — une identité-modèle à dérouler dans le badge ou juste au-dessus.
6. **A5** — L83/L89 : « composé » défini seulement en creux, dichotomie « premier ou composé » sans renvoi au ch. 15 qui la démontre.
7. **D1** — L34 : unicité de l'inverse (une ligne) avant la notation $a^{-1}$.
8. **A4** — L53 : « Par définition » → « par le théorème de partition (chapitre 3) ».
9. **C2** — badges bleus manquants sur les définitions pivots (opérations sur les classes, au minimum).
10. **D2** — glossaire : « Anneau » sans $1 \neq 0$, « anneau fini à n éléments » pour tout $n$.

Frontières (signalées, hors priorités) : A6 (caractéristique : récurrences tacites, encart non badgé), A7 (preuve directe : produit permuté et factorielle, esquisse assumée), C4 (« nous l'avions démontré » pour ℝ/ℂ : abris amont déclarés, nuance lissée).
