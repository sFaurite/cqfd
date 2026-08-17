# Journal de décisions — ch. 19 (series.mdx)

Rapports instruits : notes/relectures/series.md (Fable, SHA 2330a69) puis
notes/relectures/series-codex.md (Codex, SHA b03cc68 — rapport RÉGÉNÉRÉ après
l'instruction de son arrêt passe-0, circularité |xy| soldée aux commits
cdfe899/b03cc68). Fichier édité au SHA courant de l'arbre (827bf19). Les numéros
de ligne des rapports ayant glissé (retouches amont b03cc68 + voisins 18/20/22/23
intégrés), chaque passage a été retrouvé par sa citation et vérifié sur pièces.

Consigne d'orchestration vérifiée d'entrée : la circularité |xy|=|x||y| est bien
soldée — le ch. 18 (l. 42) établit la multiplicativité parmi ses « Quatre faits »,
le ch. 19 (l. 66) la *rappelle* au lieu de l'établir. Aucun constat des deux
rapports ne recouvre plus cette instruction (le Codex régénéré cite la
multiplicativité du ch. 18 sans constat) : rien à re-solder.

## Rapport Fable (point par point)

- A-1 — PRIS — sommes partielles = version « à rang » de la récursion (chapitres
  11-12), couple (n, Sₙ), pas et graphe explicités ; la page était la seule à
  citer le théorème nu.
- A-2 — PRIS — l'inférence « d'où e = 2,71828… » était invalide (l'encadrement
  démontré autorisait encore 2,71827…) ; minoration ajoutée R₇ > 1/8!+1/9! =
  10/9! > 2,75·10⁻⁵ (la somme majore ses sommes partielles), S₇ précisé en
  2,7182539…, e serré entre 2,718281 et 2,718283. Seule faute de fond de la page.
- A-3 — PRIS — « Deux libertés, à justifier une fois pour toutes » au §2 :
  linéarité (Σc·aₙ = c·Σaₙ) et série amputée (sommes partielles translatées),
  transport par les opérations sur les limites du ch. 18 ; couvre aussi les
  usages tacites des encarts e (§6).
- A-4 — PRIS — chaîne convergente⟹bornée (ch. 18) + convergence monotone + unicité
  de la limite, déroulée dans le point (Tₙ) de la comparaison ; couvre les « c'est
  leur sup » des l. 190 et 230.
- A-5 — PRIS — bonus de comparaison Σuₙ ≤ T obtenu par passage à la limite dans
  Sₙ ≤ T (ch. 18), « ce bonus servira deux fois ».
- A-6 — PRIS — convergence de Σ(−1)ⁿ⁺¹/n : citation étendue (« elle aussi citée
  sans preuve, se démontre par suites adjacentes des sommes partielles paires et
  impaires (chapitre 18) ») ; suites adjacentes vérifiées au ch. 18 §7.
- A-7 — PRIS — « pour n ≥ 1 » aux deux endroits : majorant 1/nh (l. 66) et
  encart du reste (« après le rang n ≥ 1 »).
- A-8 — PRIS — scrupules de récurrence : télescopage (« une récurrence sur n le
  redémontre terme à terme, comme au chapitre 12 ») et empilement d'Oresme
  (récurrence sur k, S_{2^{k+1}} = S_{2^k} + paquet).
- B-9 — PRIS — puissances d'un réel formées à la première occurrence (transport
  du ch. 12 à ℝ : q⁰:=1, q^{k+1}:=q^k·q, pas « ·q » fonction ℝ→ℝ, séparation) ;
  vérifié : le ch. 12 ne couvre que ℚ, le ch. 14 les groupes.
- B-10 — PRIS — factorielle définie avant e (0!:=1, (n+1)!:=(n+1)·n!, version
  « à rang », chapitres 5 et 11) ; vérifié par grep : aucune définition amont,
  le glossaire ne fait que l'annoncer.
- C-11 — PRIS — (frontière) badge Bâle : « ni π (il naîtra au chapitre 23) » ;
  vérifié : π est bien baptisé au ch. 23.
- C-12 — PRIS — (frontière, optionnel chez Fable, exigé par Codex 11) : Résultat
  e scindé en deux badges (bleu définition / vert convergence + encadrement),
  précédent « Deux badges, deux statuts » du ch. 5 vérifié.
- C-13 — ADAPTÉ — (frontière) le chiffre 10⁴³ sans badge : reformulé en image
  avouée (« un nombre de termes qui s'écrit avec plus de quarante chiffres —
  … que nous donnons donc comme une simple image, non comme un fait démontré ») ;
  ni badge-citation (pas de référence précise sous la main), ni suppression sèche
  (le choc pédagogique reste).
- D-14 — ADAPTÉ — le constat est périmé côté aval : depuis l'intégration du
  ch. 26, « le trésor promis » y est cueilli (ζ(2) = π²/6, grandes-conjectures
  l. 37). L'échéance interne est désormais nommée sur place : « le chapitre 26
  le cueillera, au détour de la fonction ζ ».
- D-15 — PRIS — pivot « aucun entier n'habite entre 0 et 1 » adossé : « un entier
  x > 0 vérifie x ≥ 1 — chapitre 6 (Prereq), transporté par les plongements des
  chapitres 7 et 8 » ; vérifié : ch. 6, paquet ordre×multiplication, point (v).
- D-16 — PRIS — « la récurrence légitime toute somme finie » → « le théorème de
  récursion » (même lien), la confusion que le ch. 5 dissipe.
- Styles Fable pris : incise badge §1 (« — démontrée plus bas, indépendamment — »),
  glose « (découpage par puissances de 2) » sur dyadiques, glose « rang décalé
  d'un cran, chapitre 18 » sur S_{n−1} (fusionnée avec Codex 6). Non retouchés
  (aucune correction exigée par le rapport) : ordre rhétorique de la l. 190,
  « suite géométrique » sans définition formelle.

## Rapport Codex (dédoublonné contre Fable)

- 1 — CONV (Fable A-1) — la formation lourde H(n,s) avec réduction complète
  REFUSÉE : l'incise de Fable (pas + graphe) suffit, granularité de la page.
- 2 — CONV partielle (style Fable badge §1) — incise prise ; le déplacement de la
  mini-preuve avant le Résultat REFUSÉ : renvoi explicite et non circulaire,
  reséquencement non minimal.
- 3 — REFUSÉ — remise « dans l'ordre logique » de la construction de e : l'ordre
  rhétorique est assumé et immédiatement payé (« Encore faut-il que cette somme
  existe » + encart suivant) ; la passe E de Fable jugeait de même.
- 4 — CONV (Fable A-2 + A-7) — n ≥ 1 et décimales pris via Fable ; la variante
  n = 9 REFUSÉE : le fix minimal à n = 7 (minorer R₇) suffit et touche moins.
- 5 — CONV (Fable B-9 + B-10) — les badges bleus dédiés aux formations REFUSÉS :
  les formations en incise ne sont pas badgées ailleurs (cf. « mot de charpente »
  du ch. 18).
- 6 — CONV partielle (Fable A-7) — apport neuf PRIS : « pour n ≥ 1 » sur S_{n−1}
  (condition nécessaire) et Σ_{n≥1} 1/n ; la quantification systématique
  (« deux suites réelles, pour tout n ∈ ℕ »…) REFUSÉE (granularité).
- 7 — REFUSÉ — reformer max/u± : pratique constante déjà auditée du ch. 18
  (passe E Fable, anti-faux-positif) ; définir le réordonnement : prose d'un
  théorème cité sans preuve, hors parcours.
- 8 — ADAPTÉ — développement décimal explicité (0,c₁c₂c₃… = donnée d'une suite
  de chiffres (cₙ), série Σcₙ/10ⁿ) SANS restreindre au seul 0,999… (le §2 vit de
  la généralité) ; Rₙ relié à e − Σ_{k≤n} 1/k! par la liberté « série amputée »
  du §2.
- 9 — CONV (Fable A-1, B-9, B-10) — badges verts conservés une fois les
  formations soldées ; aucune couleur ne change.
- 10 — PRIS — badge vert ajouté à l'encart Bernoulli, seul encart démonstratif
  de la page sans badge. Neuf et fondé : la passe E de Fable couvrait le *type*
  « rappel », pas l'absence de badge — les rappels du ch. 18 (triangulaire,
  archimédien) sont, eux, badgés.
- 11 — CONV (Fable C-12) — deux badges au Résultat e.
- 12 — CONV partielle (Fable C-11) — destination ch. 23 ajoutée ; la
  reformulation complète en « Annonce citée » REFUSÉE : le badge disait déjà
  honnêtement « cité ici hors de portée ».
- 13 — CONV (Fable C-13) — image avouée, cf. ci-dessus.
- 14 — ADAPTÉ — bornes ajoutées là où le terme n = 0 n'existe pas : Σ_{n≥1} 1/n,
  Σ_{n≥1} 1/n², Σ_{n≥1} (−1)ⁿ⁺¹/n, et bornes explicites des sommes partielles
  u± ; ℕ* remplacé par « p, q ∈ ℕ non nuls » (symbole jamais défini). Les bornes
  partout ailleurs REFUSÉES : Σuₙ sans bornes est la convention que la page pose
  au §0 (et q⁰ existe).
- 15 — CONV (Fable D-15) — son exigence de Prereq exact PRISE (Prereq ch. 6).
- 16 — PRIS (allégé) — badge bleu inline sur la définition « absolument
  convergente » (le geste de la page, cf. 0,999…) + badge final recentré :
  « L'implication “absolument convergente ⇒ convergente” est démontrée
  ci-dessus » au lieu de « Le premier énoncé ».
- 17 — CONV (Fable A-6) — l'extension de citation de Fable couvre l'exemple.
- 18 — REFUSÉ — affaiblir « seconde preuve du cours » : le compte est vérifié
  exact par le balayage large de Fable (√2 au ch. 8, la diagonale du ch. 12 ne
  nomme aucun irrationnel) ; le doute de Codex tient à son corpus restreint.
- 19 — PRIS — « six siècles avant les ε » → « près de cinq siècles » (Oresme
  ~1350 vs formalisation 1817-1870, dates internes du ch. 18).
- 20 — PRIS — « va nous servir à bien plus » précisé : « dès l'encart suivant,
  à prouver l'irrationalité de e » (annonce immédiatement vérifiable ; meilleure
  que le vague, bien que la passe E de Fable la tolérât).

## Répercussions

- **ch. 25 / ch. 27 (comptabilité des badges — ch. 27 intégré plus tard cette
  nuit)** : le solde badges du ch. 19 bouge. Ajouts : 1 vert (Bernoulli),
  2 bleus (définition « absolument convergente » ; définition e, par scission du
  Résultat — le vert y demeure, recentré sur convergence + encadrement).
  Libellés modifiés sans changement de couleur : série géométrique (incise
  « démontrée plus bas »), Oresme (cinq siècles), Bâle (destination ch. 23),
  contrôle du reste (annonce irrationalité), convergence absolue (implication
  seule). L'affirmation chiffrée 10⁴³ sans badge disparaît (image avouée).
  Aucune dette AC_ω touchée, aucun badge ne change de couleur.
- **ch. 26** : renvoi NEUF « le chapitre 26 le cueillera, au détour de la
  fonction ζ » — vérifié contre l'état réel : grandes-conjectures l. 37 dit
  « la somme de Bâle du chapitre 19 : ζ(2) = π²/6, le trésor promis ». Boucle
  cohérente dans les deux sens.
- **ch. 18 (à jour dans l'arbre)** : renvois neufs vérifiés sur pièces —
  « rang décalé d'un cran » (§4, convention décalage), suites adjacentes (§7),
  passage à la limite dans les inégalités (§5), convergente⟹bornée + unicité
  (§3). Tous présents avec la force requise.
- **ch. 23 (à jour dans l'arbre)** : renvoi neuf « π naîtra au chapitre 23 »
  vérifié (baptême de π, l. 221). Ses renvois entrants vers le ch. 19 restent
  valides : titre d'encart « Contrôle du reste : e ≈ 2,71828 » conservé (cité
  par le badge π du ch. 23), argument « la somme majore ses sommes partielles »
  conservé (cité deux fois par le ch. 23). La factorielle que le ch. 23 utilise
  est désormais réellement définie ici.
- **Glossaire (hors périmètre, rien à faire)** : l'entrée « Théorème de
  récursion » (« autorise à définir +, ×, la factorielle… ») a maintenant un
  point d'appui réel au ch. 19.
- Description frontmatter : inchangée.

## Bilan

Fable (16 constats + 5 styles) : 14 pris / 2 adaptés / 0 refusé / 0 déjà fait ;
3 styles pris, 2 sans retouche (aucune exigée).
Codex (20 constats) : 4 pris / 2 adaptés / 3 refusés / 11 convergences (dont
3 partielles : l'apport neuf pris, l'excédent refusé).
Consigne circularité |xy| : DÉJÀ FAIT vérifié sur pièces (cdfe899/b03cc68),
aucun constat résiduel à instruire.
Total éditions : 29 retouches ciblées dans src/pages/maths/partie-v/series.mdx
(aucun autre fichier touché, ni build ni commit).
