# Journal de décisions — ch. 15 arithmetique.mdx

## Rapport Fable (notes/relectures/arithmetique.md)

- A1 — ADAPTÉ — fonction reste + suite par récursion insérées dans « Terminaison », version condensée, « très exactement » supprimé.
- A2 — PRIS — réciproque de « premiers entre eux » démontrée (linéarité + borne), badge vert ajouté.
- A3 — PRIS — fourchette 1 < e < p justifiée au lemme préalable ; écho au TFA (« comme au lemme préalable »).
- A4 — PRIS — cas b ≤ 0 exclu par la règle des signes dans l'existence du TFA.
- A5 — PRIS — « régularité de l'addition » remplacée par l'opposé de bq (outil du ch. 6).
- A6 (frontière) — PRIS — liste non vide : 2 a un diviseur premier par le lemme préalable.
- A7 (frontière) — PRIS — identification ℕ ⊆ ℤ du ch. 6 citée au premier service.
- B1 — PRIS — E réécrit en séparation dans ℕ ; moule déclaré une fois pour tout le chapitre.
- B2 — PRIS — mot de charpente avant l'encart d'Euclide (listes finies, récursion à rang du ch. 5, deux faits), Prereq partie III (equipotence) ; en place, pas de section nouvelle.
- B3 — PRIS — exponentiation définie en une ligne (p⁰ := 1, p^{α+1} := p^α·p) dans la remarque puissances.
- B4 (frontière) — REFUSÉ — usage ponctuel de |z|, graphe non requis (l'auto-contrôle Fable le dit lui-même).
- C1 — PRIS — cinq badges bleus (valeur absolue, divisibilité, pgcd, premiers entre eux, premier) + phrase de définition du pgcd avec développement de l'acronyme.
- C2 — PRIS — badge vert de facture ajouté après l'encart de l'algorithme.
- C3 — PRIS — réciproque de la caractérisation déroulée dans le badge du lemme d'Euclide (option forte, pas l'adoucissement).
- C4 (frontière) — PRIS — « paquet ordre × multiplication du chapitre 6 » ajouté à la facture du badge l. 61.
- C5 (frontière) — PRIS — encart retitré « la démonstration », récurrences explicites, badge TFA mis à jour (fusion avec Codex 6/25).
- D1 — PRIS — « quatre fois » (titre + corps + quatrième item + quatre portes), « quatrième service » au lemme préalable.
- D2 — PRIS — « Le joyau de ce chapitre » remplace « La démonstration qui clôt ce chapitre ».
- D3 — PRIS — ℕ* glosé à la première occurrence (modèle du ℤ* du ch. 7), sans badge séparé.
- D4 — PRIS — unicité du plus grand élément (antisymétrie) légitimant la notation pgcd.
- D5 — PRIS — remarque « lemme de Gauss » ajoutée après l'encart (option remarque, la description reste vraie).
- D6 — PRIS — Resultat TFA énoncé en produit simple ; forme en puissances reléguée en remarque avec regroupement.
- D7 — PRIS — parenthèse d'honnêteté sous le TNP (π, ln, ∼, renvois partie III / partie V), fusionnée avec Codex 30.
- D8 — DÉJÀ FAIT — glossaire corrigé en amont (vérifié : « Pour a ∈ ℤ et b > 0 »).
- D9 (frontière) — PRIS — « dans toute sa force » (l. 19) et badge « l'idée est celle d'Euclide » (l. 159).
- D10 (frontière) — REFUSÉ ici — solde de la promesse « forme irréductible » du ch. 7 à vérifier en aval → Répercussions.
- Style 1 (règle des signes re-démontrée) — REFUSÉ — re-dérivation autonome défendable, au choix de l'auteur.
- Style 2 (glose ∤) — PRIS — « $p$ ne divise pas $a$ » à la première occurrence.
- Style 3 (Théorème vs Identité de Bézout) — REFUSÉ — usage courant des deux ; harmonisation éventuelle → Répercussions (glossaire).
- Style 4 (imports inutilisés) — REFUSÉ — sans effet, cohérent avec le reste du cours.

## Rapport Codex (notes/relectures/arithmetique-codex.md)

- 1 — PRIS — borne des diviseurs : k ≠ 0 par intégrité, m := |k|, deux cas déroulés (neuf par rapport à C4).
- 2 — ADAPTÉ — hypothèse b ≠ 0 ajoutée au lemme (paires admissibles) ; normalisation des signes REFUSÉE : l'algorithme du chapitre opère avec b ∈ ℕ, cadre déjà licite.
- 3 — CONV (A2).
- 4 — CONV (B2) — produits partiels P₀ := 1, P_{i+1} := P_i·p_{i+1} repris dans la charpente.
- 5 — PRIS — énoncé « n < 2 ou produit de premiers » pour la récurrence forte + positivité du cofacteur (fusion A4).
- 6 — PRIS — extension du lemme d'Euclide par récurrence sur s + argument d'épuisement des listes (fusion C5).
- 7 — REFUSÉ — graphe de la valeur absolue non requis pour un usage ponctuel (= Fable B4, auto-contrôlé).
- 8 — REFUSÉ — la divisibilité n'est manipulée que comme prédicat, jamais comme objet ; la relation-ensemble n'est pas nécessaire.
- 9 — CONV (B1).
- 10 — ADAPTÉ — ensemble des diviseurs communs couvert par le moule B1, unicité par D4 ; graphe de la fonction pgcd REFUSÉ (usage ponctuel).
- 11 — CONV (A1) — fonction reste + récursion.
- 12 — CONV (B1) — moule déclaré une fois.
- 13 — CONV (B1 + B2).
- 14 — ADAPTÉ — π non formée comme fonction : la parenthèse d'honnêteté (D7) assume que la langue du TNP vit en aval.
- 15–19 — CONV (C1) — badges bleus posés.
- 20 — REFUSÉ — pas de badge bleu pour π : énoncé cité pour le paysage, traité par la parenthèse D7.
- 21 — CONV (C4 + Codex 1) — badge exact après complément.
- 22 — ADAPTÉ — le badge garde « caractérise » mais la réciproque est désormais démontrée (option Fable C3, plus forte que l'adoucissement Codex).
- 23 — PRIS — badge « Démonstration déroulée intégralement ci-dessus — l'idée est celle d'Euclide ».
- 24 — CONV (A4/Codex 5) — soldé par la correction de l'existence.
- 25 — PRIS — encart retitré « la démonstration », contenu complété (avec 6).
- 26 — CONV (D3) — glose sans badge.
- 27 — CONV (B2) — définition des produits finis dans la charpente.
- 28 — PRIS — forme en puissances : p_i distincts, α_i ≥ 1, regroupement explicités dans la remarque (fusion D6/B3).
- 29 — CONV (D1) — version Fable retenue (« quatre fois » plutôt que « trois premiers services »).
- 30 — CONV (D7) — définitions de lecture (π, ln, ∼) intégrées à la parenthèse.
- Style l.19 — CONV (D9) — « dans toute sa force ».
- Style l.41 (« produit de positifs ») — REFUSÉ — en français « positif » = ≥ 0 ; cohérent avec la règle des signes énoncée juste au-dessus.
- Style l.125 (\ parasite) — PRIS — espacement KaTeX supprimé.

## Répercussions

- notes/reste-a-faire.md ou relecture d'un chapitre aval (anneaux-corps, polynômes ou congruences) : vérifier que la promesse « forme irréductible » du ch. 7 (rationnels l. 185/201) est soldée quelque part en partie IV ; sinon revenir ici — le lemme de Gauss désormais énoncé dans ce chapitre rend le solde facile (D10).
- src/data/maths/glossary.ts : « Identité de Bézout » vs « Théorème de Bézout » (page) — harmonisation éventuelle, non bloquante (style 3).
- Ch. 25/27 (comptabilité) : aucun badge n'a changé de couleur ; ajouts nets = 6 badges bleus (définitions) et 4 badges verts (algorithme, équivalence premiers entre eux, lemme de Gauss, produits finis). L'énoncé du Resultat TFA passe de la forme en puissances à la forme en produit simple (toujours vert), la forme en puissances restant en remarque bleue + regroupement.
- La description frontmatter (« lemme d'Euclide/Gauss ») est désormais exactement couverte par le corps (Gauss ajouté).

## Bilan : 21 pris / 6 adaptés / 8 refusés / 1 déjà fait / 14 convergences
