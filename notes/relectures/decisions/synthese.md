# Journal de décisions — ch. 27 (synthese.mdx)

Rapports instruits : notes/relectures/synthese.md (Fable, SHA 2330a69) puis
notes/relectures/synthese-codex.md (Codex, SHA b03cc68). Fichier édité au SHA
f5557b5 (13 chapitres intégrés depuis les rapports, dont ch. 19/24 la nuit
précédente — commits c22eae5..f5557b5). Consignes orchestrateur spécifiques
« chapitre-miroir » : chaque compte re-vérifié par grep contre l'arbre réel.

## Arbitrage central : le compte des rouges (consigne orchestrateur n° 1)

Recompte réel des `niveau="indecidable"` du cours (hors pages méta
methodologie/comment-lire) : **7 amont** — ch. 10 ×2 (trichotomie,
Dedekind-infini), ch. 11 (réunion dénombrable), ch. 13 (CH), ch. 20
(réciproque séquentielle), ch. 24 ×2 (Goodstein **et Paris–Harrington, ajouté
cette nuit**) — plus Con(ZF), dont le rouge est posé par la synthèse elle-même
= **huit**. La page introduit sa liste par un compte plat (« Sept énoncés
portent le badge rouge ») et fait profession d'exhaustivité (« la comptabilité
complète ») : l'option « énoncés phares » trahirait le contrat du miroir.
**Arbitrage : recompter à huit.** Paris–Harrington ajouté comme quatrième
limite de système (bullet compact, même grille que Goodstein, badgé ch. 24) ;
« Huit »/« Quatre » propagés : intro colonne 3, encart des teintes (×2 + phrase
Goodstein élargie au jumeau), description frontmatter (SEPT→HUIT, trois→quatre
limites) ; PH ajouté aussi à la liste des cités-sans-preuve (« Goodstein et
Paris–Harrington côté ZF »). L'invariant de la passe 0 Fable (« rien recensé
qui n'existe pas en amont, rien d'amont non recensé ») est rétabli.

## Rapport Fable (point par point)

- A1 — PRIS — irréfutabilité de Con(ZF) désormais inférée dans le badge (« un
  système correct ne démontre que du vrai dans ℕ, or ¬Con(ZF)… y est fausse ») ;
  fusion avec Codex A6 et la consigne n° 2 : l'hypothèse est nommée en reprenant
  le Resultat « Vrai, mais indémontrable » du ch. 24 tel quel (« correct
  vis-à-vis du modèle standard : ses théorèmes arithmétiques sont vrais dans ℕ »).
- C1 — ADAPTÉ (moitié déjà faite) — le « si ZF est cohérente » du badge CH avait
  été rétabli en amont (commit b03cc68) ; ajouté ici le murmure unique en tête
  de colonne 3 (« toutes ces impossibilités s'entendant… sous la cohérence du
  système considéré »), qui couvre aussi le « ZFC admet des modèles » de l'encart.
- D1 — PRIS (CONV Codex D12) — CH reformulée dans la forme officielle du ch. 13
  (« toute partie de ℝ est soit au plus dénombrable, soit équipotente à ℝ »),
  l'image des barreaux conservée en incise, cardinal-objet banni.
- D2 — DÉJÀ FAIT — la ligne « aucun troisième tiroir » avait été réécrite au
  commit b03cc68 (vérifié par diff 2330a69..HEAD).
- D3 — PRIS — les trois sœurs recensées, chacune vérifiée sur pièces : racine
  carrée du module (complexes l. 104 → continuite l. 214 « enfin fondée en toute
  généralité »), borne « au plus n racines » (denombrables → polynomes l. 177
  « dette d'honneur soldée »), appareil métamathématique de CH (hypothese-continu
  → godel l. 170 « La dette du chapitre 13, soldée »).
- D4 — ADAPTÉ (CONV Codex D14) — « enfin **fondée** — déroulée pour l'essentiel,
  le tour complet du cercle restant une annonce, comme le chapitre 23 le dit
  lui-même » (aligné sur le vocabulaire actuel du ch. 23 : « une annonce, non
  un acquis », qui a remplacé « esquissé »).
- D5 — PRIS (CONV Codex D11) — « le double du premier zéro **positif** de cos ».
- F1 — PRIS (CONV Codex A2) — « définir + et × — puis l'ordre, bâti sur
  l'addition » (vérifié : ordre par séparation à partir de +, arithmetique-de-n
  l. 146).
- F2 — REFUSÉ — point de lecture sans écart interne (la comptabilité à la
  source est la convention du cours) ; aucune retouche.
- F3 — PRIS — « Tout ce que le cours démontre — des milliers de lignes — ».
- F4 — PRIS — « le seul du cours à **ajouter** un axiome au cadre déjà posé ».
- F5 — DÉJÀ FAIT (retouche amont) — le ch. 24 nomme désormais ε₀ pour
  Goodstein-dans-PA (badge l. 168) : l'attribution de la synthèse est couverte.
- F6 — PRIS — « aucune valeur n'est privilégiée *par les axiomes* ».
- Styles : « dix-sept jalons » PRIS (CONV Codex D13 ; 17 lignes recomptées) ;
  « réunion dénombrable d'ensembles **au plus** dénombrables est **au plus**
  dénombrable » PRIS (énoncé exact des ch. 11/25) ; ordre des huit axiomes
  aligné sur le ch. 2 (…séparation, **infini**, **remplacement**…) PRIS ;
  majuscule « Rien » de la citation REFUSÉ (ajustement typographique licite en
  tête de citation, signalé comme tel par le rapport lui-même).

## Rapport Codex (dédoublonné contre Fable)

- A1 — PRIS — Prereq vers le ch. 3 (relations-fonctions) sur « fonction,
  relation d'équivalence et quotient » : la branche structurelle se ferme.
- A2 — CONV (Fable F1) — pris.
- A3 — ADAPTÉ — « à partir de la série exponentielle **pour seul point de
  départ** » : garde l'intention (rien d'importé de la géométrie), retire la
  lecture « seul ingrédient » ; l'énumération des dépendances refusée (la
  phrase clôt le paragraphe qui vient précisément de les tracer).
- A4 (exponentielle.mdx, sous-pas de sin(π/2)=1) — HORS PÉRIMÈTRE — vérifié sur
  pièces : DÉJÀ SOLDÉ en substance par l'intégration du ch. 23 (ec96edb). Cf.
  Répercussions.
- A5 — PRIS (consigne n° alignements) — « tout ensemble infini est équipotent à
  une partie stricte de lui-même » : la définition réelle du ch. 10 (l. 98), la
  « copie de ℕ » n'étant que l'image de l'hôtel de Hilbert (ainsi qualifiée au
  ch. 25).
- A6 (frontière) — PRIS/ADAPTÉ — fusionné dans A1 Fable ; la formulation du
  ch. 24 est reprise telle quelle (consigne), non la « correction arithmétique »
  proposée par Codex.
- B7 — PRIS — $e = \sum_{n=0}^{\infty} 1/n!$ : bornes ajoutées, notation du
  ch. 19 (l. 183), dont la factorielle est désormais réellement définie.
- B8 (continuite/integrale, 1/n au rang 0) — HORS PÉRIMÈTRE + DÉJÀ FAIT —
  vérifié sur pièces : « pour chaque n ≥ 1 » partout (continuite l. 93 et 222 ;
  integrale l. 134, 141, 147) — c22eae5 + intégrations du 28/07.
- B9 (suites-limites, récursions de B-W) — HORS PÉRIMÈTRE + DÉJÀ FAIT en
  substance — vérifié sur pièces. Cf. Répercussions.
- C10 (« violation majeure », badge vert global l. 70) — ADAPTÉ — la
  suppression du badge REFUSÉE : Fable (passe C) juge le même badge conforme
  (badge-somme d'un chapitre-miroir), et retirer le vert serait une retouche
  structurelle. L'option de repli de Codex est prise : le badge désigne
  désormais où vivent les références (« chacun porte, à son chapitre d'accueil
  (15, 17, 23, 24, 25, 26), le badge qui donne sa référence précise ») —
  vérifié : chaque théorème nommé a bien un badge référencé à l'un de ces six
  chapitres.
- D11 — CONV (Fable D5).
- D12 — CONV (Fable D1).
- D13 — CONV (style Fable « quinzaine »).
- D14 — CONV (Fable D4).
- D15 — ADAPTÉ — incise minimale : « n'admettent qu'une fois, au départ — plus
  un neuvième axiome, déclaré en plein jour au chapitre 25 —, puis déduisent » ;
  la réécriture complète de la phrase refusée (souffle de l'épilogue).
- Style 1 (racines des polynômes) — ADAPTÉ — « la borne « au plus le degré »
  pour les racines des polynômes formels » (plus sobre que sa proposition).
- Style 2 (imports inutilisés) — PRIS — Hypotheses, Resultat, Tournant retirés
  (aucun rendu sur la page, vérifié).

## Consignes orchestrateur (hors rapports)

1. Compte des rouges — instruit ci-dessus (recompte à huit, PH ajouté).
2. Con(ZF)/correction — instruit via A1+A6.
3. Répercussions ch. 19 — vérifiées : le baptême $e = \sum_{n=0}^{\infty} 1/n!$
   est exact (définition directe par série, factorielle définie par récursion à
   rang, l. 181-183) ; Bernoulli, « absolument convergente » et la boucle
   ζ(2)=π²/6 n'affectent aucun compte de la synthèse (ζ figure déjà dans la
   liste citée-sans-preuve, close par une ellipse).
4. B8 — vérifié DÉJÀ FAIT (cf. supra).
5. Alignements lexicaux l. 84-85 — faits : « La trichotomie (comparabilité des
   tailles) » (le titre « des cardinaux » réifiait l'objet que le ch. 10
   interdit ; le nouveau titre est le label exact des ch. 10 et 25) ;
   Dedekind-infini aligné sur la définition (cf. Codex A5).

## Répercussions

- **Comptes et description** : le cours affiche désormais **huit** rouges ; la
  description frontmatter de la synthèse passe de « SEPT indécidables (trois
  limites…) » à « HUIT (quatre limites…) ». L'accroche de
  `src/lib/nav/_maths.ts` (l. 107) ne cite aucun nombre — rien à changer.
  Grep : aucun autre fichier ne reprend « sept rouges/indécidables/énoncés ».
- **Dépendances** : nouveau `<Prereq>` vers `/maths/partie-i/relations-fonctions`
  (ch. 3) — la synthèse déclare 27 cibles au lieu de 26 ; les passes 0 des
  rapports qui recomptaient « 26 destinations » divergeront, c'est voulu.
- **Codex A4 (exponentielle.mdx, autre fichier)** — proposition minimale du
  rapport, recopiée : « Sur [0,π/2[, cos>0 : une valeur nulle contredirait
  directement la minimalité de π/2, et une valeur négative, jointe à cos 0>0,
  fournirait par le TVI un zéro antérieur. Le TAF applique alors cette stricte
  positivité sur tout segment [x,y]⊆[0,π/2] : sin est strictement croissante
  jusqu'à l'extrémité comprise. Ainsi sin(π/2)>sin 0=0, donc sin(π/2)=1. »
  **Avis : rien à instruire — déjà satisfaite en substance** par l'état actuel
  du ch. 23 (encart « sin(π/2)=+1 : le signe, proprement », intégration
  ec96edb) : le cas cos=0 est exclu par minimalité, le cas cos<0 par TVI, et le
  passage à l'extrémité est fait via sin'=cos≥0 sur [0,π/2] *tout entier* puis
  sin(π/2)≥sin(π/4)>0. Le badge vert de l'identité d'Euler, que la synthèse
  cite, est donc couvert.
- **Codex B9 (suites-limites.mdx, autre fichier)** — proposition minimale du
  rapport, recopiée : « La règle “moitié gauche si elle contient une infinité
  d'indices, moitié droite sinon” définit une fonction sur l'ensemble des
  sous-intervalles fermés de [a,b], par séparation. Pour l'extraction, le pas
  envoie (k,r) sur le plus petit m>r tel que u_m∈I_{k+1} : son graphe se forme
  par séparation dans (ℕ²)×ℕ, il est total par l'infinité des indices
  disponibles et univoque par le bon ordre. Les deux récursions sont donc
  légitimes. » **Avis : rien à instruire — déjà satisfaite en substance** par
  l'état actuel du ch. 18 (intégration 3d6421a) : la suite des extrémités est
  formée par récursion sur X={(x,y)∈ℝ²:x≤y} (germe, pas, graphe par séparation)
  et l'extraction prend le plus petit élément de C_k (séparation + bon ordre)
  via la récursion « à rang ». Formulation différente de celle de Codex, même
  charpente.
- **Badge Con(ZF) enrichi** (hypothèse nommée + inférence d'irréfutabilité) :
  couleur et compte inchangés ; s'aligne mot pour mot sur le Resultat « Vrai,
  mais indémontrable » du ch. 24 — si ce dernier rebouge, resynchroniser.

## Bilan

Fable (7 constats + 6 frontières + 4 styles) : constats 4 pris / 2 adaptés /
0 refusé / 1 déjà fait ; frontières 4 prises, 1 refusée (F2), 1 déjà faite (F5) ;
styles 3 pris, 1 refusé.
Codex (15 constats + 2 styles) : 3 pris (A1, A5, B7) / 4 adaptés (A3, A6, C10,
D15) / 3 hors périmètre dont 3 déjà faits en substance (A4, B8, B9) / 5
convergences (A2, D11, D12, D13, D14) ; styles 1 pris, 1 adapté.
Consignes orchestrateur : 5/5 instruites (recompte des rouges à huit avec ajout
de Paris–Harrington ; hypothèse de correction reprise du ch. 24 ; répercussions
ch. 19 vérifiées sans impact ; B8 constaté déjà fait ; alignements lexicaux
l. 84-85 faits).
Total éditions : ~30 retouches ciblées dans src/pages/maths/partie-vi/synthese.mdx
(21 éditions ; aucun autre fichier touché, ni build ni commit).
