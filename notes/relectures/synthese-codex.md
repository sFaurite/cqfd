# Rapport de relecture

## Passe 0 — provenance

Commit relu : `b03cc6887e3fefa418b9be4ae42981ff1e13c636`.

Je n’ai consulté ni le web ni l’historique Git. Les liens externes présents dans les pages n’ont pas été ouverts.

| Fichier lu | Lignes | Premier titre de section |
|---|---:|---|
| `src/pages/maths/partie-vi/synthese.mdx` | 120 | l. 15 — « Le chapitre-miroir » |
| `src/pages/maths/partie-i/methode-axiomatique.mdx` | 218 | l. 16 — « Pourquoi commencer par poser des règles du jeu » |
| `src/pages/maths/partie-i/ensembles-zf.mdx` | 183 | l. 15 — « Le sol de tout l’édifice » |
| `src/pages/maths/partie-vi/axiome-du-choix.mdx` | 137 | l. 15 — « Le neuvième axiome » |
| `src/pages/maths/partie-ii/entiers-naturels.mdx` | 208 | l. 29 — « L’idée : chaque nombre est l’ensemble de ceux d’avant » |
| `src/pages/maths/partie-ii/arithmetique-de-n.mdx` | 255 | l. 16 — « Qu’est-ce que 2 + 2 ? » |
| `src/pages/maths/partie-ii/entiers-relatifs.mdx` | 258 | l. 16 — « Une soustraction qui n’existe pas encore » |
| `src/pages/maths/partie-ii/rationnels.mdx` | 215 | l. 15 — « La division en attente » |
| `src/pages/maths/partie-ii/reels-dedekind.mdx` | 395 | l. 14 — « Le dernier pas : combler les trous de ℚ » |
| `src/pages/maths/partie-ii/complexes.mdx` | 206 | l. 16 — « Le scandale des “imaginaires” » |
| `src/pages/maths/partie-iii/equipotence.mdx` | 154 | l. 15 — « Peut-on compter l’infini ? » |
| `src/pages/maths/partie-iii/denombrables.mdx` | 170 | l. 16 — « Dénombrable : l’infini que l’on peut mettre en file » |
| `src/pages/maths/partie-iii/diagonale-cantor.mdx` | 163 | l. 17 — « Tout serait-il dénombrable ? » |
| `src/pages/maths/partie-iv/groupes.mdx` | 257 | l. 17 — « L’algèbre, ou l’art de ne démontrer qu’une fois » |
| `src/pages/maths/partie-iv/arithmetique.mdx` | 219 | l. 17 — « Le plus vieux chapitre, et le plus vivant » |
| `src/pages/maths/partie-iv/anneaux-corps.mdx` | 172 | l. 16 — « Deux fils qui se rejoignent » |
| `src/pages/maths/partie-iv/polynomes.mdx` | 194 | l. 15 — « Un polynôme n’est pas une expression » |
| `src/pages/maths/partie-v/continuite.mdx` | 259 | l. 15 — « Une fonction n’est pas un dessin » |
| `src/pages/maths/partie-v/derivation.mdx` | 234 | l. 15 — « La pente d’un instant » |
| `src/pages/maths/partie-v/integrale.mdx` | 255 | l. 16 — « L’aire : la construire, pas la supposer » |
| `src/pages/maths/partie-v/suites-limites.mdx` | 310 | l. 16 — « L’analyse commence — et elle ne coûte aucun axiome » |
| `src/pages/maths/partie-v/series.mdx` | 247 | l. 15 — « Sommer une infinité de termes sans rien inventer » |
| `src/pages/maths/partie-v/exponentielle.mdx` | 253 | l. 17 — « La définition qui contient tout » |
| `src/pages/maths/methodologie.mdx` | 54 | l. 17 — « Les quatre niveaux » |
| `src/pages/maths/partie-iii/hypothese-continu.mdx` | 122 | l. 15 — « La question laissée ouverte » |
| `src/pages/maths/partie-vi/godel.mdx` | 178 | l. 15 — « Faire des mathématiques sur les mathématiques » |
| `src/pages/maths/partie-vi/grandes-conjectures.mdx` | 103 | l. 15 — « Le chapitre du badge jaune » |
| `src/pages/maths/comment-lire.mdx` | 100 | l. 25 — « Les encadrés “Hypothèses de départ” » |
| `src/data/maths/glossary.ts` | 99 | aucun titre de section Markdown |

Cohérence des renvois :

- Aller : les 26 destinations `<Prereq>` distinctes de la synthèse existent toutes.
- Retour : les 26 chapitres déclarés comme dépendances correspondent exactement à ces 26 destinations ; aucun manque, aucun fichier superflu.
- Les 26 renvois internes distincts de la synthèse, celui de la méthodologie, les deux de « Comment lire » et les 26 du glossaire se résolvent tous.
- Les libellés des prérequis ont été retrouvés sémantiquement sur les pages cibles : résultats, dettes et chapitres de règlement concordent.
- Aucune incohérence bloquante de provenance n’a donc imposé l’arrêt.

## Passe A — trace des dépendances

La page contient deux raisonnements de synthèse plutôt que des preuves nouvelles.

### Trace du « théorème-fleuve », lignes 40–70

Les faits effectivement invoqués sont :

- Construction de \(\mathbb N\) : paire, réunion, infini, parties, séparation, extensionnalité ; minimalité de \(\mathbb N\), formation du graphe du successeur et récurrence (`entiers-naturels.mdx`, l. 97–160).
- Récursion : produit cartésien, parties, séparation, \(S(n)\ne0\), injectivité de \(S\), récurrence ; puis formation uniforme des graphes de \(+\) et \(\times\) (`arithmetique-de-n.mdx`, l. 37–63 et 124–130).
- Ordre de \(\mathbb N\) : addition déjà formée, séparation dans \(\mathbb N^2\), associativité, commutativité, régularité, totalité (`arithmetique-de-n.mdx`, l. 142–181).
- \(\mathbb Z\) : relation d’équivalence formée, transitivité par régularité, quotient, indépendance des représentants, graphes des opérations, forme canonique et intégrité (`entiers-relatifs.mdx`, l. 24–229).
- \(\mathbb Q\) : quotient de \(\mathbb Z\times\mathbb Z^*\), intégrité pour les dénominateurs, opérations bien définies, existence et unicité de l’inverse, graphe de l’inversion (`rationnels.mdx`, l. 24–126).
- \(\mathbb R\) : propriétés structurelles des coupures — partie propre non vide de \(\mathbb Q\), clôture vers le bas, absence de maximum —, formation par séparation dans \(\mathcal P(\mathbb Q)\), ordre par inclusion, borne supérieure construite par réunion (`reels-dedekind.mdx`, l. 83–193).
- \(\mathbb C\) : produit cartésien, graphes des opérations, lois du corps sur le modèle déroulé de la distributivité, positivité de \(a^2+b^2\), inverse explicite et plongement de \(\mathbb R\) (`complexes.mdx`, l. 26–100).
- Cantor–Schröder–Bernstein : deux injections, récursion dans \(\mathcal P(A)\) avec pas formé comme fonction, réunion de la famille, graphe par morceaux de la bijection (`equipotence.mdx`, l. 110–138).
- Dénombrabilités : bijection explicite pour \(\mathbb Z\), fonction de couplage, dénominateur minimal et unicité du numérateur pour \(\mathbb Q\), puis Cantor–Schröder–Bernstein (`denombrables.mdx`, l. 40–126).
- Diagonale : ensemble des fonctions formé dans \(\mathcal P(\mathbb N\times\{0,1\})\), fonction diagonale formée par séparation, injection vers \(\mathbb R\), complétude, puis ensemble diagonal \(B\subseteq E\) (`diagonale-cantor.mdx`, l. 23–133).
- Algèbre : classes latérales et comptage fini pour Lagrange ; bon ordre, Bézout, lemme d’Euclide et récurrence forte en arithmétique ; structure de \(\mathbb F_p^*\) et Lagrange pour Fermat ; intégrité, division et factorisation pour les racines des polynômes.
- Analyse : complétude pour Bolzano–Weierstrass et le TVI ; encadrement du reste pour l’irrationalité de \(e\) ; bornes atteintes pour Rolle, puis fonction auxiliaire pour le TAF ; Heine et sommes de Darboux pour l’intégrabilité ; bornes atteintes et continuité pour le théorème fondamental.
- Identité d’Euler : convergence complexe, inégalité triangulaire, produit de Cauchy, binôme, équation fonctionnelle, TVI, plus petit zéro positif de \(\cos\), dérivation et monotonie, puis \(i^2=-1\).

La trace ferme tous ces embranchements sauf les constats ci-dessous.

### Trace de « La promesse, relue ligne à ligne », lignes 105–116

- La citation des lignes 105–107 concorde avec `methode-axiomatique.mdx`, l. 24.
- Le seul axiome ajouté après ZF est AC, posé par le Tournant du chapitre 25 (`axiome-du-choix.mdx`, l. 15–25 et 133).
- Les six dettes comptent bien quatre dettes d’énoncé et deux de méthode (`axiome-du-choix.mdx`, l. 49–56).
- La dette géométrique est bien déclarée au chapitre 9, mais son règlement est suraffirmé : constat A4/D4 ci-dessous.
- L’exhaustivité du bilan reste non traçable sur un maillon, le chapitre 3, faute de prérequis direct : constat A1.

### Constats A

1. `synthese.mdx:32` — « **fonction, relation d’équivalence et quotient** » → ces objets fournissent le théorème de partition, les graphes, les quotients et le “bien défini” utilisés tout au long de la chaîne, mais la synthèse ne cite jamais le chapitre 3. Le glossaire en donne le vocabulaire, pas les démonstrations structurelles ; le corpus autorisé ne permet donc pas de fermer cette branche. → Proposition minimale :

   > **Les définitions structurantes** — <Prereq href="/maths/partie-i/relations-fonctions">fonction, relation d’équivalence et quotient</Prereq>, groupe, anneau, corps, intégrale de Riemann…

2. `synthese.mdx:40` — « Le théorème de récursion légitime alors de **définir \(+\), \(\times\) et l’ordre** » → la récursion légitime directement \(+\) et \(\times\), mais l’ordre est ensuite formé par séparation à partir de l’addition (`arithmetique-de-n.mdx`, l. 126 et 146–150). → Proposition minimale :

   > Le théorème de récursion légitime alors de définir \(+\) et \(\times\) ; l’addition ainsi construite permet à son tour de définir l’ordre, puis de prouver jusqu’à \(2+2=4\).

3. `synthese.mdx:46` — « démontrée […] **à partir de la seule série exponentielle** » → la définition de l’exponentielle est le point de départ propre au chapitre 23, mais la preuve invoque aussi le produit de Cauchy, le binôme, le TVI, les accroissements finis, la complétude et le calcul dans \(\mathbb C\). « Seule » efface précisément la trace demandée. → Proposition minimale :

   > démontrée à partir de la série exponentielle, du produit de Cauchy et des acquis d’algèbre et d’analyse déjà tracés.

4. `exponentielle.mdx:224`, maillon invoqué par `synthese.mdx:46` — « Sur \([0,\pi/2[\), \(\cos>0\) : sinon \(\cos\) y prendrait une valeur négative » puis « \(\sin\) y est strictement croissante. Comme \(\sin0=0\), on a \(\sin(\pi/2)>0\) » → deux sous-pas manquent :

   - \(\cos\le0\) se divise en \(\cos=0\), exclu directement par la minimalité, et \(\cos<0\), exclu par le TVI ;
   - la croissance n’est énoncée que sur l’intervalle demi-ouvert, puis appliquée à son extrémité.

   Le badge vert de l’identité d’Euler dépend de cette fermeture. → Proposition minimale dans la page source :

   > Sur \([0,\pi/2[\), \(\cos>0\) : une valeur nulle contredirait directement la minimalité de \(\pi/2\), et une valeur négative, jointe à \(\cos0>0\), fournirait par le TVI un zéro antérieur. Le TAF applique alors cette stricte positivité sur tout segment \([x,y]\subseteq[0,\pi/2]\) : \(\sin\) est strictement croissante jusqu’à l’extrémité comprise. Ainsi \(\sin(\pi/2)>\sin0=0\), donc \(\sin(\pi/2)=1\).

5. `synthese.mdx:85` — « **Dedekind-infini — tout ensemble infini contient une copie de \(\mathbb N\)** » → le chapitre 10 définit « Dedekind-infini » comme « équipotent à une partie stricte » (`equipotence.mdx`, l. 98). L’équivalence avec « contient une copie de \(\mathbb N\) » est utilisée comme paraphrase, mais sa preuve ZF n’est pas déroulée dans le corpus. → Correction ciblée évitant ce lemme non payé :

   > **Infini \(\Rightarrow\) Dedekind-infini** — tout ensemble infini est équipotent à une partie stricte de lui-même.

6. **Frontière.** `synthese.mdx:80` — « ni réfutable moyennant **l’hypothèse de correction** affichée au chapitre 24 » → une correction arithmétique suffisante interdit à ZF de démontrer le faux énoncé \(\neg\mathrm{Con}(\mathrm{ZF})\), mais la synthèse ne calibre pas cette force ; le chapitre 24 parle de correction vis-à-vis du modèle standard de façon générale. Ce n’est pas faux sous cette hypothèse forte, mais les hypothèses exactes du rouge gagneraient à être nommées. → Proposition minimale :

   > non démontrable dans ZF par le second théorème de Gödel, ni réfutable sous l’hypothèse de correction arithmétique de ZF explicitée au chapitre 24.

**Passe A : 6 constats.**

## Passe B — formations ensemblistes

Les objets propres à la synthèse sont essentiellement des objets déjà formés dans les prérequis. Les graphes de \(+\), \(\times\), des plongements, des fonctions de couplage et diagonales, les quotients et les familles de coupures sont bien construits en amont. Trois défauts subsistent.

7. `synthese.mdx:33` — « \(e=\sum 1/n!\) » → l’indice et ses bornes manquent ; ce n’est pas une forme explicite de série. → Proposition minimale :

   > le nombre \(e=\sum_{n=0}^{\infty}\frac1{n!}\).

8. `continuite.mdx:91,218` et `integrale.mdx:137`, preuves invoquées par la comptabilité des dettes → « pour chaque \(n\) », puis \(\delta=1/n\) ou \(M-1/n\) → dans ce cours, \(0\in\mathbb N\) ; \(1/n\) est donc une application partielle utilisée sans restriction au rang \(n=0\). La justification peut être réparée sans remplacement ni nouvel outil. → Proposition minimale aux trois endroits :

   > remplacer \(1/n\) par \(1/(n+1)\), ou quantifier explicitement \(n\in\mathbb N^*\).

9. `suites-limites.mdx:298–302`, preuve de Bolzano–Weierstrass invoquée lignes 42 et 59 de la synthèse → la règle de choix des moitiés est déterministe, mais la famille \((I_k)\) n’est pas formée comme fonction ; l’extraction cite la récursion sans former son pas. → Proposition minimale dans l’encart :

   > La règle « moitié gauche si elle contient une infinité d’indices, moitié droite sinon » définit une fonction sur l’ensemble des sous-intervalles fermés de \([a,b]\), par séparation. Pour l’extraction, le pas envoie \((k,r)\) sur le plus petit \(m>r\) tel que \(u_m\in I_{k+1}\) : son graphe se forme par séparation dans \((\mathbb N^2)\times\mathbb N\), il est total par l’infinité des indices disponibles et univoque par le bon ordre. Les deux récursions sont donc légitimes.

**Passe B : 3 constats.**

## Passe C — contrat des badges

Les définitions et baptêmes de la colonne 1 sont correctement bleus. Les sept rouges ont un cadre indiqué ; les jaunes sont bien des questions ouvertes ou le pari externe sur \(\mathrm{Con}(\mathrm{ZF})\). Un seul badge vert enfreint directement le contrat, avec la gravité maximale prévue.

10. **VIOLATION MAJEURE DU BADGE VERT.** `synthese.mdx:70` — « `<Badge niveau="demontre">Tous authentiquement démontrés par leurs auteurs et sans controverse…</Badge>` » → le badge agrège treize familles de résultats. Il ne déroule aucune preuve, ne nomme aucun modèle routinier de même nature et ne donne pas, pour chacun, une référence précise. Le lien adjacent pointe vers la méthodologie, c’est-à-dire vers le contrat lui-même, non vers les preuves. Les références existent en grande partie sur les pages sources, mais le badge global ne les désigne pas. → Proposition minimale :

   > Supprimer ce vert global et écrire : « Chacun porte déjà, sur sa page source, le badge qui nomme la preuve ou donne sa référence précise ; ce bilan ne lui superpose pas un second vert. »

   Si un badge doit absolument rester, il faut au minimum relier les groupes de résultats aux pages sources : chapitre 15 pour le théorème des nombres premiers et Zhang–Maynard, chapitre 17 pour Abel–Ruffini et l’algèbre fondamentale, chapitre 23 pour la transcendance citée, chapitre 24 pour Goodstein, Gentzen et Turing, chapitre 25 pour Banach–Tarski, chapitre 26 pour Fermat–Wiles, Poincaré et \(\zeta\).

Le vert de la ligne 46 dispose, lui, de renvois précis vers les chapitres de la chaîne et déclare explicitement les deux dettes de méthode ; je ne le compte donc pas comme violation autonome. Sa portée redeviendra pleinement défendable après les corrections A3–A4.

**Passe C : 1 constat.**

## Passe D — vocabulaire et cohérence

Les termes techniques sont définis dans les prérequis ou le glossaire : axiome, définition, fonction, quotient, corps, intégrité, coupure, complétude, équipotence, dénombrable, indécidable, conjecture, continuité, dérivée, intégrale et arithmétisation. Aucun renvoi du glossaire vers la synthèse n’est utilisé comme pseudo-définition amont.

11. `synthese.mdx:33` — « \(\pi\) (le double du **premier zéro** de \(\cos\)) » → la page source définit le double du plus petit zéro **positif** (`exponentielle.mdx`, l. 211–219). Sans ce mot, la caractérisation ne concorde pas avec la définition amont. → Proposition minimale :

   > \(\pi\) — le double du plus petit zéro positif de \(\cos\).

12. `synthese.mdx:78` — « aucun ensemble n’a **un cardinal strictement compris** entre \(|\mathbb N|\) et \(|\mathbb R|\) » → le chapitre 10 refuse explicitement de construire \(|A|\) comme objet cardinal isolé (`equipotence.mdx`, l. 36), et le chapitre 13 adopte précisément une formulation relationnelle sans alephs ni choix (`hypothese-continu.mdx`, l. 25–36). → Proposition minimale conforme au langage effectivement construit :

   > **L’hypothèse du continu (CH)** : toute partie de \(\mathbb R\) est soit au plus dénombrable, soit équipotente à \(\mathbb R\).

13. `synthese.mdx:48` — « Voici **une quinzaine** de jalons » → le tableau contient exactement 17 lignes de résultats, lignes 52 à 68. Le cours réclame une comptabilité explicite. → Proposition minimale :

   > Voici **dix-sept** jalons, avec l’outil-clé qui les a payés.

14. `synthese.mdx:113` — « la géométrie du cercle **enfin déduite** » → `exponentielle.mdx:250` reconnaît encore que la surjectivité sur tout le cercle et l’injectivité sur un tour ne sont qu’esquissées. Les fonctions et les identités circulaires sont fondées ; la paramétrisation complète ne l’est pas dans le contrat vert. → Proposition minimale :

   > Elle fut soldée au chapitre 23 pour \(\cos\), \(\sin\), \(\pi\) et les identités qui fondent la lecture circulaire ; la paramétrisation complète du cercle y reste honnêtement esquissée.

15. `synthese.mdx:120` — « Les mathématiques n’admettent qu’**une fois, au départ**, puis déduisent » → contradiction interne avec les lignes 31 et 112 : AC est adopté plus tard comme nouvel axiome. Le contrat fixe précisément ce sens d’« hypothèse nouvelle ». → Proposition minimale :

   > Les mathématiques admettent au grand jour — ici ZF au départ, puis AC au seul Tournant déclaré — et déduisent ensuite.

**Passe D : 5 constats.**

## Passe E — auto-contrôle anti-faux-positifs

Chaque constat a été repris avec le passage complet :

- A2 tient malgré la phrase suivante et le tableau : la page source forme réellement l’ordre par séparation.
- A3 tient malgré la fonction de résumé de la phrase : « seule » exclut des dépendances effectivement utilisées.
- A4 n’est pas réparé trois mots plus loin ; les deux sous-pas restent absents.
- A5 n’exige pas d’ajouter AC : une reformulation par la définition disponible suffit.
- A6 est conservé comme **frontière**, puisque la correction générale mentionnée en amont est suffisante mais surdimensionnée et imprécise.
- B2 se répare par simple réindexation, sans invoquer remplacement.
- B3 ne réclame aucun choix : séparation, bon ordre et récursion déjà disponibles suffisent.
- C10 n’est pas sauvé par le lien vers la méthodologie, qui explique le contrat mais ne référence aucun des théorèmes agrégés.
- D12 respecte la formulation officielle choisie par le chapitre 13.
- D14 n’attaque pas le souffle géométrique ; elle borne seulement ce qui est réellement démontré.

Une seconde boucle complète A→E n’a produit aucun constat supplémentaire.

**Passe E : 0 nouveau constat.**

## Points de style, regroupés à part

1. `synthese.mdx:42` — « les racines des polynômes formels » est moins précis que les autres jalons. Proposition ciblée :

   > la relation « racine \(\Longleftrightarrow\) facteur » et la borne « au plus le degré de racines » pour les polynômes formels.

2. `synthese.mdx:10–13` — `Hypotheses`, `Resultat` et `Tournant` sont importés mais aucun composant correspondant n’est rendu sur la page. Les trois imports peuvent être supprimés sans toucher au texte.

## Priorités

1. **Priorité absolue :** corriger le badge vert global de la ligne 70 — violation directe du contrat.
2. **Charpente :** ajouter le prérequis du chapitre 3 ; fermer le sous-pas de \(\sin(\pi/2)=1\) ; former proprement les deux récursions de Bolzano–Weierstrass.
3. **Exactitude des dépendances :** corriger « ordre par récursion », « seule série exponentielle », la paraphrase de Dedekind-infini et les trois \(1/n\) au rang zéro.
4. **Cohérence finale :** formulation officielle de CH, règlement partiel de la géométrie, ajout de « positif » pour \(\pi\), et contradiction « une seule fois au départ »/AC.
5. **Finition :** dix-sept jalons, précision sur les racines de polynômes et imports inutilisés.