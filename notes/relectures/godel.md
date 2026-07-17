# Relecture — chapitre 24, « Les théorèmes d'incomplétude de Gödel » (`partie-vi/godel.mdx`)

Relecture en cinq passes (A–E), conforme au protocole : corrections ciblées uniquement,
contrat des badges intouchable, constats-frontière signalés comme tels.

## Passe 0 — Provenance

**SHA du dépôt** (`git rev-parse HEAD` dans `/home/sfaurite/projets/cqfd`) :
`2330a69723d903d1a4b48e2871bb4980e58bb811`

Fichiers lus intégralement (chemin — lignes — premier titre de section) :

| Fichier | Lignes | Premier titre |
|---|---|---|
| `src/pages/maths/partie-vi/godel.mdx` | 176 | « Faire des mathématiques *sur* les mathématiques » |
| `src/pages/maths/partie-i/methode-axiomatique.mdx` | 218 | « Pourquoi commencer par poser des règles du jeu » |
| `src/pages/maths/partie-iv/arithmetique.mdx` | 219 | « Le plus vieux chapitre, et le plus vivant » |
| `src/pages/maths/partie-iii/denombrables.mdx` | 170 | « Dénombrable : l'infini que l'on peut mettre en file » |
| `src/pages/maths/partie-iii/diagonale-cantor.mdx` | 163 | « Tout serait-il dénombrable ? » |
| `src/pages/maths/partie-iii/hypothese-continu.mdx` | 122 | « La question laissée ouverte » |
| `src/pages/maths/methodologie.mdx` | 54 | « Les quatre niveaux » |
| `src/pages/maths/comment-lire.mdx` | 100 | « Les encadrés « Hypothèses de départ » » |
| `src/data/maths/glossary.ts` | 99 | (données ; interface `TermeGlossaire`) |

Lectures ciblées complémentaires, imposées par la trace des faits que la page invoque
(l. 162 « le chapitre 10 l'avait annoncé », l. 176 « quatre fois déjà ») et par la
vérification des renvois entrants : `partie-iii/equipotence.mdx` (l. 36 : les ordinaux
sont bien annoncés comme non construits — l'invocation de la l. 162 est honorée),
`partie-v/continuite.mdx` (l. 93, 212–224 : dettes ACω du ch. 20),
`partie-v/integrale.mdx` (l. 143 : dette Heine du ch. 22),
`partie-vi/synthese.mdx` (l. 79–80, 114 : « Six emprunts »),
`partie-vi/axiome-du-choix.mdx` (description : « les six dettes »),
`partie-vi/grandes-conjectures.mdx` (renvois entrants),
`src/lib/nav/_maths.ts` (numérotation officielle : godel = chapitre 24 ; « Depuis
vingt-trois chapitres », l. 17, est exact).

**Cohérence d'ensemble** : les six `<Prereq>` du corps pointent vers des pages qui
contiennent bien le fait invoqué (démonstration = suite finie d'énoncés, ch. 1 l. 98 ;
unicité de la factorisation, ch. 15 ; suites finies dénombrables, ch. 11 l. 158 ;
diagonale, ch. 12 ; promesse Con(ZF), ch. 1 l. 198–204 ; grille de CH, ch. 13). Les
renvois entrants (ch. 1 l. 22, ch. 13 l. 54, ch. 26 l. 19 et 27, ch. 27 l. 79–80,
glossaire l. 17, 92, 93) pointent vers cette page pour des contenus qu'elle porte
effectivement. Aucune incohérence de corpus bloquante : l'analyse peut se dérouler.
(Deux discordances de fond découvertes au passage — glossaire contre page, « quatre
fois » contre « six emprunts » — sont des constats de relecture, traités en passe D.)

---

## Passe A — Trace des dépendances

**A1.** l. 96 : « un certain $n$ la code, donc $\mathrm{Dem}(\ulcorner G\urcorner)$ est
vrai et $T \vdash \mathrm{Dem}(\ulcorner G \urcorner)$ »
→ Le passage de « vrai dans $\mathbb{N}$ » à « démontrable dans $T$ » est le pas le plus
technique du cas 1 : il invoque tacitement la représentabilité dans $T$ des vérifications
mécaniques (Σ₁-complétude / première condition de dérivabilité) — jamais justifiée à cet
endroit, alors que c'est très exactement le travail que fait l'hypothèse (iii) du théorème.
La page nomme ce type de condition… seulement à la l. 122, pour le second théorème.
→ Proposition : « un certain $n$ la code, donc $\mathrm{Dem}(\ulcorner G\urcorner)$ est
vrai — et c'est ici que l'hypothèse (iii) travaille : un système assez riche pour
l'arithmétique reflète en théorème toute vérification mécanique vraie de ce type, donc
$T \vdash \mathrm{Dem}(\ulcorner G \urcorner)$. »

**A2.** l. 114 (Resultat « Vrai, mais indémontrable ») : « Si les axiomes de $T$ sont
vrais dans $\mathbb{N}$, il existe un énoncé $G$ **vrai dans $\mathbb{N}$** et pourtant
**indémontrable dans $T$**. »
→ L'énoncé encadré omet (ii) et (iii) — alors que la page elle-même martèle, l. 90 :
« oublier (ii), c'est énoncer une contre-vérité ». Et c'en est une ici : prenez pour $T$
l'arithmétique vraie (tous les énoncés vrais de $\mathbb{N}$ comme axiomes) — axiomes
vrais dans $\mathbb{N}$, et pourtant aucun énoncé vrai n'y est indémontrable. Le badge
vert couvre donc un énoncé faux tel quel. Le Resultat jumeau du second théorème (l. 126)
montre le geste attendu : « Si $T$ est cohérent (et remplit (ii), (iii)) ».
→ Proposition minimale : « Si $T$ remplit (ii) et (iii) et si ses axiomes sont vrais dans
$\mathbb{N}$, il existe un énoncé $G$ **vrai dans $\mathbb{N}$** et pourtant
**indémontrable dans $T$**. » (La cohérence (i) est alors acquise : des axiomes vrais ne
démontrent que du vrai — jamais $0=1$.)

**A3.** l. 110 : « C'est le cas des systèmes usuels (les axiomes arithmétiques de PA, ou
de ZF, sont vrais dans $\mathbb{N}$) »
→ Pour PA, oui — et c'est même démontrable dans notre cadre. Pour ZF, la parenthèse ne
typo-vérifie pas : les axiomes de ZF parlent d'ensembles, « vrais dans $\mathbb{N}$ » n'a
pas de sens pour eux ; ce qui est réellement supposé, c'est la **correction arithmétique**
de ZF (ses théorèmes arithmétiques sont vrais dans $\mathbb{N}$) — une confiance
strictement plus forte que Con(ZF), pas un fait établi. La synthèse (ch. 27, l. 80)
s'appuie précisément sur « l'hypothèse de correction affichée au chapitre 24 » : il faut
donc l'afficher proprement, y compris pour ZF.
→ Proposition : « C'est le cas de PA, dont les axiomes sont vrais dans $\mathbb{N}$ ;
pour ZF, dont les axiomes parlent d'ensembles, la correction s'entend ainsi : ses
théorèmes *arithmétiques* sont vrais dans $\mathbb{N}$ — une confiance de même nature que
celle du chapitre 1 sur sa cohérence, un cran au-dessus même, que nous affichons plutôt
que de la taire. »

**A4.** l. 132 : « **ZF ne démontre pas Con(ZF).** » ; l. 138 (badge bleu) : « le
méta-théorème « ZF ⊬ Con(ZF) », lui, est parfaitement démontré »
→ Le second théorème ne donne cela que **sous l'hypothèse (i)** : si ZF était incohérent,
il démontrerait tout, Con(ZF) compris. Le ch. 1 énonce la promesse conditionnellement
(« Si ZF est cohérent, alors… », l. 200) ; or la l. 132 prétend « tenir en détail » cette
promesse… en laissant tomber sa condition. La forme inconditionnelle n'est pas un
théorème.
→ Proposition : l. 132 : « **Si ZF est cohérent — le pari du chapitre 1 —, ZF ne démontre
pas Con(ZF).** » ; l. 138 : « le méta-théorème « si ZF est cohérent, ZF ⊬ Con(ZF) », lui,
est parfaitement démontré. »

**A5.** l. 173 : « fabriquez le programme $D$ qui « boucle si $H$ dit que $D$ s'arrête,
et s'arrête sinon », puis demandez à $H$ ce que fait $D$ sur lui-même »
→ Telle quelle, la définition de $D$ est autoréférente : $D$ y est défini par le verdict
de $H$ **sur $D$** — l'objet se mentionne avant d'exister. La construction correcte
définit $D$ sur une entrée quelconque, et l'autoapplication ne vient qu'ensuite ; le badge
promet pourtant « l'argument diagonal donné en entier dans son principe ».
→ Proposition : « fabriquez le programme $D$ qui, recevant un programme $P$, boucle si
$H$ dit que $P$ appliqué à lui-même s'arrête, et s'arrête sinon ; puis demandez à $H$ ce
que fait $D$ sur lui-même. »

**A6.** l. 46–48 et l. 64–66 : le Resultat « L'arithmétique parle d'elle-même » définit
$\mathrm{Dem}$ via « $n$ code une démonstration de $m$ », et le lemme diagonal écrit
« $T \vdash (G \iff P(\ulcorner G \urcorner))$ »
→ Deux dettes d'introduction jumelles : (a) la relation « être une preuve de » n'est
mécaniquement vérifiable (et primitive récursive) que **relativement à un système dont on
sait reconnaître les axiomes** — l'hypothèse (ii), posée seulement l. 90 ; à la l. 48,
aucune théorie n'est encore fixée. (b) La lettre $T$ surgit dans le lemme diagonal
(l. 66) sans avoir jamais été introduite — « exprimable dans le système », quel système ?
$T$ n'est posé qu'à la l. 84.
→ Proposition (règle les deux d'un coup) : avant le Resultat de la l. 46, une phrase :
« Fixons une fois pour toutes un système d'axiomes $T$ dont une machine sait reconnaître
les axiomes — ce sera l'hypothèse (ii) du théorème à venir — ; « démonstration » s'entend
désormais : démonstration dans $T$. »

**A7 (frontière).** l. 90 : « l'ensemble de tous les énoncés vrais de $\mathbb{N}$ est,
lui, complet »
→ Vrai, et le pas est court — tout énoncé est vrai ou faux dans $\mathbb{N}$, donc l'un
des deux figure parmi les axiomes — mais il n'est pas dit, alors que l'affirmation porte
la charge de « oublier (ii), c'est énoncer une contre-vérité ». Une demi-ligne suffirait :
« (tout énoncé est vrai ou faux dans $\mathbb{N}$ : l'un des deux est un axiome) ».
Frontière, car quasi immédiat.

**Passe A : 6 constats** (+ 1 frontière).

---

## Passe B — Formations ensemblistes

La page ne forme aucun ensemble, fonction ou famille en propre : ses seuls objets
manipulés directement sont des entiers concrets ($2^1 \cdot 3^2 \cdot 5^1 = 90$, l. 38,
calcul vérifié ; la suite $4, 26, 41, 60, 83$ de Goodstein, l. 155, recalculée exacte),
et toutes les constructions générales (codage, $\mathrm{sub}$, $\mathrm{Dem}$, suites de
Goodstein en général) appartiennent aux théorèmes **cités** — leurs formations vivent dans
les références, pas sur la page. Les suites finies invoquées l. 44 sont formées au ch. 11
(l. 156, séparation dans $\mathcal{P}(\mathbb{N}\times\mathbb{N})$). Rien à réclamer.

**Passe B : 0 constat.**

---

## Passe C — Contrat des badges

**C1.** l. 82–86 : Resultat « Premier théorème d'incomplétude (Gödel, 1931) », hypothèse
« (i) cohérent » seule ; badge « Théorème de 1931, rigoureusement établi »
→ L'énoncé sous la **seule cohérence** est la forme de **Rosser (1936)** — la page le
sait (encart des puristes, l. 107), le ch. 1 le dit dans son badge (« la forme ci-dessus,
sous la seule cohérence, est due à Rosser (1936) », l. 170). Ici, label et badge attribuent
à Gödel 1931 un énoncé qui n'est pas exactement le sien : défaut de portée du badge.
→ Proposition : badge l. 86 : « Théorème de 1931 — sous l'ω-cohérence chez Gödel ; la
forme ci-dessus, sous la seule cohérence, est due à Rosser (1936), voir l'encart des
puristes. Ce n'est ni une opinion ni une conjecture : c'est un théorème, aussi solide que
$2+2=4$. Preuve complète : SEP ↗ » (le label peut rester, l'année étant celle de la
découverte).

**C2.** l. 128 : badge vert du second théorème : « Obtenu en formalisant la preuve du
premier théorème à l'intérieur de $T$ : le « cas 1 » devient lui-même un théorème
arithmétique. » — sans aucune référence
→ La page dit elle-même que ce travail est « cité sans le dérouler » (l. 122) : c'est le
troisième abri du contrat du vert, qui **exige une référence précise**. Le badge n'en a
pas — seul badge vert « cité » de la page dans ce cas (comparer l. 50, 86, 149, 162, 173,
tous référencés ; le ch. 1 référence son second théorème, l. 182).
→ Proposition : ajouter au badge la référence SEP déjà utilisée aux l. 50 et 86 (l'entrée
SEP couvre les conditions de dérivabilité), ou Hilbert–Bernays, *Grundlagen der
Mathematik* II.

**C3.** l. 170 : « Le théorème de **Paris–Harrington** (une variante finie du théorème de
Ramsey) offre un second exemple naturel du même phénomène. »
→ Affirmation notable — un théorème nommé, vrai dans ZF et indécidable dans PA — sans
aucun badge, sur une page où même les mentions philosophiques (Lucas–Penrose) justifient
leur absence de badge. Le contrat (« chaque affirmation notable porte un badge »,
comment-lire l. 76) n'est pas honoré.
→ Proposition : accoler « <Badge niveau="indecidable">Paris–Harrington (1977) : théorème
de ZF, ni prouvable ni réfutable dans PA — même grille que Goodstein. réf. ↗</Badge> »
(lien à prendre sur l'article Wikipédia du théorème au moment de l'édition).

**C4 (frontière).** l. 116 : le badge de « Vrai, mais indémontrable » explique la
sémantique mais ne dit pas *où vit la preuve* (contrat de la méthodologie, l. 28 : « le
badge dit où vit la preuve ») — elle est déroulée au paragraphe l. 110. Ajouter
« Raisonnement déroulé ci-dessus, à partir du cas 1 » en tête de badge.

**C5 (frontière).** l. 46–52 : le Resultat mêle sous un badge vert un théorème cité **et**
une définition (« On note $\mathrm{Dem}(m)$… »), qui relève du bleu par taxonomie. Mineur
puisque le badge ne prétend rien démontrer de la notation ; sortir la phrase « On note… »
du champ du badge, ou préciser dans le badge que la seconde phrase est une notation.

**C6 (frontière).** l. 168 : badge rouge Kirby–Paris cité en auteur-année sans lien, là
où toutes les autres citations de la page portent un lien ; la réf. du badge Goodstein
au-dessus couvre le sujet — dupliquer ce lien par uniformité.

**Passe C : 3 constats** (+ 3 frontières).

---

## Passe D — Vocabulaire et cohérence

**D1.** l. 66 (puis l. 84, 96, 98, 102, 107, 122…) : le symbole $\vdash$ (et $\nvdash$)
→ Jamais défini : ni sur la page, ni dans aucun chapitre amont (grep : le tourniquet
n'apparaît **que** dans godel.mdx), ni dans l'index des symboles (`symbols.ts` ne le
contient pas). La lecture « $T$ démontre » n'est inférable qu'à la l. 96.
→ Proposition : au premier emploi (lemme diagonal, l. 66), une incise : « — lire
$T \vdash \varphi$ : « $\varphi$ est démontrable dans $T$ » ; $T \nvdash \varphi$ en est
la négation — » ; et (annexe, hors page) ajouter ⊢ / ⊬ à `src/data/maths/symbols.ts`.

**D2.** l. 122 et 126 : $\mathrm{Coh}(T)$ ; l. 132, 138, 149 et description l. 5 :
$\mathrm{Con}(\mathrm{ZF})$, $\mathrm{Con(PA)}$, « Con(T) »
→ Deux graphies pour la même notation **sur la même page**, dont l'une (Con) n'est jamais
définie — c'est pourtant la l. 126 qui pose « l'énoncé arithmétique $\mathrm{Coh}(T)$ ».
→ Proposition : uniformiser sur $\mathrm{Con}$ (trois retouches : l. 122 ×2, l. 126),
la description, la suite du cours (synthèse l. 80) et l'usage standard l'employant déjà.
À noter pour l'orchestrateur : le badge Gentzen du ch. 1 (l. 186) écrit « Coh(PA) » —
harmonisation hors page à prévoir.

**D3.** l. 176 : « Nous avons croisé, quatre fois déjà, un axiome que nous n'avons jamais
adopté : dans la réunion dénombrable, dans la caractérisation séquentielle, dans l'infini
de Dedekind — sous sa forme dénombrable — et dans la trichotomie des cardinaux »
→ Compte faux au regard de la comptabilité du cours : le ch. 25 solde « les **six**
dettes » et la synthèse (l. 114) recense « **Six** emprunts » — les quatre dettes
d'énoncé listées ici, **plus** deux dettes de méthode où la preuve adoptée a bel et bien
payé ACω : bornes atteintes (ch. 20, l. 216 : « $AC_\omega$, une fois de plus ») et Heine
(ch. 22, l. 143). Le lecteur qui tourne la page trouve six dettes là où on lui en a
annoncé quatre.
→ Proposition : « Nous l'avons croisé six fois déjà : quatre fois où l'énoncé lui-même
échappe à ZF — dans la réunion dénombrable, dans la caractérisation séquentielle, dans
l'infini de Dedekind sous sa forme dénombrable, et dans la trichotomie des cardinaux, qui
le réclame tout entier — et deux fois où seule notre preuve a préféré sa voie (les bornes
atteintes, Heine). Au chapitre suivant, il est temps de le regarder en face… »

**D4.** l. 17 : « Un théorème, c'est une suite finie d'énoncés menant des axiomes à une
conclusion »
→ Au ch. 1 (l. 98), la suite finie d'énoncés est la **démonstration** ; le théorème en
est le dernier énoncé. La phrase confond l'outil et son aboutissement — sur la page même
qui fait de la distinction énoncé/preuve son sujet.
→ Proposition : « Un théorème, c'est l'aboutissement d'une suite finie d'énoncés menant
des axiomes à une conclusion » (le lien `<Prereq>` reste sur « une suite finie
d'énoncés »).

**D5.** `glossary.ts` l. 92, entrée « Théorèmes d'incomplétude (Gödel) » : « contient des
énoncés vrais indémontrables »
→ Le glossaire affirme sans condition ce que la page s'échine à conditionner : « sans
cette hypothèse de correction, on garde l'indémontrabilité, mais plus la vérité »
(l. 110), hypothèse expressément « affichée dans l'énoncé » (l. 116). Le résumé dément la
page vers laquelle il renvoie.
→ Proposition (glossaire) : « Résultats (1931) : tout système cohérent, récursivement
axiomatisable et assez riche pour l'arithmétique contient des énoncés qu'il ne peut ni
démontrer ni réfuter — vrais dans ℕ si le système est correct pour le modèle standard
(hypothèse affichée au ch. 24) — et, s'il est cohérent, ne peut prouver sa propre
cohérence. » (Hors corpus, même formule fautive dans l'accroche de navigation du
chapitre, `src/lib/nav/_maths.ts` l. 104 : « des énoncés vrais indémontrables » — même
correctif à envisager.)

**D6 (frontière).** l. 90 : « « Récursivement axiomatisable » veut dire une machine peut
**vérifier** si un texte donné est un axiome » — deux phrases plus loin : « sa liste
d'axiomes n'est **énumérable** par aucun algorithme » ; et le ch. 1 (l. 164) glose par
« énumérée par un algorithme ». Les deux notions coïncident (astuce de Craig), mais c'est
un théorème, pas une évidence. Rien de faux sur la page (non-énumérable entraîne
non-vérifiable, le sens utilisé) ; harmoniser d'un mot ou signaler l'équivalence.

**D7 (frontière).** « machine », « algorithme », « calculable » servent de primitives dès
la l. 48 — jusque dans l'hypothèse (ii) du théorème — et l'aveu n'arrive qu'à l'encart
final (l. 173 : « la définition précise des machines dépasse ce cours »). Une incise à la
première occurrence (« au sens intuitif ; Turing 1936, encart final ») serait dans la voix
du cours.

**D8 (frontière).** l. 155 : l'encart Goodstein fait manipuler « l'écriture en base 2
héréditaire » — l'existence/unicité de l'écriture en base $b$ n'est construite nulle part
dans le cours. Admissible : tout le théorème est cité hors parcours et le badge le dit ;
un mot (« l'écriture en base $b$, que nous n'avons pas construite ») compléterait
l'honnêteté.

**D9 (frontière).** l. 50 : « relation primitive récursive » — terme jamais défini dans
le cours ; toléré dans une citation (c'est « exprimable dans l'arithmétique » qui porte le
poids), mais un lecteur ne peut le résoudre nulle part.

**D10 (frontière).** l. 32 : le codage par exposants suppose tacitement des codes de
symboles $\geq 1$ (un code $0$ rendrait le symbole invisible dans la factorisation) ;
l'exemple choisit $1$ et $2$, la convention générale n'est pas dite. Une demi-ligne si
l'on veut.

**Passe D : 5 constats** (+ 5 frontières).

---

## Passe E — Auto-contrôle anti-faux-positifs

Chaque constat a été relu contre son passage complet : (A1) aucune justification à
proximité — l'hypothèse (iii) n'est invoquée nulle part dans l'encart ; (A2) le contexte
(l. 110 : « les systèmes usuels ») n'entre pas dans l'encadré, qui se lit seul, et le
standard est fixé par la page même (l. 90) ; (A3) la lecture charitable (« l'arithmétique
de ZF ») a été pesée — elle exige de toute façon la reformulation proposée ; (A4) la
conditionnalité est confirmée par le ch. 1, la synthèse et la grille du cours (Coh(ZF)
conjecturée, ch. 1 l. 208–214) ; (A5) l'autoréférence est dans la lettre du texte, la
correction est d'une ligne ; (A6/D1) grep exhaustif : ni $T$ ni ⊢ ne sont introduits en
amont ; (C1–C3, D2–D5) vérifiés sur pièces (badges du ch. 1, comptes des ch. 20/22/25/27,
glossaire). Aucun outil plus sobre déjà disponible ne dispense d'aucune des corrections
proposées ; les huit points discutables sont marqués « frontière » ci-dessus et non
comptés. Remarque hors constat : le sommet « $3\cdot 2^{402653210} - 1$ » (l. 155) est
conforme aux valeurs classiques pour la suite de Goodstein de départ 4, mais n'est pas
revérifiable hors ligne dans le cadre de cette relecture.

Une **seconde boucle complète** des cinq passes sur le texte annoté n'a rien produit de
nouveau.

**Passe E : 0 constat nouveau.**

---

## Points de style (hors constats)

- l. 48 : « est **arithmétique** : une machine peut la vérifier » — le deux-points fait
  passer pour synonymes deux propriétés distinctes (définissable dans le langage des
  entiers ; mécaniquement vérifiable), toutes deux vraies ici. Suggestion : « est
  **arithmétique** — exprimable dans le langage des entiers — et, mieux, une machine peut
  la vérifier ».
- l. 122 : « Ce « donc » cache le vrai travail » — aucun « donc » ne précède ; écrire
  « Ce passage du dehors au dedans cache le vrai travail ».
- l. 168 : « Exactement le statut de CH dans ZFC » — l'indépendance de CH est
  conditionnelle à Con(ZF), celle de Goodstein dans PA est un théorème sec de ZF ;
  « exactement » force légèrement.
- l. 75 : « le *chiffre* de $b$ » — le mot est standard chez les logiciens (numéral), mais
  une glose d'un mot aiderait le lecteur venu du reste du cours.

---

## Priorités

1. **A2** — Resultat « Vrai, mais indémontrable » sans (ii)/(iii) : badge vert sur un
   énoncé faux tel quel, au standard que la page fixe elle-même. La correction est de
   quelques mots.
2. **A4** — « ZF ne démontre pas Con(ZF) » inconditionnel (l. 132 et badge l. 138) : la
   promesse du ch. 1 est conditionnelle, sa « tenue en détail » ne peut pas l'être moins.
3. **C2** — badge vert du second théorème sans référence : seul badge « cité » de la page
   hors des trois abris du contrat.
4. **C1** — attribution à Gödel 1931 de la forme sous seule cohérence (Rosser 1936) ;
   aligner le badge sur celui du ch. 1.
5. **A1** — le saut « vrai ⟹ $T \vdash$ » du cas 1 : nommer l'hypothèse (iii) à l'endroit
   où elle travaille.
6. **A6** — fixer $T$ (et l'hypothèse (ii)) avant le Resultat de l'arithmétisation ; règle
   aussi le $T$ orphelin du lemme diagonal.
7. **D3** — « quatre fois déjà » contre les six emprunts des ch. 20/22/25/27 : accorder la
   comptabilité.
8. **A3** — « les axiomes… de ZF sont vrais dans ℕ » : reformuler la correction de ZF en
   termes de théorèmes arithmétiques, et l'afficher comme confiance.
9. **C3** — badge manquant sur Paris–Harrington.
10. **A5** — l'autoréférence du programme $D$ chez Turing : une ligne.
11. **D1, D2, D4, D5** — le tourniquet ⊢ jamais introduit (+ index des symboles) ;
    Coh/Con à unifier ; « un théorème = une suite finie d'énoncés » ; l'entrée de
    glossaire (et l'accroche de nav) qui omettent l'hypothèse de correction.

Frontières signalées, à la discrétion de l'éditeur : A7, C4–C6, D6–D10, et les quatre
points de style.
