# Journal de décisions — ch. 24 (godel.mdx)

Rapports instruits : notes/relectures/godel.md (Fable, SHA 2330a69) puis
notes/relectures/godel-codex.md (Codex régénéré, SHA b03cc68). Fichier édité au
SHA courant de l'arbre (827bf19). Les numéros de ligne des rapports ont glissé
(dette CH insérée l. 170 par b03cc68) : chaque passage retrouvé par sa citation.

## Passe-0 bis Codex (ancien rapport, commit b03cc68) — vérification sur pièces

- Codex-0.1 (dette CH non soldée) — DÉJÀ FAIT — paragraphe « La dette du chapitre 13,
  soldée » présent (Gödel 1940 / Cohen 1966, hors premier théorème), vérifié l. 170.
- Codex-0.2 (Con(ZF) inconditionnel) — DÉJÀ FAIT — « si ZF est cohérent » rétabli
  l. 132 et badge l. 138 (« méta-théorème conditionnel »), vérifié (= Fable A4).
- Codex-0.3 (portée « vrai mais indémontrable » : glossaire + ch. 1) — DÉJÀ FAIT —
  glossary.ts l. 92 conditionné à la correction, methode-axiomatique l. 174 harmonisé,
  _maths.ts l. 104 sans « vrais indémontrables », tous vérifiés dans l'arbre.

## Rapport Fable (point par point)

- A1 — PRIS — le saut « Dem vrai ⟹ T ⊢ Dem » du cas 1 nomme désormais l'hypothèse (iii)
  (« un système assez riche reflète en théorème toute vérification mécanique vraie »).
- A2 — ADAPTÉ — hypothèses (ii)/(iii) ajoutées au Resultat « Vrai, mais indémontrable » ;
  « axiomes vrais dans ℕ » remplacé par « correct vis-à-vis du modèle standard — ses
  théorèmes arithmétiques sont vrais dans ℕ » (couvre ZF, s'accorde au badge, au
  glossaire et au ch. 27 qui citent tous « l'hypothèse de correction »).
- A3 — PRIS — PA (axiomes vrais dans ℕ) distingué de ZF (correction = théorèmes
  arithmétiques vrais), affichée comme confiance « un cran au-dessus » de Con(ZF).
- A4 — DÉJÀ FAIT — commit b03cc68 (cf. passe-0 bis Codex-0.2), vérifié l. 132/138.
- A5 — PRIS — programme $D$ de Turing défini sur une entrée $P$ quelconque avant
  l'autoapplication ; l'autoréférence de la définition disparaît.
- A6 — PRIS — $T$ fixé une fois pour toutes avant le Resultat d'arithmétisation
  (« machine sait reconnaître les axiomes — hypothèse (ii) à venir ») ; règle aussi
  le $T$ orphelin du lemme diagonal.
- A7 (frontière) — PRIS — demi-ligne « (tout énoncé est vrai ou faux dans ℕ : l'un des
  deux figure parmi les axiomes) ».
- Passe B — 0 constat, rien à instruire (la page cite, ne forme pas — argument repris
  contre les constats B de Codex, cf. infra).
- C1 — PRIS — badge du premier théorème : « sous l'ω-cohérence chez Gödel ; la forme
  ci-dessus, sous la seule cohérence, est due à Rosser (1936) » — aligné sur le ch. 1.
- C2 — PRIS — badge du second théorème : référence SEP ajoutée (« conditions de
  dérivabilité incluses ») ; le contrat du vert cité est restauré.
- C3 — PRIS — badge rouge sur Paris–Harrington (théorème de ZF, ni prouvable ni
  réfutable dans PA, citation 1977 de Codex 18 intégrée, réf. en).
- C4 (frontière) — PRIS — « Raisonnement déroulé ci-dessus, à partir du cas 1 » en tête
  du badge de « Vrai, mais indémontrable ».
- C5 (frontière) — ADAPTÉ — le badge de l'arithmétisation précise que « On note… » est
  une notation « du ressort du bleu » ; pas de scission de l'encadré (Codex 11 excédent).
- C6 (frontière) — PRIS — lien (réf. Goodstein fr) dupliqué sur le badge Kirby–Paris.
- D1 — PRIS — incise au lemme diagonal : « Lire T ⊢ φ … (T ⊬ φ en sera la négation) » ;
  l'annexe symbols.ts était DÉJÀ FAITE (b03cc68, entrée « Démontrabilité » vérifiée).
- D2 — PRIS — Coh(T) → Con(T) (3 occurrences : implication interne, « si T démontrait »,
  énoncé du second théorème) ; l'harmonisation hors page (badge Gentzen ch. 1) était
  DÉJÀ FAITE (b03cc68, vérifié « Con(PA) »).
- D3 — PRIS — « quatre fois déjà » → « six fois » : quatre dettes d'énoncé + deux dettes
  de méthode (bornes atteintes, Heine), accordé aux ch. 20/22/25/27 (vérifié sur pièces :
  « six dettes » ch. 25, « Six emprunts » ch. 27, AC_ω aux l. 220/222 du ch. 20 et dans
  la preuve de Heine du ch. 22).
- D4 — PRIS — « un théorème, c'est l'aboutissement d'une suite finie d'énoncés » ;
  le Prereq reste sur « une suite finie d'énoncés ».
- D5 — DÉJÀ FAIT — glossaire et accroche nav corrigés à b03cc68 (cf. Codex-0.3).
- D6 (frontière) — ADAPTÉ (fusion Codex 15) — équivalence vérifier/énumérer signalée
  en incise (« astuce de Craig, hors parcours ») ; la définition de la page reste
  « vérifier » (c'est elle que Dem utilise).
- D7 (frontière) — PRIS — « « machine » s'entend au sens intuitif ; l'aveu précis
  attendra l'encart final, avec Turing » à la première occurrence.
- D8 (frontière) — PRIS — badge Goodstein : « et jusqu'à l'écriture en base b
  héréditaire que l'encart manipule » ajouté à l'aveu d'honnêteté.
- D9 (frontière) — ADAPTÉ — « primitive récursive » glosé dans le badge (« un sens
  précis de « mécaniquement vérifiable » ») plutôt que défini (pas de chapitre hôte).
- D10 (frontière) — PRIS (via Codex 6 partiel) — codes de signes entiers ≥ 1, motif
  (« un code nul rendrait le signe invisible ») en incise.
- Styles Fable, tous les 4 pris : deux-points de l. 48 remplacé (arithmétique =
  exprimable ; vérifiable en plus) ; « Ce « donc » cache » → « Ce passage du dehors au
  dedans cache » ; « Exactement le statut de CH » nuancé dans le badge (indépendance de
  CH conditionnelle à Con(ZF), Goodstein dans PA non) ; « chiffre » glosé « numéral ».

## Rapport Codex (dédoublonné contre Fable)

- 1 — ADAPTÉ — le « donc » de « calculable, donc exprimable » nommé pour ce qu'il est
  (théorème de représentabilité) dans l'encart substitution ; refonte « Fixons une
  théorie contenant une arithmétique faible… » non reprise (A6 fixe déjà T, et
  l'hypothèse (iii) est nommée là où elle travaille, A1).
- 2 — CONV (Fable A1) — même constat, fix Fable appliqué.
- 3 — ADAPTÉ — la Conclusion des deux cas qualifie désormais chaque volet (« le premier
  sous la seule cohérence, le second au prix du cran annoncé, que le témoin raffiné de
  Rosser permet d'économiser ») ; scission en deux conclusions séparées non reprise.
- 4 — CONV (Fable A3) — correction arithmétique de ZF, fix Fable appliqué.
- 5 — CONV partielle (Fable C2) — la référence précise couvre le contrat ; déroulé des
  trois conditions en notation □ REFUSÉ (la page assume « citer sans dérouler »).
- 6 — ADAPTÉ (CONV Fable D10) — positivité des codes prise ; formation ZF du graphe de
  codage dans ℕ^<ℕ × ℕ REFUSÉE (granularité : la construction vit dans le théorème cité).
- 7 — REFUSÉ — formation ensembliste de Prf_T/Dem_T par séparation : la page ne forme
  pas ces objets, elle cite l'arithmétisation (passe B Fable motivée, précédent
  intégrale B-2/B-4) ; l'indexation par T est rendue inutile par A6 (T unique, fixé).
- 8 — REFUSÉ — totalisation et graphe de sub : granularité, l'encart est une esquisse
  qui cite la construction.
- 9 — REFUSÉ — formation de Th(ℕ) : l'« arithmétique vraie » n'est pas manipulée comme
  objet, elle réfute un contre-exemple ; la demi-ligne A7 porte l'argument.
- 10 (frontière) — REFUSÉ — construction par récursion de la suite de Goodstein :
  théorème cité hors parcours, badge élargi par D8 à l'écriture en base b.
- 11 — CONV partielle (Fable C5) — note de notation prise dans le badge ; bloc bleu
  séparé REFUSÉ (reséquencement) ; pour Con(T), l'apposition « l'énoncé « 0=1 n'est pas
  démontrable » » fait partie de l'énoncé du théorème, pas d'un badge à part.
- 12 — CONV (Fable C1) — attribution Gödel/Rosser, fix appliqué.
- 13 — CONV (Fable C2) — sa « violation majeure » confirme la priorité ; réf. ajoutée.
- 14 — CONV partielle (Fable D1/D9 + styles) — ⊢ introduit, « numéral » pris,
  « primitive récursive » glosé ; indexation Dem_T REFUSÉE (T unique fixé, A6).
- 15 — ADAPTÉ (fusion Fable D6) — équivalence signalée ; remplacement de « vérifier »
  par « énumérer » non repris : c'est la vérifiabilité mécanique des preuves que la
  page utilise réellement (Dem Σ₁), Craig fait le pont, dit en incise.
- 16 — CONV (Fable D2) — Con unifié ; formule de définition explicite non reprise
  (l'énoncé du second théorème la donne en mots).
- 17 — ADAPTÉ — badge Kirby–Paris : « plus exactement leur bonne fondation jusqu'à ε₀,
  que PA sait coder mais non démontrer » (sa phrase longue résumée).
- 18 — CONV partielle (Fable C3) — badge + citation Paris & Harrington (1977) pris ;
  glose Ramsey déjà sur la page (« variante finie du théorème de Ramsey »).
- 19 (frontière) — CONV partielle (Fable A5) — autoréférence corrigée (fix Fable) ;
  déroulé bi-argument H(P,x) complet non repris (excédent d'encart).
- 20 (style) — ADAPTÉ — « immense majorité »/« rares » (quantification sans mesure)
  reformulés : les systèmes usuels tranchent les énoncés ordinaires, l'incomplétude
  garantit l'existence d'énoncés qui leur échappent.
- Nota : la passe D Codex déclarait « quatre rencontres avec le choix — conformes » ;
  réfuté sur pièces (six dettes ch. 25, six emprunts ch. 27) — Fable D3 l'emporte.

## Répercussions

- **Formulation d'hypothèse reprise par le ch. 27 (à intégrer cette nuit)** : le
  Resultat « Vrai, mais indémontrable » énonce désormais « Si T remplit (ii) et (iii)
  et est **correct** vis-à-vis du modèle standard — ses théorèmes arithmétiques sont
  vrais dans ℕ ». La ligne Con(ZF) du ch. 27 (« moyennant l'hypothèse de correction
  affichée au chapitre 24 ») reste exacte et converge même mieux (le mot « correction »
  est maintenant dans l'énoncé encadré, plus seulement dans le badge). Pour ZF, la
  correction est explicitée « théorèmes arithmétiques vrais dans ℕ », affichée comme
  confiance — formulation à reprendre telle quelle si le ch. 27 la cite.
- **Con(ZF) conditionnel** : intouché (déjà b03cc68) — l. 132/138 restent la référence.
- **Badge AJOUTÉ (comptabilité ch. 27)** : un badge rouge « indécidable » sur
  Paris–Harrington. Le ch. 27 annonce « **Sept** énoncés portent le badge rouge » et ne
  liste pas Paris–Harrington : si le compte se fait par badge posé, il y a désormais un
  rouge de plus sur cette page. À arbitrer à l'intégration du ch. 27 (compter, ou
  préciser que le compte porte sur les énoncés phares).
- Badge Kirby–Paris (rouge) reformulé : bonne fondation ε₀ + nuance conditionnelle
  (indépendance de CH suppose Con(ZF), Goodstein dans PA non) + lien ajouté. La ligne
  Goodstein du ch. 27 (« indécidable dans PA, quoique vrai et démontrable dans ZF »)
  reste exacte.
- Badges verts des deux théorèmes : facture enrichie (Rosser 1936 au premier ; réf. SEP
  au second) — aucune couleur ne change, aucun badge supprimé.
- Comptabilité AC_ω : le paragraphe final passe de quatre à six rencontres (dettes de
  méthode incluses) — pure mise en accord avec ch. 20/22/25/27, aucune dette déplacée.
- Astuce de Craig mentionnée en incise « hors parcours », sans badge — assumé (pas une
  affirmation encadrée ; si l'orchestrateur veut un badge, une réf. Craig 1953 suffira).
- Hors page, rien à faire : glossary.ts, _maths.ts, symbols.ts, methode-axiomatique
  déjà corrigés à b03cc68 (vérifiés).
- Description frontmatter inchangée (déjà « Con(T) » et « hypothèse de correction
  affichée » — les retouches la rejoignent).

## Bilan

Fable (14 constats + 9 frontières + 4 styles) : constats 11 pris / 1 adapté / 0 refusé /
2 déjà faits ; frontières 6 prises / 3 adaptées ; 4 styles pris.
Codex ancien rapport (3 constats passe-0) : 3 déjà faits (vérifiés sur pièces).
Codex régénéré (20 constats) : 0 pris sec / 6 adaptés / 4 refusés / 10 convergences
(dont 5 partielles : l'apport neuf pris, l'excédent refusé).
Total éditions : 24 retouches ciblées dans src/pages/maths/partie-vi/godel.mdx
(178 lignes avant/après ; aucun autre fichier touché, ni build ni commit).
