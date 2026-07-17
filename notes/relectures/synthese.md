# Relecture — chapitre 27, « Synthèse : la carte de l'édifice »

Fichier relu : `src/pages/maths/partie-vi/synthese.mdx`.
Méthode : cinq passes (trace des dépendances, formations ensemblistes, contrat des badges, vocabulaire et cohérence, auto-contrôle anti-faux-positifs), bouclées jusqu'à épuisement. Note particulière « chapitre de comptabilité » appliquée (vérification croisée de toutes les dettes déclarées en amont).

---

## Passe 0 — provenance

**SHA du dépôt** : `2330a69723d903d1a4b48e2871bb4980e58bb811` (`git rev-parse HEAD` dans `/home/sfaurite/projets/cqfd`).

Fichiers lus (chemin — nombre de lignes — premier titre de section) :

| Fichier | Lignes | Premier titre |
|---|---|---|
| `src/pages/maths/partie-vi/synthese.mdx` | 120 | « Le chapitre-miroir » |
| `src/pages/maths/methodologie.mdx` | 54 | « Les quatre niveaux » |
| `src/pages/maths/comment-lire.mdx` | 100 | « Les encadrés “Hypothèses de départ” » |
| `src/data/maths/glossary.ts` | 99 | (fichier TS, export `GLOSSAIRE`) |
| `src/pages/maths/partie-i/methode-axiomatique.mdx` | 218 | « Pourquoi commencer par poser des règles du jeu » |
| `src/pages/maths/partie-i/ensembles-zf.mdx` | 183 | « Le sol de tout l'édifice » |
| `src/pages/maths/partie-ii/entiers-naturels.mdx` | 208 | « L'idée : chaque nombre est l'ensemble de ceux d'avant » |
| `src/pages/maths/partie-ii/arithmetique-de-n.mdx` | 255 | « Qu'est-ce que 2 + 2 ? » |
| `src/pages/maths/partie-ii/entiers-relatifs.mdx` | 258 | « Une soustraction qui n'existe pas encore » |
| `src/pages/maths/partie-ii/rationnels.mdx` | 215 | « La division en attente » |
| `src/pages/maths/partie-ii/reels-dedekind.mdx` | 395 | « Le dernier pas : combler les trous de ℚ » |
| `src/pages/maths/partie-ii/complexes.mdx` | 206 | « Le scandale des “imaginaires” » |
| `src/pages/maths/partie-iii/equipotence.mdx` | 154 | « Peut-on compter l'infini ? » |
| `src/pages/maths/partie-iii/denombrables.mdx` | 170 | « Dénombrable : l'infini que l'on peut mettre en file » |
| `src/pages/maths/partie-iii/diagonale-cantor.mdx` | 163 | « Tout serait-il dénombrable ? » |
| `src/pages/maths/partie-iii/hypothese-continu.mdx` | 122 | « La question laissée ouverte » |
| `src/pages/maths/partie-iv/groupes.mdx` | 257 | « L'algèbre, ou l'art de ne démontrer qu'une fois » |
| `src/pages/maths/partie-iv/arithmetique.mdx` | 219 | « Le plus vieux chapitre, et le plus vivant » |
| `src/pages/maths/partie-iv/anneaux-corps.mdx` | 172 | « Deux fils qui se rejoignent » |
| `src/pages/maths/partie-iv/polynomes.mdx` | 194 | « Un polynôme n'est pas une expression » |
| `src/pages/maths/partie-v/suites-limites.mdx` | 310 | « L'analyse commence — et elle ne coûte aucun axiome » |
| `src/pages/maths/partie-v/series.mdx` | 247 | « Sommer une infinité de termes sans rien inventer » |
| `src/pages/maths/partie-v/continuite.mdx` | 259 | « Une fonction n'est pas un dessin » |
| `src/pages/maths/partie-v/derivation.mdx` | 234 | « La pente d'un instant » |
| `src/pages/maths/partie-v/integrale.mdx` | 255 | « L'aire : la construire, pas la supposer » |
| `src/pages/maths/partie-v/exponentielle.mdx` | 253 | « La définition qui contient tout » |
| `src/pages/maths/partie-vi/godel.mdx` | 176 | « Faire des mathématiques *sur* les mathématiques » |
| `src/pages/maths/partie-vi/axiome-du-choix.mdx` | 137 | « Le neuvième axiome » |
| `src/pages/maths/partie-vi/grandes-conjectures.mdx` | 103 | « Le chapitre du badge jaune » |

**Cohérence d'ensemble, renvois dans les deux sens** — vérifiée, rien de bloquant :

- Tous les `<Prereq href>` de la page pointent vers des fichiers existants (26 cibles, toutes contrôlées).
- `methodologie.mdx` (l. 37–38) annonce le double statut de Con(ZF) « la synthèse y revient » → la synthèse y revient bien (l. 80 et 101).
- `grandes-conjectures.mdx` (l. 103) annonce « le dernier chapitre déplie la carte complète » → c'est cette page.
- Le Tournant du ch. 25 annonce les badges rouges des « chapitres 10, 11, 20 » → les quatre rouges du choix de la synthèse (l. 84–87) correspondent exactement (ch. 10 ×2, ch. 11, ch. 20).
- Comptabilité des rouges : le cours amont porte exactement six badges rouges (ch. 10 ×2, ch. 11, ch. 13, ch. 20, ch. 24-Goodstein). La synthèse en recense sept : les six, plus Con(ZF), dont le rouge est ajouté ici même — geste annoncé par la méthodologie (« double statut […] la synthèse y revient »). Rien recensé qui n'existe pas en amont, rien d'amont non recensé.
- Comptabilité des jaunes : ch. 1 (Con(ZF)), ch. 15 (Goldbach, jumeaux), ch. 26 (Riemann, Goldbach, jumeaux, Collatz, P/NP) → colonne 4 complète.
- Comptabilité des six dettes de choix : déclarations sur place vérifiées une à une (ch. 10 l. 98 et 149 ; ch. 11 l. 145 ; ch. 20 l. 93 et 222 ; ch. 22 l. 143) ; soldes au ch. 25 (l. 51–56) ; la synthèse (l. 114) reprend les six, ni plus ni moins. Aucun autre chapitre ne déclare de dette de choix (B-W ch. 18, diagonale ch. 12, plus petit zéro ch. 23 : tous explicitement « sans choix »).
- Le citation « mot pour mot » de la promesse (l. 107) coïncide avec `methode-axiomatique.mdx` l. 24 (à la majuscule initiale près).
- La citation du glossaire : aucune entrée ne renvoie vers `partie-vi/synthese` — pas de définition circulaire.

---

## Passe A — trace des dépendances

La page ne démontre rien de neuf ; ses « preuves » sont des affirmations d'audit adossées aux chapitres cités. Toutes les traces suivantes ont été vérifiées et aboutissent : la chaîne de la colonne 2 (ch. 4→23, chaque jalon du tableau contrôlé chapitre par chapitre, outil-clé compris) ; « ajoutez AC, et tous quatre virent au vert » (ch. 25, badges des quatre énoncés) ; « CH reste rouge même dans ZFC » (ch. 13) ; Goodstein rouge-dans-PA / vert-dans-ZF (ch. 24) ; le choix fini fondé sur l'élimination de ∃ (ch. 25, étape 1) ; les trois citations de conventions (1 non premier : ch. 15 l. 183 ; orientation de l'intégrale : ch. 22 l. 205 ; identifications : ch. 6–9). Une trace échoue :

**A1.** — l. 80 :
> « <Badge niveau="indecidable">…Chapitre 24</Prereq> — non démontrable dans ZF (second théorème de Gödel), **ni réfutable** moyennant l'hypothèse de correction affichée au chapitre 24 ; l'aveu fondateur du cours.</Badge> »

*Diagnostic.* La moitié « non démontrable » est couverte (second théorème, ch. 24). La moitié « ni réfutable », elle, n'est établie **nulle part** : le ch. 24 affiche l'hypothèse de correction (Résultat « Vrai, mais indémontrable ») mais n'énonce jamais l'irréfutabilité de Con(ZF), et aucune référence ne la couvre. Le badge rouge affirme donc un méta-théorème dont une des deux moitiés n'est ni déroulée ni citée. L'argument manquant tient en une ligne (un système correct ne prouve que des énoncés vrais dans ℕ ; or, sous correction, ZF est cohérente, donc ¬Con(ZF) est fausse dans ℕ), mais il faut l'écrire ou le citer.

*Proposition minimale* (dans la voix du cours, badge l. 80) :
> « — non démontrable dans ZF (second théorème de Gödel) ; ni réfutable non plus, moyennant l'hypothèse de correction affichée au chapitre 24 : un système correct ne démontre que du vrai dans ℕ, et ¬Con(ZF), qui y affirmerait une preuve de 0 = 1, y est fausse dès que ZF est correct. L'aveu fondateur du cours. »

**Passe A : 1 constat.**

---

## Passe B — formations ensemblistes

La page ne forme aucun objet nouveau : listes, tableau et badges ne manipulent que des objets construits en amont. La seule manipulation douteuse — « un cardinal strictement compris entre |ℕ| et |ℝ| », qui traite le cardinal comme un objet jamais formé dans le cours — est traitée en D1, où elle relève d'abord de la fidélité de l'énoncé.

**Passe B : 0 constat.**

---

## Passe C — contrat des badges

Couleurs conformes partout (définitions et conventions bleues, l. 29–34 ; citations vertes avec renvoi au contrat, l. 70 ; rouges sur des méta-théorèmes, jaunes sur des conjectures). Le vert de la l. 46 (« Toute cette chaîne est une déduction depuis ZF ») est un badge-somme légitime : il cite les chapitres où vivent les preuves et inclut le scrupule des deux dettes de méthode. Un constat de portée :

**C1.** — l. 78 (et encart l. 93) :
> « <Badge niveau="indecidable">…Chapitre 13</Prereq> — Gödel (1938) et Cohen (1963) : ni CH ni sa négation ne se démontrent dans ZFC.</Badge> » ; puis l. 93 : « ZFC admet des modèles où elle est vraie et d'autres où elle est fausse ».

*Diagnostic.* La clause de cohérence a disparu. Les méta-théorèmes cités sont conditionnels (« **si ZF est cohérente**, alors… » — ch. 13, Résultats de Gödel et de Cohen ; le ch. 26 en fait même un principe : « la nuance que le chapitre sur Gödel nous a appris à **toujours murmurer** »). Le badge de la synthèse affirme la conclusion sans la condition : sa portée excède ce qui est démontré au-dessus de lui. Idem pour « ZFC admet des modèles… » (faux si ZFC est incohérente). Un seul murmure suffirait pour toute la colonne 3.

*Proposition minimale* (en tête de colonne 3, après la l. 74, ou dans le badge l. 78) :
> « — toutes ces impossibilités s'entendent, comme toujours, sous la cohérence du système considéré : la clause que le cours murmure depuis le chapitre 13. »

**Passe C : 1 constat.**

---

## Passe D — vocabulaire et cohérence

**D1.** — l. 78 :
> « **L'hypothèse du continu** (CH) : aucun ensemble n'a un cardinal strictement compris entre $|\mathbb{N}|$ et $|\mathbb{R}|$. »

*Diagnostic.* Double infidélité au cours lui-même. (i) Le ch. 10 interdit explicitement d'écrire |A| isolément (« nous ne définissons **pas** l'objet |A| pris isolément — le *cardinal* ») et le ch. 12 le répète (« cette notation, toujours relationnelle et jamais un objet “cardinal” ») : « un cardinal strictement compris entre » réifie un objet jamais formé. (ii) Le ch. 13 a soigneusement **écarté** cette formulation : « Sous l'axiome du choix, cela se lit : […] aucune taille strictement comprise entre […]. Dans ZF seul — notre cadre —, cette lecture n'est **qu'une image** » ; sa forme officielle est « Toute partie de ℝ est soit au plus dénombrable, soit équipotente à ℝ ». La synthèse restaure la lecture démonétisée — en pire : « aucun ensemble » au lieu de « aucune partie de ℝ ».

*Proposition minimale* :
> « **L'hypothèse du continu** (CH) : toute partie de ℝ est au plus dénombrable ou équipotente à ℝ — aucun infini coincé entre les deux barreaux, dans la forme élémentaire que le chapitre 13 a choisie, sans cardinaux ni choix. »

**D2.** — l. 111 :
> « C'est exactement la partition des colonnes 1 et 2 : tout énoncé du cours est, ou bien dans la petite pile des admis, ou bien dans le continent des démontrés. Aucun troisième tiroir. »

*Diagnostic.* Contradiction interne avec la page elle-même, qui vient de remplir **quatre** colonnes : les sept indécidables et les conjectures sont des énoncés du cours, ni admis ni démontrés. L'intention est claire (la promesse porte sur ce qui est *utilisé* : les rouges et jaunes sont nommés, jamais affirmés), mais la lettre dit autre chose.

*Proposition minimale* :
> « tout énoncé que le cours **affirme ou utilise** est, ou bien dans la petite pile des admis, ou bien dans le continent des démontrés. Aucun troisième tiroir — les colonnes 3 et 4 ne rangent que des énoncés *nommés*, jamais des appuis. »

**D3.** — l. 113 :
> « **Les anticipations.** L'intuition géométrique de $\mathbb{C}$ (angles, cercle, rotations) invoquée au chapitre 9 était signalée comme une anticipation, non comme un acquis. Elle fut **soldée** au chapitre 23 […] »

*Diagnostic.* Dans une section-audit (« Vérifions, sans complaisance »), le pluriel « Les anticipations » suivi d'un unique exemple laisse croire à un inventaire complet. Or le cours a déclaré (et soldé) d'autres anticipations, chacune sur place : la racine carrée du module (ch. 9 → soldée au ch. 20, « enfin fondée en toute généralité ») ; la borne « au plus $n$ racines » (ch. 11 → soldée au ch. 17, « une dette d'honneur soldée ») ; la dette métamathématique de CH (ch. 13, « la partie VI le bâtira » → ch. 24). Le chapitre-miroir, qui fait profession d'exhaustivité (colonne 1 : « liste exhaustive »), doit soit les recenser, soit dire qu'il n'exemplifie.

*Proposition minimale* (compléter le point) :
> « […] soldée au chapitre 23. Ses sœurs plus discrètes ont connu le même sort, chacune soldée où le cours l'avait dit : la racine carrée du module (ch. 9 → 20), la borne “au plus $n$ racines” (ch. 11 → 17), l'appareil métamathématique de l'indécidabilité (ch. 13 → 24). »

**D4.** — l. 113 :
> « Elle fut **soldée** au chapitre 23, où $\cos$, $\sin$ et $\pi$ sont *définis par séries* et la géométrie du cercle enfin **déduite**. »

*Diagnostic.* Le ch. 23 est plus prudent que la synthèse : son encart de solde précise que le recouvrement exact du cercle (« surjectivité et injectivité sur $[0,2\pi[$ ») est « **esquissé** mais entièrement fondé sur ce chapitre », et que longueur d'arc, aire et angles « s'en déduisent » sans être déroulés. « Enfin déduite » survend d'un cran ce que le chapitre amont revendique.

*Proposition minimale* : remplacer « et la géométrie du cercle enfin déduite » par « et la géométrie du cercle enfin **fondée** — déroulée pour l'essentiel, esquissée pour le tour complet, comme le chapitre 23 le dit lui-même ».

**D5.** — l. 33 :
> « le nombre $\pi$ (le double du premier zéro de $\cos$) »

*Diagnostic.* Il manque « positif ». Le cosinus s'annule aussi en $-\pi/2$, $-3\pi/2$, … : sur ℝ, il n'a **pas** de premier zéro. Le ch. 23 (« le plus petit zéro **positif** de cos ») et le glossaire (« le double du plus petit zéro **positif** de cos ») sont exacts ; la synthèse tronque.

*Proposition minimale* : « le double du premier zéro **positif** de $\cos$ ».

**Passe D : 5 constats.**

---

## Passe E — auto-contrôle anti-faux-positifs

Chaque constat ci-dessus a été relu contre son contexte complet (les justifications « trois mots plus loin » ont été cherchées : pour A1, la mention « moyennant l'hypothèse de correction » nomme la bonne hypothèse mais ne fait pas l'inférence ; pour D2, le contexte de la promesse ne sauve pas la lettre). Aucun constat n'a été retiré ; en revanche, six points sont rétrogradés en **signalements-frontière** — utiles mais discutables, à ne corriger que si le cœur en dit :

- **F1** (l. 40) : « Le théorème de récursion légitime alors de définir $+$, $\times$ **et l'ordre** » — au ch. 5, l'ordre est défini *à partir de l'addition* par séparation, pas par récursion ; l'attribution est indirecte (sans $+$, pas de $\le$). Micro-retouche possible : « de définir $+$ et $\times$ — puis l'ordre, bâti sur l'addition ».
- **F2** (l. 46 et 114) : « deux preuves de la partie V (bornes atteintes, Heine) empruntent la voie du choix dénombrable » — exact à la source, mais Rolle/TAF (ch. 21) et le théorème fondamental (ch. 22) *héritent* de cette voie en citant ces lemmes ; le cours (ch. 25) comptabilise identiquement à la source, donc pas d'écart interne — simple point de lecture.
- **F3** (l. 36) : « Tout le reste du cours — des milliers de lignes — se déduit de cette pile » — littéralement, les théorèmes *cités sans preuve* (l. 70) ne se déduisent pas *dans le cours* ; la qualification n'arrive que trente lignes plus bas. « Tout ce que le cours démontre » serait exact d'emblée.
- **F4** (l. 112) : « le seul du cours à introduire un axiome nouveau » — le Tournant du ch. 2 introduit huit axiomes (le cadre initial) ; « nouveau » au sens du ch. 1 (ajouté après le cadre) sauve la phrase, mais « le seul à *ajouter* un axiome au cadre déjà posé » serait inattaquable. (Trois Tournants dans le cours : ch. 1, 2, 25 — vérifié.)
- **F5** (l. 93) : « ZF le prouve, en montant jusqu'à l'ordinal $\varepsilon_0$ » — le ch. 24 cite le mécanisme ordinal de Goodstein sans nommer $\varepsilon_0$ pour lui (il le nomme pour Gentzen) ; l'attribution est standard et juste, mais légèrement plus précise que la citation amont.
- **F6** (l. 93) : « aucune valeur n'est privilégiée » — lu comme « par les axiomes », c'est exact ; lu philosophiquement, cela tranche en faveur du pluralisme là où le ch. 13 refuse expressément de trancher. Une incise (« aucune valeur n'est privilégiée *par les axiomes* ») fermerait la porte.

**Passe E : 0 constat nouveau, 6 signalements-frontière.**

---

## Deuxième tour des cinq passes

Après intégration mentale des constats ci-dessus, un second passage complet (A → E) sur la page et ses appuis n'a rien produit de neuf. **Boucle close.**

---

## Points de style (hors constats)

- l. 48 : « Voici une **quinzaine** de jalons » — le tableau en compte **17**. « Dix-sept jalons » ou « une petite vingtaine » serait exact.
- l. 86 : « Une réunion dénombrable **de dénombrables** est **dénombrable** » — l'énoncé amont (ch. 11 et 25) dit « d'ensembles *au plus* dénombrables est *au plus* dénombrable » ; harmoniser éviterait un doute d'identification.
- l. 30 : l'ordre de la liste des huit axiomes (…séparation, **remplacement**, **infini**…) diffère de celui du ch. 2 (…séparation, **infini**, **remplacement**…) ; sans conséquence, mais l'alignement serait gratuit.
- l. 107 : la citation « mot pour mot » capitalise « Rien » là où le ch. 1 écrit « rien » (après deux-points) — ajustement typographique licite, à savoir.

---

## Priorités

1. **D1** (l. 78) — l'énoncé de CH contredit à la fois la forme officielle du ch. 13 et l'interdit du cardinal-objet des ch. 10/12 : c'est le constat le plus visible du chapitre-bilan.
2. **A1** (l. 80) — l'irréfutabilité de Con(ZF) est affirmée sous badge rouge sans preuve ni citation nulle part : une ligne à ajouter.
3. **C1** (l. 78 et 93) — la clause de cohérence, que le cours « murmure toujours », est absente de toute la colonne 3 : un murmure à réintroduire.
4. **D2** (l. 111) — « tout énoncé du cours… aucun troisième tiroir » contredit les quatre colonnes de la page même.
5. **D3 + D4** (l. 113) — inventaire des anticipations incomplet, et « déduite » là où le ch. 23 dit « esquissé ».
6. **D5** (l. 33) — « premier zéro **positif** de cos ».
7. Frontières F1–F6 et points de style, au fil de l'eau.
