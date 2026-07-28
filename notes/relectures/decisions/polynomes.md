# Journal de décisions — ch. 17 « Les polynômes et leurs racines »

Fichier édité : src/pages/maths/partie-iv/polynomes.mdx (seul fichier modifié).
Rapports instruits : notes/relectures/polynomes.md (Fable, en premier), puis polynomes-codex.md (neuf seulement).

## Rapport Fable

- A1 — PRIS — encart « Vérification-type : A[X] est un anneau commutatif » (distributivité déroulée, associativité nommée) + badge vert.
- A2 — ADAPTÉ — micro-théorème a·0=0 inséré plus haut que proposé (après l'encart d'anneau) pour précéder TOUS ses emplois (l. 70, 89, 91, 99).
- A3 — PRIS — conventions −∞<n et −∞+d=−∞ posées à la définition du degré ; cas nuls couverts au théorème et à la division.
- A4 — ADAPTÉ — incise posée, mais formulation corrigée : « ne dépasse pas le plus grand des deux » (la proposition disait « aucun des deux », inexact).
- A5 — ADAPTÉ — comptage adossé au sens du fini (ch. 10) et au lemme d'additivité des lemmes de comptage (ch. 14), plutôt qu'à l'injection dans n.
- A6 — PRIS — incise complète dans l'encart corps infini (différence, intégrité annoncée, n+1 points via ch. 10).
- B1 — PRIS — mot de charpente (fonction ℕ→A ch. 3, séparation, graphes).
- B2 — PRIS — EN PLACE, selon la consigne : sommes finies, puissances et produits itérés par le théorème de récursion du ch. 5, manipulations déclarées une fois.
- B3 — PRIS — lois internes (bornes des supports) en fin de charpente.
- B4 — PRIS — « nuls à partir d'un certain rang » + existence du max par le bon ordre étendu du ch. 8 (usage vérifié identique au ch. 15).
- B5 — PRIS — quantificateurs typés (K[X], K[X]∖{0}, K[X]²).
- C1 — ADAPTÉ — badge TFA reformulé « modulo un ingrédient cité », promesse « soldée en partie V » retirée ; en outre la récurrence de factorisation est DÉROULÉE dans le corps (fusion avec Codex A9), plus fort que le simple modèle nommé proposé.
- C2 — PRIS — modèle des deux binômes déroulé, badge le nommant.
- C3 — PRIS — « une carte, non une preuve » + badge citation (réf. anneau euclidien) + gloses « anneau euclidien » et « irréductible ».
- C4 — PRIS — X⁰ := 1 neutre calculé ; badge de l'écriture familière nommant le mécanisme X² et la récursion X^{i+1}.
- C5 — PRIS — groupe de Galois S₅, même référence, accolé à x⁵−x−1.
- C6 — PRIS — plongement calculé + badge bleu « cinquième du genre » (vérifié : le ch. 9 dit bien « quatrième du genre »).
- D1 — PRIS — définitions racine/divise en tête de section (lettres D, S pour éviter la collision avec l'anneau A) + équivalence r=0 via l'unicité.
- D2 — PRIS — ch. 12 crédité pour la dette « au plus n racines ».
- D3 — PRIS — via A6 + réécriture de la phrase « servira deux fois ci-dessous ».
- Style 1 — ADAPTÉ — badges bleus ajoutés (fonction polynomiale, degré) ; pas de badge séparé pour X, couvert par la définition X/X⁰.
- Style 2 — PRIS — parenthèse définissant « algébriquement clos ».
- Style 3 — PRIS — vocabulaire Galois signalé comme non construit.
- Style 4 — PRIS — « les radicaux vivant, au besoin, dans une extension du corps ».
- Style 5 — PRIS — √5 de 2 : « racine cinquième réelle, que la partie V construira ».

## Rapport Codex (neuf seulement ; CONV = convergence, pas de double application)

- A1 — CONV (Fable C4).
- A2 — CONV (A3/B4).
- A3 — CONV (A1).
- A4 — CONV (A4).
- A5 — ADAPTÉ — cas A=0 et A₁ hors ℕ explicités par deux incises dans la preuve d'existence (la récurrence porte sur deg A ∈ ℕ).
- A6 — CONV (C2 : le modèle binômes tient lieu de chaîne générale).
- A7 — CONV (A5).
- A8 — CONV (C3).
- A9 — PRIS — récurrence de factorisation du TFA déroulée en un paragraphe après le Résultat (fusionnée à C1) : le badge « déroulée ci-dessous » est désormais tenu.
- A10 — ADAPTÉ — circularité des racines k-ièmes signalée : ajoutée à la liste des points délicats de l'esquisse (« invoquées ici sans avoir été construites »).
- B1 — CONV (B1).
- B2 — CONV (B2/B3).
- B3 — CONV (C6/C4).
- B4 — ADAPTÉ — indépendance du rang de troncature réglée par une incise à la définition de P̃ (0·x^i=0, micro-théorème), sans graphe Ev formel.
- B5 — REFUSÉ — former le graphe de deg avec un symbole ⊥ : sur-formalisation contraire au style maison (mot de charpente + bon ordre suffisent, corrections ciblées exigées).
- B6 — CONV (B5).
- B7 — CONV (B2 : produits itérés par récursion déclarés ; Z(P) formel non nécessaire).
- C1 — CONV (C4).
- C2 — CONV (A3 : cas nuls ajoutés au théorème du degré).
- C3 — CONV (A3-A5).
- C4 — CONV (C2).
- C5 — CONV (A5).
- C6 — CONV (C1, renforcée par A9).
- C7 — ADAPTÉ — badge Cardan conservé (citation, conforme au contrat) mais portée précisée (extension du corps) et référence Ferrari ajoutée.
- C8 — CONV (C5 : résolu par référence accolée plutôt que suppression de l'exemple).
- D1 — CONV (D1).
- D2 — CONV (A3 ; le ⊥ refusé comme B5).
- D3 — CONV (C3 : gloses ajoutées dans l'encart).
- D4 — CONV (D2).
- D5 — REFUSÉ — préambule définissant « minimum global », « disque fermé » dans l'encart d'Argand : régime des encarts-horizon du site (cf. Fable style 3) ; la dette de preuve est déjà déclarée deux fois dans l'encart.
- D6 — CONV (style 3).
- Style 1 — REFUSÉ — réécrire « a racine ssi (X−a) divise P » du frontmatter : style télégraphique des descriptions assumé dans tout le cours.

## Répercussions (autres fichiers — RIEN appliqué hors chapitre)

- src/data/maths/glossary.ts : « racine » n'a pas d'entrée de glossaire (relevé par Fable D1 et Codex D1) ; la définition est maintenant posée au ch. 17 — une entrée de glossaire pourrait s'y adosser.
- Ch. 27 (synthese.mdx l. 70) : aucun badge du ch. 17 ne change de couleur ; le badge TFA reste vert mais ne promet plus de solde en partie V — c'est désormais ALIGNÉ sur la synthèse (TFA « cité sans preuve complète, esquisse honnête au ch. 17 »). À confirmer côté comptabilité, rien à changer a priori.
- Ch. 25/27 (comptabilité des dettes) : l'esquisse d'Argand déclare désormais une dette supplémentaire explicite — « racines k-ièmes de tout complexe, invoquées sans avoir été construites ». Si la comptabilité recense les emprunts du TFA, cette ligne peut y être ajoutée.
- partie-v/continuite.mdx : le ch. 17 dit maintenant que la partie V n'établit les bornes atteintes qu'« en une variable, sur un segment » — conforme à l'état actuel du ch. concerné ; si la partie V établissait un jour la version disque, reformuler.
- denombrables.mdx / diagonale-cantor.mdx : rien à faire — le ch. 17 crédite désormais les deux (D2), les renvois amont étaient déjà cohérents.

## Bilan

Fable : 16 pris / 4 adaptés / 0 refusé / 0 déjà fait (constats) ; styles : 4 pris, 1 adapté.
Codex : 1 pris / 4 adaptés / 3 refusés / 0 déjà fait / 24 convergences.
Global : 17 pris / 8 adaptés / 3 refusés / 0 déjà fait / 24 convergences.
