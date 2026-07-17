# Relecture — chapitre 25, « L'axiome du choix et ses monstres »

Fichier relu : `src/pages/maths/partie-vi/axiome-du-choix.mdx`.
Méthode : les cinq passes obligatoires (A trace des dépendances, B formations
ensemblistes, C contrat des badges, D vocabulaire et cohérence, E auto-contrôle),
bouclées jusqu'à épuisement, plus la note particulière « comptabilité des dettes »
propre aux chapitres 25 et 27.

---

## Passe 0 — Provenance

SHA du dépôt (`git rev-parse HEAD`, exécuté dans `/home/sfaurite/projets/cqfd`) :
**`2330a69723d903d1a4b48e2871bb4980e58bb811`**

Fichiers lus (chemin — lignes — premier titre de section) :

| Fichier | Lignes | Premier titre |
|---|---|---|
| `src/pages/maths/partie-vi/axiome-du-choix.mdx` | 137 | « Le neuvième axiome » |
| `src/pages/maths/partie-iii/equipotence.mdx` | 154 | « Peut-on compter l'infini ? » |
| `src/pages/maths/partie-iii/denombrables.mdx` | 170 | « Dénombrable : l'infini que l'on peut mettre en file » |
| `src/pages/maths/partie-v/continuite.mdx` | 259 | « Une fonction n'est pas un dessin » |
| `src/pages/maths/partie-v/integrale.mdx` | 255 | « L'aire : la construire, pas la supposer » |
| `src/pages/maths/partie-v/suites-limites.mdx` | 310 | « L'analyse commence — et elle ne coûte aucun axiome » |
| `src/pages/maths/partie-i/methode-axiomatique.mdx` | 218 | « Pourquoi commencer par poser des règles du jeu » |
| `src/pages/maths/partie-i/ensembles-zf.mdx` | 183 | « Le sol de tout l'édifice » |
| `src/pages/maths/partie-i/relations-fonctions.mdx` | 150 | « Relier les objets entre eux » |
| `src/pages/maths/partie-ii/entiers-naturels.mdx` | 208 | « L'idée : chaque nombre est l'ensemble de ceux d'avant » |
| `src/pages/maths/partie-iii/hypothese-continu.mdx` | 122 | « La question laissée ouverte » |
| `src/pages/maths/methodologie.mdx` | 54 | « Les quatre niveaux » |
| `src/pages/maths/comment-lire.mdx` | 100 | « Les encadrés « Hypothèses de départ » » |
| `src/data/maths/glossary.ts` | 99 | (en-tête : « Glossaire — termes du cours ») |
| `src/lib/nav/_maths.ts` | 139 | (en-tête : « Navigation — SOURCE UNIQUE de l'ordre du site ») |

Tous les `<Prereq>` du corps de la page ont été suivis : suites-limites,
methode-axiomatique, entiers-naturels, denombrables, continuite (×2),
integrale, equipotence (×2), relations-fonctions (×2), ensembles-zf,
hypothese-continu — la liste ci-dessus les couvre tous.

**Numérotation** : `_maths.ts` place `axiome-du-choix` en **chapitre 25**
(partie VI : godel 24, axiome-du-choix 25, grandes-conjectures 26, synthese 27).
La note particulière « comptabilité des dettes » s'applique donc.

**Cohérence des renvois (dans les deux sens)** — vérifiée, aucune incohérence
bloquante :

- Dettes amont → ch. 25 : ch. 10 (Dedekind-infini l. 98 « chapitre 25 » ;
  trichotomie l. 149 « À solder au chapitre 25 »), ch. 11 (réunion dénombrable,
  l. 139 et 145), ch. 20 (réciproque séquentielle l. 93 ; bornes atteintes
  l. 222), ch. 22 (Heine l. 143). Six dettes, toutes pointant vers le ch. 25.
- Ch. 25 → amont : les six puces de « Solder les dettes » (l. 51–56) renvoient
  exactement à ces quatre chapitres, avec les bonnes forces (ACω ×5, AC plein ×1)
  et la bonne nature (dette d'énoncé pour 1, 2, 5, 6 ; dette de preuve pour 3, 4),
  conformément aux badges amont (rouges pour les quatre dettes d'énoncé, verts
  « ZF+ACω » pour les deux dettes de méthode).
- Le Tournant (l. 18) annonce « badge rouge (chapitres 10, 11, 20) » et « note
  explicite (chapitres 20, 22) » : conforme (deux rouges au ch. 10, un au ch. 11,
  un au ch. 20 ; notes explicites bornes atteintes ch. 20 et Heine ch. 22).
- Ch. 24 (godel, l. 176) annonce le ch. 25 (« quatre fois déjà » = les quatre
  dettes d'énoncé — conforme) ; le ch. 25 (l. 137) annonce les grandes
  conjectures (ch. 26) : ordre de navigation conforme.

**Note particulière (comptabilité des dettes)** — un grep systématique de tout
`src/pages/maths/` sur « choix / ACω / chapitre 25 » confirme :
(i) chaque dette de choix déclarée en amont figure dans l'inventaire des six
(aucune dette orpheline : la diagonale de Cantor, Bolzano–Weierstrass,
l'exponentielle et les groupes signalent explicitement qu'ils *évitent* le
choix, et ne déclarent pas de dette) ;
(ii) rien n'est recensé au ch. 25 qui n'existe plus en amont ;
(iii) la synthèse (ch. 27) recense les mêmes six dettes avec la même partition
énoncé/méthode. La phrase « les dettes ci-dessus en sont l'inventaire complet »
(l. 133) est exacte.

---

## Passe A — Trace des dépendances

**A1.** l. 103 : « Si une « longueur » $\mu$ existait, invariante par translation
et **additive sur les réunions dénombrables disjointes** » ; puis l. 107 :
« jamais un nombre entre $1$ et $3$, que l'encadrement
$[0,1] \subseteq \bigcup_q (V+q) \subseteq [-1,2]$ imposerait ».
→ **Diagnostic.** La conclusion « entre 1 et 3 » invoque tacitement trois faits
absents des hypothèses posées sur $\mu$ : sa **positivité**, sa **valeur sur les
segments** ($\mu([0,1]) = 1$, $\mu([-1,2]) = 3$ — nulle part exigé : « longueur »
entre guillemets ne le pose pas), et la **monotonie** ($A \subseteq B \Rightarrow
\mu(A) \le \mu(B)$, qui se déduit d'additivité + positivité, mais il faut le
dire). Sans ces trois faits, l'encadrement des ensembles n'impose rien aux
valeurs de $\mu$. La preuve est déroulée sur la page sous badge vert : ses
hypothèses doivent être complètes.
→ **Proposition minimale** (l. 103) : « Si une « longueur » $\mu$ existait —
positive, valant $b-a$ sur chaque segment $[a,b]$, invariante par translation et
additive sur les réunions dénombrables disjointes (positivité et additivité
donnent au passage la monotonie : une partie ne pèse jamais plus que le tout) —,
on aurait… » — et l. 107 la conclusion « entre 1 et 3 » devient légitime telle
quelle.

**A2.** l. 39 : « l'hypothèse de récurrence fournit une fonction $f$ choisissant
dans $A_1, \dots, A_n$ ; l'étape 1 nomme un $x \in A_{n+1}$ ; on prolonge $f$ en
posant $f(n+1) := x$. »
→ **Diagnostic.** Encart de type « calcul » (contrat : ligne à ligne, cf.
comment-lire), or deux pas restent tacites : (i) la **base** de la récurrence
n'est jamais posée comme instance de la propriété (l'étape 1 nomme un élément,
mais ne construit pas la fonction de choix à un ensemble — ni ne traite $n = 0$,
la fonction vide) ; (ii) le **prolongement** n'est pas formé : l'objet est
$f \cup \{(n+1, x)\}$ (paire puis réunion), fonction parce que $n+1$ n'est pas
au domaine de $f$. C'est exactement le genre de charpente que les chapitres 10
et 11 déroulent systématiquement.
→ **Proposition minimale** (fin de l'étape 2) : « En charpente : le prolongement
est $f \cup \{(n+1, x)\}$ — paire puis réunion —, fonction car $n+1$ n'appartient
pas au domaine de $f$ ; et la base $n = 1$ est la fonction $\{(1, x)\}$, formée
par paire ($n = 0$ : la fonction vide). »

**A3.** l. 94 : « c'est AC déguisé, et c'en est même un équivalent ».
→ **Diagnostic.** Le sens AC ⇒ section est déroulé (les fibres non vides, AC) ;
la **réciproque** (sections ⇒ AC), qui fonde le mot « équivalent », n'est ni
démontrée ni couverte par le badge (« Résultats démontrés via AC/Zorn ; le
second est cité… » — rien sur l'équivalence) ni référencée. Or elle tient en une
ligne avec les outils de la page.
→ **Proposition minimale** : « …et c'en est même un équivalent : réciproquement,
donnée une famille $(A_i)_{i \in I}$ d'ensembles non vides, l'application
$(i, x) \mapsto i$, de l'ensemble des couples $\{(i,x) : x \in A_i\}$ (séparation
dans $I \times \bigcup_i A_i$) vers $I$, est surjective — une section en est une
fonction de choix. »

**A-frontière (a).** l. 52 : « « continue séquentiellement $\Rightarrow$ continue
en $\varepsilon$-$\delta$ » réclame $\mathsf{AC}_\omega$ ». Le théorème amont
(ch. 20) est **ponctuel** (« continue en $a$ ») ; c'est bien cette version qui
est indémontrable dans ZF. La formulation du ch. 25, sans « en un point », admet
une lecture *globale* (« séquentiellement continue partout ⇒ continue partout »)
qui, elle, est un théorème de ZF (les témoins rationnels canoniques suffisent).
Le renvoi au ch. 20 fixe la lecture ponctuelle — signalé comme **frontière** :
une incise « en un point » fermerait la lecture fautive.

**Passe A : 3 constats (+ 1 frontière).**

---

## Passe B — Formations ensemblistes

**B1.** l. 23 : « Pour toute famille $(A_i)_{i \in I}$ d'ensembles non vides, il
existe une fonction $f$ telle que $f(i) \in A_i$ pour tout $i \in I$. »
→ **Diagnostic.** Le ch. 2 a promis, mot pour mot, que « l'énoncé précis
attendra*it* les fonctions » (ensembles-zf, l. 92). Or l'énoncé officiel du
neuvième axiome laisse deux choses informelles : la notion de **famille
indexée** — jamais définie dans le cours (le ch. 10 la glose une fois en passant,
le ch. 11 l'emploie) — et le **domaine de $f$** (l'écriture $f(i)$ présuppose
$i \in \mathrm{dom}(f)$). Pour l'axiome-titre du chapitre, la précision promise
est due.
→ **Proposition minimale** (juste sous le Resultat, l. 28) : « Précisons, comme
promis au chapitre des axiomes : une **famille** $(A_i)_{i \in I}$ est simplement
une fonction $A$ de domaine $I$ — au sens du chapitre 3 —, $A_i$ abrégeant
$A(i)$ ; et la fonction $f$ promise a pour domaine $I$ (à valeurs dans
$\bigcup_i A_i$) — on l'appelle une **fonction de choix** de la famille. »

**B-frontière (b).** l. 94 : « les fibres $g^{-1}(b)$ forment une famille
d'ensembles non vides ». La famille $b \mapsto g^{-1}[\{b\}]$ n'est pas formée
(graphe par séparation dans $B \times \mathcal{P}(A)$) — dans un paragraphe de
fil principal, le « mot de charpente » à la manière des ch. 10–11 serait
bienvenu, mais la page est, par genre, plus citante que constructive.
Frontière ; se règle d'une incise si l'on adopte la proposition A3 (qui nomme
l'ambiant).

**Passe B : 1 constat (+ 1 frontière).**

---

## Passe C — Contrat des badges

**C1.** l. 49 : « Ces énoncés « tel théorème requiert telle forme » sont
eux-mêmes des méta-théorèmes rigoureusement établis, **par construction de
modèles de ZF** — cités ici sans leurs preuves ».
→ **Diagnostic.** La justification ne couvre que les **moitiés négatives** des
six puces (« ZF seul ne prouve pas » : modèles de Feferman–Lévy, de Cohen…).
Les moitiés **positives** — « ACω suffit », « démontrable dans ZF seul »
(bornes atteintes, Heine), « équivalent à AC » (Hartogs) — s'établissent par
des *preuves* (dans ZF ou ZF+ACω), pas par des modèles. Le badge de la puce 6
(« Équivalence méta-théorique établie ») hérite du même flou : l'équivalence
trichotomie ⟺ AC est un théorème *de* ZF.
→ **Proposition minimale** (l. 49) : « …sont rigoureusement établis — les sens
« telle forme suffit » ou « démontrable dans ZF » par des preuves, les sens
« ZF seul n'y suffit pas » par construction de modèles de ZF — ; cités ici sans
leurs preuves… » (et, puce 6 : « Équivalence établie — un théorème de ZF, via
Hartogs : comparer tous les cardinaux, c'est déjà tout l'axiome du choix. »)

**C2.** l. 51 : « le **choix dénombrable** $\mathsf{AC}_\omega$ suffit — et il
le faut vraiment, puisqu'il existe des modèles de ZF où $\mathbb{R}$ lui-même
est réunion dénombrable d'ensembles dénombrables ».
→ **Diagnostic.** « il le faut vraiment » (antécédent : ACω) affirme la
**nécessité d'ACω** ; or le modèle de Feferman–Lévy n'établit que « ZF seul ne
suffit pas » — et ACω n'est en fait *pas* nécessaire : l'énoncé « réunion
dénombrable » est strictement plus faible qu'ACω. La puce 5 fait la distinction
avec soin (« le principe exactement nécessaire étant même strictement plus
faible ») ; la puce 1 doit s'aligner.
→ **Proposition minimale** : « le **choix dénombrable** $\mathsf{AC}_\omega$
suffit — et un principe de choix est vraiment nécessaire, puisqu'il existe des
modèles de ZF où… »

**C3.** l. 59, badge : « Implications strictes établies par construction de
modèles. »
→ **Diagnostic.** Badge vert au titre de la **citation** — mais sans référence,
ni dans le badge ni à proximité : le chapeau de la l. 49 (Jech + réf. ↗) porte
sur « tel théorème requiert telle forme », pas sur la hiérarchie
AC ⇒ DC ⇒ ACω. Contrat du vert : la citation pointe vers une référence précise.
→ **Proposition minimale** : « Implications strictes établies par construction
de modèles ; citées — la référence du chapitre les couvre (Jech, *The Axiom of
Choice*, 1973). » (ou ajouter la réf. ↗ dans le badge.)

**C4.** l. 80, badge : « Méta-théorème de cohérence relative, cité : dans
certains modèles de ZFC, aucun bon ordre de $\mathbb{R}$ n'est définissable. »
→ **Diagnostic.** « cité » — mais aucune référence, nulle part sur la page, ne
couvre ce résultat précis (les réf. ↗ voisines portent sur Zorn, Banach–Tarski
et la page AC générale). Même exigence que C3.
→ **Proposition minimale** : ajouter la source dans le badge — « (Jech, *The
Axiom of Choice*, 1973 ; voir aussi la réf. ↗ du chapitre) » ou un lien dédié.

**C5 — frontière.** l. 87 (« Preuve classique ; nous en donnons l'idée, non
l'appareil ordinal ») et l. 122 (« Esquisse fidèle du mécanisme ; la
construction complète dépasse ce cours ») : deux badges verts d'esquisse **sans
référence dans le badge**. Atténuation réelle : la réf. ↗ arrive quatre lignes
plus bas (l. 91, badge du cycle) pour le premier, et dans le badge du théorème
encadré (l. 116) pour le second — l'abri « citation » est à portée de main, pas
dans la main. Signalé frontière : rapatrier la réf. (ou renvoyer explicitement
au badge qui la porte) fermerait le point.

**C6.** l. 107, badge : « Théorème d'existence (Vitali) : sous AC, il existe une
partie non mesurable. »
→ **Diagnostic.** Deux lignes plus haut, le texte déclare : « ce cours n'a pas
construit de théorie de la mesure ; nous n'affirmons donc rien *sur* $\mu$ ».
Le badge affirme pourtant « il existe une partie **non mesurable** » — terme
jamais défini dans le cours. La portée du badge excède ce qui est démontré
au-dessus de lui ; ce qui est démontré est exactement : aucune « longueur » au
sens des hypothèses de l'encart ne peut mesurer $V$.
→ **Proposition minimale** : « Théorème de Vitali, démontré ci-dessus sous sa
forme honnête : sous AC, il existe $V \subseteq [0,1]$ qu'aucune « longueur »
(positive, prolongeant celle des segments, invariante par translation,
additive sur les réunions dénombrables disjointes) ne peut mesurer — ce que la
théorie de la mesure appelle une partie non mesurable. »

**Passe C : 5 constats (+ 1 frontière).**

---

## Passe D — Vocabulaire et cohérence

**D1.** l. 68 : « alors $P$ possède un élément **maximal**. »
→ **Diagnostic.** « Élément maximal » n'est défini nulle part en amont : le
ch. 3 définit ordre partiel/total, pas la maximalité ; l'entrée « Lemme de
Zorn » du glossaire l'emploie mais renvoie à *cette page même* — elle ne compte
donc pas comme définition amont. La glose tardive de la l. 87 (« un élément
sans majorant strict — un maximal ») arrive après l'énoncé et repose sur
« majorant strict », lui aussi informel. Or maximal ≠ maximum est précisément
le genre de distinction que le cours soigne.
→ **Proposition minimale** (l. 64, dans la phrase de vocabulaire) : « …un
**majorant** d'une partie $Q$ est un $m \in P$ vérifiant $x \le m$ pour tout
$x \in Q$ ; un élément $m \in P$ est **maximal** si rien ne le dépasse
strictement — $m \le x$ entraîne $x = m$ (il peut y en avoir plusieurs : maximal
n'est pas maximum). »

**D2 — frontière.** l. 94 : « choisir pour chaque $b$ un antécédent
$f(b) \in g^{-1}(b) $ » et « les fibres $g^{-1}(b)$ ».
→ **Diagnostic.** Le ch. 3 (encart « Attention : relation réciproque, fonction
réciproque, image réciproque ») réserve les **crochets** à l'image réciproque et
avertit que $g^{-1}$ *comme fonction* n'existe que si $g$ est bijective — ce que
$g$, ici surjective quelconque, n'est pas. La fibre s'écrit $g^{-1}[\{b\}]$
dans la convention du cours. Le ch. 3 tolère la parenthèse « le contexte
tranche » — d'où frontière et non constat plein — mais l'appliquer à un
*élément* $b$ est l'abus exact contre lequel l'encart met en garde.
→ **Proposition minimale** : écrire $g^{-1}[\{b\}]$ (deux occurrences).

**D3 — frontière.** l. 55 : « le sens « infini $\Rightarrow$ contient une copie
de $\mathbb{N}$ » ». La dette du ch. 10 est « infini ⇒ **Dedekind-infini** »
(équipotent à une partie stricte) ; l'identification avec « contient une copie
de $\mathbb{N}$ » est vraie dans ZF mais n'est démontrée nulle part dans le
cours (le ch. 10 ne fait que l'imager : « logerait … une copie de l'hôtel de
Hilbert »). Frontière : reprendre le libellé du ch. 10 — « le sens « infini
$\Rightarrow$ Dedekind-infini » (loger une copie de $\mathbb{N}$, comme l'image
du chapitre 10 le raconte) demande une forme de choix… » — évite d'ériger la
glose en énoncé.

**Passe D : 1 constat (+ 2 frontières).**

---

## Passe E — Auto-contrôle anti-faux-positifs

Chaque constat a été relu contre son passage complet :

- A1 : aucune positivité ni valeur d'intervalle n'apparaît ailleurs dans
  l'encart Vitali ; la clause d'honnêteté (« nous n'affirmons rien sur $\mu$ »)
  ne fournit pas les hypothèses, elle en accroît le besoin. Maintenu.
- A2 : l'encart est bien de type « calcul » (contrat ligne à ligne) ; aucun
  « mot de charpente » global ne couvre la page (contrairement aux ch. 10–11 qui
  en posent un). Maintenu.
- A3 : le badge de la l. 94 ne mentionne que « Résultats démontrés via
  AC/Zorn » ; l'équivalence n'est couverte par rien. Maintenu.
- B1 : la promesse du ch. 2 (« l'énoncé précis attendra les fonctions ») est
  explicite ; l'outil plus sobre (la définition de fonction du ch. 3) existe et
  suffit — c'est précisément pourquoi une phrase règle le constat. Maintenu.
- C2 : l'antécédent grammatical de « il le faut » est bien ACω ; la puce 5
  prouve que la page sait faire la distinction. Maintenu.
- C3/C4 : recherche exhaustive des `<a>` de la page — aucune référence ne
  couvre ces deux badges. Maintenu.
- C6 : contradiction interne à quatre lignes d'écart (« nous n'affirmons rien
  sur μ » / « il existe une partie non mesurable »). Maintenu.
- D1 : « maximal » absent du ch. 3 et du glossaire amont (l'entrée glossaire
  renvoie à la page relue — exclue par la règle ★). Maintenu.
- Les points discutables ont été rétrogradés en **frontière** plutôt
  qu'écartés : A-a (lecture ponctuelle/globale de la réciproque séquentielle),
  B-b (formation de la famille des fibres), C5 (réfs. à distance), D2
  (notation des fibres), D3 (copie de ℕ).

Une **seconde boucle complète** des cinq passes sur la page amendée de ces
constats n'a rien produit de neuf.

**Passe E : 0 constat nouveau.**

---

## Points de style (hors constats)

- **S1** (l. 64) : « **Rappelons** le vocabulaire des ordres partiels » — or
  « chaîne » et « majorant » (sur un ordre abstrait) sont définis *ici* pour la
  première fois (le ch. 8 ne définit « majorant » que dans ℝ/ℚ). « Posons » ou
  « Fixons » serait plus juste, et ces définitions gagneraient le badge bleu
  qu'ont leurs sœurs des autres chapitres.
- **S2** (l. 56) : « **Trichotomie des cardinaux** » — le ch. 10 s'interdit
  soigneusement « cardinal » comme objet (« Pourquoi n'écrivons-nous jamais
  $|A|$ tout seul ? ») et titre « Trichotomie (comparabilité des tailles) ».
  Reprendre « des tailles » maintiendrait le scrupule.
- **S3** (l. 34) : « on gardait toujours la moitié contenant une infinité de
  termes » — la règle du ch. 18 est asymétrique (« la moitié gauche si elle
  contient une infinité d'indices, sinon la droite ») ; les deux moitiés peuvent
  convenir, la formulation actuelle suggère l'unicité. « La moitié gauche dès
  qu'elle convenait, la droite sinon » serait fidèle.
- **S4** (l. 18) : le Tournant résume Gödel–Cohen sans la réserve « si ZF est
  cohérente », que le ch. 2 et la l. 127 portent tous deux ; une incise
  (« — sous la réserve de cohérence qui court depuis le chapitre 2 — »)
  alignerait les trois occurrences.
- **S5** (l. 56) : « Équivalence **méta-théorique** établie » — voir C1 : c'est
  un théorème de ZF ; le mot surqualifie.

---

## Priorités

1. **A1** — Vitali : compléter les hypothèses de $\mu$ (positivité, valeur sur
   les segments, monotonie) ; c'est une preuve déroulée sous badge vert, le
   contrat du vert est en jeu.
2. **C2** — « il le faut vraiment » (puce 1) : nécessité d'ACω affirmée à tort ;
   une retouche de trois mots.
3. **B1** — l'énoncé « précis » d'AC promis au ch. 2 : définir « famille » et le
   domaine de $f$ au pied du Resultat.
4. **C1** (avec S5) — chapeau des dettes : « établis par construction de
   modèles » ne couvre que les moitiés négatives.
5. **D1** — définir « élément maximal » avant l'énoncé de Zorn.
6. **A2** — choix fini : base de récurrence et prolongement $f \cup \{(n+1,x)\}$
   à former (une phrase).
7. **C3, C4** — deux badges verts « cités » sans référence : rapatrier Jech ou
   un lien.
8. **A3** — l'équivalence sections ⟺ AC : une ligne de réciproque (règle aussi
   B-b).
9. **C6** — badge Vitali : aligner « non mesurable » sur la forme honnête
   démontrée.
10. Frontières et style (A-a, C5, D2, D3, S1–S4) — au fil d'une passe
    d'édition.

Bilan des passes : **A : 3 (+1 frontière) · B : 1 (+1 frontière) ·
C : 5 (+1 frontière) · D : 1 (+2 frontières) · E : 0.**
Total : **10 constats**, 5 frontières, 5 points de style. La comptabilité des
dettes (note particulière ch. 25) est, elle, **exacte et complète** dans les
deux sens.
