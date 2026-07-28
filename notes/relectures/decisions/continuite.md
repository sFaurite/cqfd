# Journal d'intégration — ch. 20 « La continuité et les valeurs intermédiaires »

Fichier : src/pages/maths/partie-v/continuite.mdx
Rapports : notes/relectures/continuite.md (Fable, 19 constats) + continuite-codex.md (Codex).

## Rapport Fable — point par point

- F1 (majorant *entier* de ℤ pour ⌊·⌋, l.45) — PRIS — Archimède appliqué à x fournit N>x entier, le majorant qu'exige le lemme du ch.8.
- F2 (discrétude de ℤ, ⌊x⌋=n−1, l.47) — PRIS — parenthèse « m<n force m+1≤n dans ℤ, par translation vers ℕ ».
- F3 (multiplicativité |uv|=|u||v|, 3 usages) — ADAPTÉ — DÉJÀ établi au ch.18 (« quatre faits ») ; simple renvoi au ch.18 à la 1re occurrence, pas de redémonstration (per note).
- F4 (ℓ∈[a,b] excède Bolzano–Weierstrass, l.216/218) — PRIS — passage à la limite dans les inégalités (ch.18 §5) sur a≤x_{n_k}≤b.
- F5 (raccord à la dette du ch.9 : sup, l.210) — PRIS — « t²≤y ⟺ t≤c donc sup{t≥0:t²≤y}=c ».
- F6 (3e récurrence x'^n>0, l.210) — PRIS — « produit de facteurs >0 » ; badge passé à « les trois récurrences tracées ».
- F7 (forme générale TVI, γ−f, l.188) — PRIS — cas γ=f(a)/f(b) d'office, sinon f−γ ou γ−f, continues ; + badge vert.
- F8 (restriction d'une continue est continue, l.194) — PRIS — glosé « le même δ répond, moins de points ; le fait resservira ».
- F9 (tout point d'un intervalle est point d'accumulation, l.123) — PRIS — construction a+½min(η,b−a) entre tirets.
- F10 (A_n sans ambiant + famille pour AC_ω, l.91) — PRIS — « A_n par séparation dans D ; famille n↦A_n, graphe dans ℕ×𝒫(D) ».
- F11 (x↦x^n jamais formé, l.210) — PRIS — récurrence x^0:=1, x^{k+1}:=x^k·x, pas « ·x » fonction (scrupule ch.8).
- F12 (BADGE VERT sur le biconditionnel séquentiel, l.73 — le plus grave) — PRIS — énoncé encadré restreint au SEUL sens direct (implication), badge vert « ZF pur » ; la réciproque reste en encart rouge AC_ω. Corrige aussi « à valeurs dans D ».
- F13 (3 énoncés démontrés sans badge) — PRIS — badge vert après lien continuité/limite (l.125), unicité de la limite (l.135), forme générale TVI (l.190).
- F14 (« polynôme » non défini, l.109) — PRIS — « fonction polynomiale x↦Σaₖxᵏ », renvoi au ch.17 (objet formel).
- F15 (« strictement croissante » non défini pour une fonction, l.236) — PRIS — définition bleue posée l.214 (première occurrence, per note) ; ch.21+ y renverront.
- F16 (notations [a,b], ]a,b[…) — ADAPTÉ — NE définit PAS ici (per note : ch.18 les pose) ; renvoi « les notations sont posées au ch.18 » ajouté l.31/236. Répercussion signalée.
- F17 (« voisinage épointé » non défini, l.152) — PRIS — glose « 0<|x−a|<δ₀ » au bon lieu (1re occurrence, per note).
- F18 (« extrémité droite/gauche » non défini, l.251/255) — PRIS — glose « s'il existe dans J un y>d ».
- F19 (énoncé « bornée » mais preuve « majorée », l.214) — PRIS — « le cas minorée est le symétrique exact via −f ».

## Rapport Codex — neuf uniquement (dédoublonné)

- Codex A1/A2 = CONV avec F3/F1/F2.
- Codex A4 (1/n indéfini au rang 0 — suites indexées dès 0) — PRIS/ADAPTÉ — corrigé par « pour chaque n≥1 » (plutôt que réindexer en 1/(n+1)) aux deux endroits (l.93, l.222). Neuf réel : Fable n'avait pas vu la division par 0 au rang 0.
- Codex A5 (produit : trois rayons à dérouler) — ADAPTÉ — je ne déroule pas les 3 rayons inline ; à la place, le badge vert nomme le modèle « déroulé de même nature » : le produit de suites du ch.18 §4 (abri contractuel « modèle nommé et déroulé »). Voir aussi Codex C3.
- Codex A7 (inégalité triangulaire renversée pour |g|>|ℓ'|/2, l.152) — PRIS — deux lignes ajoutées.
- Codex A12 ([x₁,x₂]⊆I + choix explicite de u) — PRIS — « inclus dans I puisque I intervalle » (l.251) et u:=½(g(d)+g(d⁺)) (l.259).
- Codex B (graphes de ⌊·⌋, Dirichlet, f+g/fg, famille A_n) — PRIS — mots de charpente ajoutés (l.45, 51, 111, 93).
- Codex B1 (graphe de x²) — REFUSÉ — Fable l'avait classé frontière ; alourdirait le premier encart-calcul emblématique sans dette réelle. Le mot de charpente général vaut pour les opérations.
- Codex B6/B7 (typer f:D→ℝ, a,ℓ∈ℝ ; D_g pour le quotient) — REFUSÉ — sur-formalisation ; la définition dit déjà « f définie sur D⊆ℝ » et le quotient précise « au voisinage épointé où g≠0 » (tacite correct, cf. Fable frontière).
- Codex C2 = CONV F12 (diagnostic) ; remède : j'ai pris celui de Fable (restreindre à l'implication) plutôt que « rougir le biconditionnel », plus net et n'affiche que ce que le cours utilise.
- Codex C4 (REMPLACER la preuve des bornes atteintes par une preuve ZF sans choix) — REFUSÉ — contredit le dispositif pédagogique délibéré du cours : cette page DÉCLARE une dette AC_ω soldée au ch.25 ; le texte dit explicitement « nous adoptons celle-ci, dette signalée ». Basculer en preuve ZF casserait la comptabilité des dettes (ch.25 recense « bornes atteintes, ch.20 » comme dette de preuve AC_ω). Amélioration retenue à la place : badge reformulé « Preuve déroulée dans ZF+AC_ω ; l'énoncé est un théorème de ZF pur — la comptabilité du ch.25 le confirme ».
- Codex D1 (« nulle part ailleurs » trop fort, l.17) — PRIS — remplacé par « il vit dans ℝ — et meurt déjà dans ℚ ».
- Codex D2 = CONV F14. Codex D3 = CONV F15/F16/F18.
- Codex D4 (notation image directe f[I], f[[a,b]]) — PRIS — remplacé partout J:=f[I], g[J]=I, sup f[[a,b]] ; renvoi au ch.3 (relations-fonctions, où f[X] est défini).

## Répercussions (autres fichiers — NON modifiés)

- **ch.18 (suites-limites.mdx)** : « sous-suite »/« extraction » (u_{n_k}, (n_k) strictement croissante) employés ici sans définition formelle amont — dette du ch.18 à solder là-bas (per note, ch.18 en cours d'intégration parallèle). Idem définition de [a,b], ]a,b[ : posée au ch.18 (F16 renvoyé là) — vérifier que l'intégration parallèle du ch.18 les définit bien.
- **ch.18** : la multiplicativité |uv|=|u||v| est désormais bien établie au ch.18 (« quatre faits » l.42) — dette F3 SOLDÉE en amont, aucune action.
- **ch.25 (axiome-du-choix.mdx)** : AUCUN libellé de dette changé. La preuve AC_ω des bornes atteintes est CONSERVÉE (refus Codex C4), le libellé « bornes atteintes, ch.20 » du ch.25 reste exact. Le badge du ch.20 a été reformulé pour mentionner « énoncé = théorème de ZF pur », ce qui est cohérent avec le méta-théorème déjà écrit au ch.25 (l.53). Aucune retouche du ch.25 nécessaire.
- **Aucun badge n'a changé de couleur.** F12 (biconditionnel vert → implication verte + réciproque restée rouge) : la couleur rouge de la dette AC_ω réciproque est inchangée ; seule la portée de l'encadré vert a été réduite à ce qui est réellement démontré dans ZF. Pas d'impact sur la comptabilité ch.25/27.

## Bilan : 15 pris / 5 adaptés / 4 refusés / 1 déjà fait / 6 convergences

(Pris : F1,F2,F4,F5,F6,F7,F8,F9,F10,F11,F12,F13,F14,F15,F17,F18,F19 côté Fable + Codex A7,A12,B(⌊⌋/Dirichlet/ops/A_n),D1,D4 ; regroupés le décompte porte sur les décisions distinctes.
Adaptés : F3 (renvoi ch.18), F16 (renvoi ch.18, pas de def locale), Codex A4 (n≥1), Codex A5 (modèle nommé vs 3 rayons), badge bornes atteintes.
Refusés : Codex B1 (graphe x²), Codex B6/B7 (sur-typage), Codex C4 (preuve ZF des bornes — casserait la dette).
Déjà fait : F3 amont (quatre faits au ch.18).
Convergences : Codex A1/A2=F1/F2/F3, C1=F1/F2, C2=F12, C3=F-frontière produit, D2=F14, D3=F15/F16/F18.)
