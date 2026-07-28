# Journal d'intégration — ch. 18 « Suites et limites » (suites-limites.mdx)

## Rapport Fable

- A-1 — DÉJÀ FAIT — multiplicativité |xy|=|x||y| et |1/x|=1/|x| déjà à la l. 42 (« Quatre faits »). Vérifié.
- A-2 — PRIS — quotient : ajout de l'hypothèse v_n≠0 pour tout n (la suite (1/v_n) doit exister).
- A-3 — PRIS — quotient : ligne ε finale ajoutée (le « ⟶ 0 » elliptique devient un vrai ε–N).
- A-4 — PRIS — micro-lemme de monotonie (u_m≤u_n si m≤n) inséré au §6 avant l'étape 3, réutilisé §7.
- A-5 — PRIS — passage à la limite « à partir d'un rang » ajouté en clôture du §5.
- A-6 — PRIS — non-sequitur du minorant corrigé (route de l'infimum) + réflexion inf/sup déroulée au jumeau l. 241.
- A-7 — PRIS — sens de « converger dans ℚ » précisé (même ε–N, pont par densité) à l'étape 4 de Héron.
- A-8 — PRIS — indices pair/impair produits via N et N+1 (lemme de parité, ch. 8).
- A-9 — PRIS — réunion de deux finis non disjoints (lemme 0 + additivité) ; objet E_J nommé.
- A-10 — PRIS — infini ⟹ non majoré explicité (majoré par n_k ⊆ n_k+1, fini, lemme 0).
- B-1 — ADAPTÉ — récursion de Héron re-légitimée, mais sur ℚ>0 (apport Codex B6) et non ℝ>0 : la suite est « entièrement rationnelle », l'ambiant doit l'être.
- B-2 — PRIS — suite d'intervalles (a_k,b_k) formée par récursion sur X={x≤y} ; extraction citée en version « à rang » (ch. 11-12).
- B-3 — PRIS — S_1 des multiples n·1 nommé (séparation ch. 8) dans le rappel archimédien.
- B-4 — PRIS — mot de charpente unique en tête du §4 (graphes des suites fabriquées + convention de décalage).
- B-5 — PRIS — segment [a,b]:={x:a≤x≤b} et sa longueur posés en tête de l'encart B–W, badge bleu.
- C-1 — PRIS — badge l. 42 scindé : bleu (définition) + vert (les quatre faits).
- C-2 — PRIS — badge l. 291 « esquisse détaillée » → « preuve ci-dessous » (cohérent avec « preuve complète » l. 306).
- C-3 — PRIS — badge bleu « Définition » ajouté après la définition d'« adjacentes ».
- D-1 — PRIS — définition bleue de « sous-suite » (u∘φ, φ strict. croissante) avant Bolzano–Weierstrass.
- D-2 — PRIS — « bornée / majorée / minorée » définies (badge bleu) après l'unicité ; pont |u_n|≤M ⟺ u_n∈[-M,M] dans B–W.
- D-3 — PRIS — « inégalité triangulaire, ci-dessous » → « ci-dessus » (l. 140).
- D-4 — PRIS — renvoi ch. 9 transformé en <Prereq> (complexes).
- D-5 — PRIS — « infinité » liée (<Prereq> équipotence) + « ℕ est infini, ch. 10 ».
- D-6 — PRIS — verbe « diverge » défini à la fin de l'étape 5 du contre-exemple (-1)^n.
- Style (frontmatter) — PRIS — « Définition ε/N » → « ε–N ».
- Style (l. 67 renverse/conserve) — PRIS — reformulé : le facteur positif conserve, c'est l'inverse qui renverse (converge avec Codex S1).
- Style (l. 241 « privé de bornes sup ») — PRIS — « privé de complétude ».
- Style (l. 118 notation lim) — PRIS — « nous écrirons désormais lim u_n » introduit après l'unicité.
- Passe E signalements frontière (max liste finie, image directe S, incise archimédien, micro-faits §4) — PARTIELLEMENT PRIS : hérédité du max nommée (l. 140), S nommé image directe u[ℕ] (§6), v_n→ℓ' ⟺ v_n−ℓ'→0 et suite constante bornée explicités au produit. Incise archimédienne non reprise (le « rappel » assume sa redémonstration).

## Rapport Codex (neuf uniquement ; convergences notées CONV)

- C-A1 — CONV (Fable A-8).
- C-A2 / C-C3 — PRIS (neuf) — cas N=0 de « convergente ⟹ bornée » : N pris ≥1 (max(N,1)) et liste non vide signalée, l. 140.
- C-A3 — CONV (Fable A-1, déjà fait).
- C-A4 — CONV (Fable A-2).
- C-A5 — CONV (Fable A-4).
- C-A6 — CONV (Fable A-6).
- C-A7 — REFUSÉ (neuf) — dérouler (a−b)(a+b)=0 sur place : la page renvoie déjà au ch. 9 (D-4, lien posé) ; réécrire la preuve dupliquerait un résultat démontré en amont, contre le principe déductif du cours.
- C-A8 — CONV (Fable A-6).
- C-A9 — CONV (Fable A-6/§7, sous-pas adjacentes) ; sous-pas déroulés à la reprise du §7.
- C-A10 — CONV (Fable A-9).
- C-A11 — CONV (Fable A-10).
- C-A12 — PRIS (neuf) — réduction « bornée ⟹ u_n∈[a,b] » explicitée en tête de B–W (a:=−M, b:=M).
- C-A13 — PRIS (neuf) — chaîne 2^k≥k+1 déroulée + 1/(k+1)→0 comme suite décalée du §2, produit par constante, l. 304.
- C-B1 — ADAPTÉ — graphe de |·| formé, mais sans le bloc $$ isolé de Codex : incise en ligne (souffle du texte).
- C-B2 — REFUSÉ (neuf) — réécrire les quantificateurs en forme entièrement bornée (∀ε∈ℝ, ε>0⟹…) : alourdit une définition « traitée avec cérémonie » sans gain déductif ; la convention de bornage est acquise depuis les parties I–II.
- C-B3 — REFUSÉ (neuf) — poser u_0:=0 pour 1/n et (-1)^n/n : la convention de décalage du §4 (B-4) couvre exactement ce cas (« la fonction sur ℕ qui l'accompagne une fois décalée ») ; inutile de fixer un terme ad hoc.
- C-B4 — CONV (Fable B-4).
- C-B5 — CONV (Fable, frontière image directe) — S et {x_n} nommés images directes.
- C-B6 — PRIS (neuf, supplante Fable B-1) — ambiant ℚ>0 pour Héron (cf. B-1 ADAPTÉ ci-dessus).
- C-B7 — CONV (Fable B-2/B-5).
- C-B8 — ADAPTÉ — pas d'extraction : C_k nommé + convention « 0 si vide, jamais atteint ». Repris sans surcharger (pas de récursion sur couples réécrite en bloc).
- C-C1..C7 — CONV (Fable C-1, C-2 + conséquences des A/B correspondants).
- C-D1 — CONV (Fable D-2).
- C-D2 — CONV (Fable D-1).
- C-D3 — CONV (Fable B-5/D-2).
- C-S1 — CONV (Fable, l. 67) — PRIS.
- C-S2 — CONV (Fable D-3) — PRIS.

## Répercussions

- ch. 20, 21, 22 : les définitions bleues de **segment [a,b] + longueur** (B-5) et de **sous-suite** (D-1) sont désormais posées ici ; ces chapitres pourront y renvoyer comme prévu.
- Bandeau « contrat de la partie V » (Hypothèses, en tête) : nuancé d'une clause « aux dettes de choix dénombrable près, déclarées sur place et soldées au chapitre 25 ». Répercussion sur la comptabilité des dettes : le ch. 25 (solde) et le ch. 27 doivent voir cette clause comme la promesse-cadre que les ch. 20-22 viendront honorer. Aucune dette n'est contractée DANS le ch. 18 lui-même (dichotomie déterministe, choix explicite).
- Aucun badge de ce chapitre ne change de couleur au bilan net : le badge l. 42 est scindé (bleu+vert) et trois définitions reçoivent leur badge bleu neuf, mais aucun vert existant n'est rétrogradé — les preuves visées sont complétées, pas invalidées.
- Renvois numérotés confirmés (ch. 8, 9, 10, 11-12, 14, 15) : aucun fichier amont à toucher.

## Bilan : 27 pris / 3 adaptés / 3 refusés / 1 déjà fait / ~20 convergences
