# Relecture — chapitre 26 « Le front ouvert : les grandes conjectures »

Fichier relu : `src/pages/maths/partie-vi/grandes-conjectures.mdx`
Méthode : cinq passes (A trace, B formations, C badges, D vocabulaire, E auto-contrôle), bouclées jusqu'à épuisement. Deux boucles complètes effectuées ; la seconde n'a rien produit de neuf.

---

## Passe 0 — Provenance

**SHA du dépôt** : `2330a69723d903d1a4b48e2871bb4980e58bb811`

Fichiers lus (chemin — lignes — premier titre de section) :

| Fichier | Lignes | Premier titre |
|---|---|---|
| `src/pages/maths/partie-vi/grandes-conjectures.mdx` | 103 | « Le chapitre du badge jaune » |
| `src/pages/maths/partie-iii/hypothese-continu.mdx` | 122 | « La question laissée ouverte » |
| `src/pages/maths/partie-vi/godel.mdx` | 176 | « Faire des mathématiques *sur* les mathématiques » |
| `src/pages/maths/partie-v/exponentielle.mdx` | 253 | « La définition qui contient tout » |
| `src/pages/maths/partie-v/series.mdx` | 247 | « Sommer l'infini sans rien inventer » (« Sommer une infinité de termes sans rien inventer ») |
| `src/pages/maths/partie-iv/arithmetique.mdx` | 219 | « Le plus vieux chapitre, et le plus vivant » |
| `src/pages/maths/partie-i/methode-axiomatique.mdx` | 218 | « Pourquoi commencer par poser des règles du jeu » |
| `src/pages/maths/methodologie.mdx` | 54 | « Les quatre niveaux » |
| `src/pages/maths/comment-lire.mdx` | 100 | « Les encadrés “Hypothèses de départ” » |
| `src/data/maths/glossary.ts` | 99 | (fichier TypeScript, en-tête « Glossaire — termes du cours ») |

**Cohérence des renvois, dans les deux sens** :

- Tous les `<Prereq>` du corps existent et pointent juste : `hypothese-continu` (l. 19), `godel` (l. 19, 27), `methodologie` (l. 19, 101), `exponentielle` (l. 37), `series` (l. 37), `arithmetique` (l. 41, 59, 65), `methode-axiomatique` (l. 83).
- Sens inverse : `methode-axiomatique.mdx` l. 110 renvoie vers cette page (« une conjecture d'Euler a tenu deux siècles avant qu'un contre-exemple ne l'abatte ») — la promesse est honorée ici, l. 91–95. Les entrées « Conjecture » et « Hypothèse de Riemann » du glossaire pointent vers la page relue, avec des définitions cohérentes avec son contenu (par la règle ★, elles ne comptent pas comme définitions amont).
- Chiffres croisés : Goldbach « vérifiée jusqu'à 4 × 10¹⁸ » (l. 63) cohérent avec `arithmetique.mdx` l. 203 ; Zhang 70 000 000 → 246 (l. 65) cohérent avec `arithmetique.mdx` l. 209–213 ; « les quatre énoncés suspendus à l'axiome du choix (chapitres 10, 11 et 20) » (l. 17) corroboré par `godel.mdx` l. 176 (réunion dénombrable, caractérisation séquentielle, infini de Dedekind, trichotomie) ; distinction jaune/rouge (l. 19) cohérente avec `hypothese-continu.mdx` l. 105–114 et `methodologie.mdx`.
- Vérification numérique locale (calcul, aucune source externe consultée) : l'identité d'Elkies (l. 93) et celle de Frye (l. 95) sont **exactes** ; la trajectoire de Collatz depuis 27 (l. 67) donne bien 27 → 82 → 41 → 124 → 62 → 31 → …, maximum 9232, et atteint 1 en **111 pas** — tout est conforme.

Aucune incohérence bloquante : l'analyse procède.

---

## Passe A — Trace des dépendances

**A1.** l. 37 : « le paquet des $2^{j}$ termes d'indices $2^{j}$ à $2^{j+1}-1$ pèse au plus $2^{j} \cdot (2^{j})^{-s} = (2^{1-s})^{j}$ »
→ **Monotonie tacite jamais établie en amont.** La majoration de chaque terme ($1/n^s \le (2^j)^{-s}$ pour $n \ge 2^j$) et l'inégalité $2^{1-s} < 1$ reposent sur la croissance de $x \mapsto x^s = \exp(s\ln x)$, donc sur la croissance de $\ln$ — que le chapitre 23 ne démontre nulle part explicitement (il ne cite que la *continuité* de la réciproque). C'est un sous-pas du type que le cours lui-même trace d'habitude avec soin. La preuve est juste, l'outil est à une ligne — mais la ligne manque.
→ Proposition minimale (incise après « pèse au plus… ») : « — chaque $1/n^s$ y est majoré par $(2^j)^{-s}$ car $x \mapsto x^s = \exp(s \ln x)$ croît sur les positifs : $\exp$ est strictement croissante (chapitre 23) et sa réciproque $\ln$ l'est donc aussi ; le même argument donne $2^{1-s} < 1$ pour $s > 1$ — ».

**A2.** l. 23 : « On peut alors en déduire qu'elle est **vraie**. » et l. 27 : « Autrement dit, Goldbach est vraie. »
→ **Force exacte du théorème invoqué : la conclusion est sémantique.** La Σ₁-complétude conclut à la vérité *dans $\mathbb{N}$*, pas à une vérité absolue — et c'est le chapitre sur Gödel lui-même qui a érigé cette distinction en discipline (« “Vrai” est ici sémantique (dans le modèle standard $\mathbb{N}$)… Les confondre ou l'omettre, c'est perdre le théorème », `godel.mdx` l. 116). L'encart omet le qualificatif que le cours impose ailleurs. (Point positif relevé au passage : l'argument n'a *pas* besoin d'une hypothèse de correction de PA — seule la contraposée de la Σ₁-complétude sert — l'encart est exact sur ce point délicat.)
→ Proposition minimale : l. 23, « en déduire qu'elle est **vraie** — vraie dans $\mathbb{N}$, au sens sémantique que le chapitre sur Gödel a fixé » ; l. 27, « Autrement dit, Goldbach est vraie dans $\mathbb{N}$ ».

**Passe A : 2 constats.**

---

## Passe B — Formations ensemblistes

**B1.** l. 39 : « $$\zeta(s) = \prod_{p \text{ premier}} \frac{1}{1 - p^{-s}}.$$ »
→ **Le produit infini n'est défini nulle part.** Le cours a défini les séries (limite des sommes partielles, chapitre 19) ; il n'a jamais défini un produit indexé par un ensemble infini. Telle quelle, la notation $\prod_p$ n'a pas de sens dans l'édifice, et le badge de la l. 41 déclare pourtant l'identité « vraie pour $s>1$ ». Une ligne suffit à donner un sens à l'énoncé.
→ Proposition minimale (incise après le badge de la l. 41 ou juste avant la formule) : « Le produit infini se lit comme la série du chapitre 19 : c'est la limite des produits finis étendus aux premiers $p \le N$, quand $N$ grandit. »

**B2 (frontière).** l. 67 : « Prenez un entier ; s'il est pair, divisez par $2$ ; s'il est impair, faites $3n+1$ ; recommencez. »
→ L'orbite de Collatz est une suite définie par itération : sa formation rigoureuse passe par le théorème de récursion (chapitre « l'arithmétique de ℕ », le pas étant défini par cas via la parité — division euclidienne, chapitre 15). L'outil existe en amont et n'est pas invoqué ; au registre d'une galerie de conjectures, l'omission est défendable — signalée, non comptée.

**B3 (frontière).** l. 97 : « Elle affirmait une borne $|M(x)| < \sqrt{x}$ sur une certaine somme arithmétique »
→ $M(x)$ reste volontairement non formée (« une certaine somme arithmétique ») alors que le cours a tous les outils pour la définir en deux lignes depuis la factorisation unique (chapitre 15) : $\mu(n) = (-1)^k$ si $n$ est produit de $k$ premiers distincts, $0$ sinon, et $M(x) = \sum_{n \le x} \mu(n)$. Le flou est honnête (l'objet est nommé « certaine ») mais l'énoncé réfuté reste hors de portée du lecteur. Frontière : enrichissement possible, pas obligatoire.

**Passe B : 1 constat (+ 2 frontières).**

---

## Passe C — Contrat des badges

**C1.** l. 41 : « <Badge niveau="demontre">Identité d'Euler, vraie pour $s>1$ ; nous en donnons l'intuition et une vérification heuristique, non la preuve complète.</Badge> »
→ **Badge vert hors des trois abris — le constat le plus grave de la relecture.** La preuve n'est pas déroulée (le badge le dit) ; l'heuristique de l'encart n'est pas une « vérification routinière sur un modèle déroulé de même nature » (le contenu mathématique manquant — l'interversion produit–somme — est précisément ce qui n'est pas déroulé) ; et la citation ne pointe vers **aucune référence** (le contrat de `methodologie.mdx` l. 26-28 : « le badge le signale alors explicitement **et pointe vers une référence externe** »). Tous les autres badges « cité sans preuve » du chapitre ont leur référence ; celui-ci non.
→ Proposition minimale : ajouter la référence dans le badge — « …non la preuve complète (l'interversion produit infini–somme est le cœur technique). <a href="https://fr.wikipedia.org/wiki/Produit_eulérien" target="_blank" rel="noopener">réf. ↗</a> ».

**C2.** l. 45 : « <Badge niveau="demontre">Heuristique : la preuve rigoureuse justifie l'interversion produit infini–somme infinie (convergence absolue pour $s>1$), que nous ne détaillons pas.</Badge> »
→ **Même violation, second badge.** Un badge vert dont l'infobulle commence par « Heuristique » et ne cite rien n'habite aucun des trois abris. Le contenu déroulé au-dessus (le développement formel, la factorisation unique) est réel mais n'est pas la preuve ; la partie manquante n'est ni déroulée ni référencée.
→ Proposition minimale : même correctif que C1 — faire pointer ce badge (ou l'un des deux, l'autre y renvoyant) vers la référence précise de la preuve rigoureuse.

**C3.** l. 33 : « Pour un réel $s > 1$, posons la **fonction zêta** : »
→ **Définition sans badge bleu.** Le contrat : les définitions sont bleues, et la maison badge chacune (cf. `exponentielle.mdx` : $\exp$, $a^x$, $\cos/\sin$, $\pi$ ont tous leur badge admis). La définition de $\zeta$ — la seule définition nouvelle du chapitre — n'en porte aucun. Le « bien défini » est pourtant acquis : la convergence pour $s>1$ est déroulée dans la même phrase.
→ Proposition minimale (après la formule de la l. 35) : « <Badge niveau="admis">Définition : nous nommons $\zeta(s)$ cette somme — légitime, sa convergence pour $s>1$ est déroulée juste après.</Badge> »

**C4.** l. 49 : « Elle possède des **zéros** : les « triviaux » aux entiers pairs négatifs $-2, -4, -6, \ldots$, et les « non triviaux », tous logés dans la bande $0 < \mathrm{Re}(s) < 1$. »
→ **Affirmation notable sans badge, hors de la portée du badge précédent.** Le badge de la l. 49 scope explicitement « existence et unicité du prolongement » ; la localisation des zéros est un *autre* théorème, et pas des moindres : « aucun zéro sur $\mathrm{Re}(s) = 1$ » est le cœur de la preuve du théorème des nombres premiers (Hadamard, La Vallée Poussin, 1896). L'énoncé est correct (bande *ouverte*) mais rien ne le couvre.
→ Proposition minimale (badge après la phrase) : « <Badge niveau="demontre">Théorème cité sans preuve : les zéros triviaux se lisent sur l'équation fonctionnelle de $\zeta$, et l'absence de zéro sur les bords $\mathrm{Re}(s)=0$ et $\mathrm{Re}(s)=1$ est le résultat de Hadamard et La Vallée Poussin (1896). <a href="https://fr.wikipedia.org/wiki/Fonction_zêta_de_Riemann" target="_blank" rel="noopener">réf. ↗</a></Badge> »

**C5.** l. 59 : « l'hypothèse équivaut à la meilleure borne d'erreur possible dans le <Prereq …>théorème des nombres premiers</Prereq> »
→ **Théorème d'équivalence (von Koch, 1901) affirmé sans badge ni référence.** C'est une affirmation mathématique substantielle — RH ⟺ erreur en $O(\sqrt{x}\ln x)$ — présentée au fil du texte comme un fait.
→ Proposition minimale : « <Badge niveau="demontre">Équivalence démontrée (von Koch, 1901), citée sans preuve : RH revient à une erreur en $O(\sqrt{x}\,\ln x)$ dans le théorème des nombres premiers. <a href="https://fr.wikipedia.org/wiki/Hypothèse_de_Riemann" target="_blank" rel="noopener">réf. ↗</a></Badge> »

**C6.** l. 77 : « **La conjecture de Poincaré.** À ce jour, le **seul** des sept problèmes du millénaire résolu. »
→ **Badge vert sans énoncé au-dessus de lui.** La section énonce Fermat, les quatre couleurs, Goldbach — mais la conjecture de Poincaré n'est jamais *dite* : le badge « Théorème (Perelman, vers 2003) » certifie un théorème dont la page ne donne pas le contenu. La portée du badge doit égaler ce qui est réellement au-dessus ; ici, au-dessus, il n'y a que de l'histoire.
→ Proposition minimale (une phrase avant le badge, dans la voix du cours) : « Elle affirmait que toute forme fermée de dimension trois « sans trou » — où tout lacet peut se resserrer en un point — est, à déformation près, la sphère ; les mots précis (variété, simplement connexe) vivent hors de ce cours. »

**C7.** l. 99 : « La conjecture de Pólya, vérifiée jusqu'à près d'un milliard, tombe à $n = 906\,150\,257$. »
→ **Hors de la portée du badge qui clôt le paragraphe.** Le badge de la l. 99 ne parle que de Littlewood (« L'inversion est un théorème (Littlewood, 1914) ») ; la chute de Pólya — un théorème aussi, avec contre-exemple explicite — n'est couverte par rien, et l'énoncé de Pólya n'est pas donné (même famille que C6, en plus véniel).
→ Proposition minimale : étendre le texte du badge — « L'inversion est un théorème (Littlewood, 1914) ; la chute de Pólya (réfutée par Haselgrove en 1958, plus petit contre-exemple dû à Tanaka, 1980) est citée de même. <a …>réf. ↗</a> » — et, si l'on veut l'énoncé, une incise : « — elle affirmait que, jusqu'à tout seuil, les entiers à nombre impair de facteurs premiers restent majoritaires — ».

**C8.** l. 67 : « Prenez un entier ; s'il est pair, divisez par $2$ ; s'il est impair, faites $3n+1$ ; recommencez. La conjecture : on retombe toujours sur $1$. »
→ **L'énoncé badgé jaune est, tel qu'écrit, faux.** Dans ce cours « un entier » inclut $0$ (et, depuis le chapitre 6, les négatifs) : partant de $0$, la suite vaut $0, 0, 0, \ldots$ et ne retombe jamais sur $1$. Le badge jaune (« cru vrai ») porte alors sur un énoncé trivialement réfuté — ce n'est pas la conjecture de Collatz. Un mot répare.
→ Proposition minimale : « Prenez un entier $\ge 1$ ; s'il est pair… ».

**C9.** l. 91 : « Euler pensait qu'il faut au moins quatre puissances quatrièmes pour en sommer une autre : $a^4 + b^4 + c^4 = d^4$ serait impossible. »
→ **Positivité stricte manquante — l'énoncé « réfuté » doit être le bon.** Sans « strictement positifs », $0^4 + 0^4 + c^4 = c^4$ réfute la formule sans réfuter Euler. Le paragraphe Fermat, deux lignes plus haut, dit soigneusement « aucun triplet d'entiers strictement positifs » ; celui-ci a perdu la précaution.
→ Proposition minimale : « …pour en sommer une autre : aucun triplet d'entiers strictement positifs ne vérifierait $a^4 + b^4 + c^4 = d^4$. »

**Passe C : 9 constats.**

---

## Passe D — Vocabulaire et cohérence

**D1.** l. 99 : « on a longtemps observé $\pi(x) < \mathrm{Li}(x)$ pour tout $x$ calculable »
→ **$\mathrm{Li}(x)$ n'est défini nulle part** — ni sur la page, ni dans les chapitres amont, ni au glossaire ($\pi(x)$, lui, est défini au chapitre 15, prérequis lié plus haut). Le lecteur affronte une inégalité dont un membre est un inconnu.
→ Proposition minimale (incise) : « $\mathrm{Li}(x)$ — l'aire sous $1/\ln t$ de $2$ à $x$, version lissée du $x/\ln x$ du théorème des nombres premiers, que notre intégrale du chapitre 22 sait définir — ».

**D2 (frontière).** l. 17 : « Le rouge de l'**indécidable** a fait son apparition emblématique avec l'hypothèse du continu, puis a marqué les quatre énoncés suspendus à l'axiome du choix (chapitres 10, 11 et 20). »
→ Chronologie inversée pour deux des quatre : dans l'ordre de lecture, les rouges des chapitres 10 et 11 précèdent CH (chapitre 13) — `hypothese-continu.mdx` l. 122 les mentionne d'ailleurs comme déjà rencontrés. Le « puis » ne tient que si « apparition emblématique » se lit hors chronologie. Frontière : réel mais discutable.
→ Proposition minimale : « …a fait ses gammes dès les chapitres 10 et 11, sur les énoncés suspendus à l'axiome du choix (le quatrième au chapitre 20), avant son heure emblématique : l'hypothèse du continu. »

**D3 (frontière).** l. 65 : « Fondé sur l'<Prereq href="/maths/partie-iv/arithmetique">infinité des premiers</Prereq>. »
→ Dépendance décorative, à la limite du trompeur : la preuve de Zhang n'est pas « fondée sur » Euclide en un sens que le badge puisse honorer (cribles GPY, Bombieri–Vinogradov…). L'énoncé *implique* l'infinité des premiers, il ne s'y appuie pas. Frontière : le lien de prérequis a une valeur de navigation.
→ Proposition minimale : « Il prolonge la question laissée ouverte par l'<Prereq …>infinité des premiers</Prereq> du chapitre 15. »

**D4 (frontière).** l. 69 : « La classe **NP** rassemble les problèmes dont une solution se *vérifie* vite ; **P**, ceux qu'on sait *résoudre* vite. »
→ « Vite » n'est jamais précisé (temps polynomial), et — contrairement à l'usage maison, cf. la l. 49 pour « analytique » — aucun disclaimer ne signale que la définition précise (machines, taille d'entrée) vit hors du cours. RH a eu droit à toutes les précautions ; P vs NP n'en a aucune. Frontière : le registre volontairement narratif de la galerie plaide pour l'indulgence.
→ Proposition minimale (incise) : « — « vite » se mesure en temps polynomial en la taille de l'entrée, une définition précise (machines, encodages) que ce cours ne bâtit pas — ».

**Passe D : 1 constat (+ 3 frontières).**

---

## Passe E — Auto-contrôle anti-faux-positifs

Candidats examinés et **écartés** :

1. l. 37 « les sommes partielles, croissantes et majorées, convergent » — la convergence monotone est démontrée au chapitre 18 et réutilisée au 19 : invocation légitime, pas de constat (seule la monotonie de $x^s$ fait l'objet de A1).
2. Absence de bloc `<Hypotheses>` — `comment-lire.mdx` n'en exige un que **par grande partie** ; la phrase « Aucune hypothèse nouvelle n'est ajoutée ici » (l. 17) tient lieu de déclaration. Pas de constat.
3. l. 17 « n'a jusqu'ici affleuré qu'au détour de quelques pages » — conforme au corpus (ch. 1 : cohérence de ZF ; ch. 15 : Goldbach, jumeaux) ; l'exhaustivité sur les 25 chapitres amont n'est pas vérifiable depuis le corpus imposé. Signalé, non compté.
4. l. 17 « quatre énoncés… (chapitres 10, 11 et 20) » — le **compte** est corroboré par `godel.mdx` l. 176 ; seule la chronologie est en D2 (frontière).
5. Valeurs numériques et historiques — Elkies, Frye, Collatz (111 pas, max 9232) vérifiés par calcul local ; « 357 ans », « 4 × 10¹⁸ », « 70 000 000 → 246 », « 906 150 257 », « milliers de milliards de zéros », « 1 936 configurations », « ~10³¹⁶ » : conformes aux valeurs standard, plusieurs recoupées par le corpus lui-même. Pas de constat.
6. l. 27 — l'argument du vertige Goldbach n'exige aucune hypothèse de correction de PA (contrairement au « vrai mais indémontrable » du chapitre Gödel, qui l'exige et l'affiche) : la contraposée de la Σ₁-complétude suffit. L'encart est exact sur ce point — seul le « dans $\mathbb{N}$ » manque (A2).
7. Badge l. 99 « aucun calcul ne l'atteindra jamais » — clause rhétorique en queue de badge, non mathématique ; toléré au registre (voir style S3 pour la phrase voisine).
8. Imports `Hypotheses` et `Tournant` non utilisés — style maison constant dans tout le cours (idem `exponentielle.mdx`). Pas de constat.

**Passe E : 0 constat nouveau** (5 frontières étiquetées dans les passes B et D ; 8 candidats écartés).

**Seconde boucle A→E** : effectuée sur le texte annoté des constats ci-dessus — aucune trace nouvelle, aucune formation nouvelle, aucun badge ni terme restant. **Arrêt.**

---

## Points de style (hors constats)

- **S1.** l. 89 : « Le jaune peut aussi virer au **noir**. » — « noir » n'est pas une couleur de l'échelle. L'image est belle ; une incise l'ancrerait : « virer au noir — hors de notre échelle : ce qui vire au vert, alors, c'est la réfutation ».
- **S2.** l. 19 : « sauf si ZFC était incohérente, auquel cas elle démontrerait tout » — antécédent de « elle » ambigu (ZFC / l'hypothèse). Proposer « auquel cas cette théorie démontrerait tout ».
- **S3.** l. 101 : « Un milliard, $10^{18}$, $10^{316}$ cas — cela reste zéro preuve. » — $10^{316}$ n'est justement *pas* un nombre de cas vérifiés (personne ne les atteindra, la page vient de le dire). Proposer : « Un milliard, $10^{18}$ — et même les $10^{316}$ qu'aucun ordinateur n'atteindra — cela resterait zéro preuve. »
- **S4.** l. 35 : occasion manquée de boucler une boucle : $\zeta(2) = \pi^2/6$ est exactement le « trésor pour plus tard » promis au chapitre 19 (Bâle) — une demi-ligne suffirait à honorer la promesse (le résultat y est déjà cité vert avec référence).
- **S5.** l. 79 : « toute carte du plan » — la restriction usuelle (régions connexes, voisinage par un arc de frontière et non un point) pourrait tenir entre tirets ; registre galerie, facultatif.

---

## Priorités

1. **C1 + C2** — les deux badges verts de l'identité d'Euler (l. 41, 45) hors des trois abris (aucune référence) : violation du contrat du badge vert, à corriger en premier ; le correctif est une référence à ajouter.
2. **C8, C9** — deux énoncés badgés dont la lettre est fausse (Collatz vrai seulement pour $n \ge 1$ ; Euler sans « strictement positifs ») : corrections à un ou deux mots.
3. **C4, C5, C7** — trois affirmations mathématiques notables sans badge ni référence (localisation des zéros ; équivalence de von Koch ; chute de Pólya), et **C6** — badge vert de Poincaré sans énoncé au-dessus de lui.
4. **C3** — badge bleu manquant sur la définition de $\zeta$ ; **B1** — donner un sens au produit infini ; **A1** — monotonie tacite de $x \mapsto x^s$ ; **D1** — définir $\mathrm{Li}(x)$ ; **A2** — « vraie dans $\mathbb{N}$ ».
5. Frontières (B2, B3, D2, D3, D4) et style (S1–S5), à la discrétion de l'auteur.

**Bilan : 13 constats** (A : 2 ; B : 1 ; C : 9 ; D : 1 ; E : 0) **+ 5 frontières + 5 points de style.** Aucun reséquencement proposé ; toutes les corrections sont ponctuelles et rédigées dans la voix du cours.
