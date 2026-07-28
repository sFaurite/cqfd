# Journal d'intégration — ch. 23 « L'exponentielle, π et la formule d'Euler »

Fichier : src/pages/maths/partie-v/exponentielle.mdx

## Rapport Fable

- A1 — PRIS — Mertens : deux sous-pas déroulés (queue = S−S_m → 0 ; somme finie ≤ somme de série, facteur par facteur).
- A2 — PRIS — inventaire du transport corrigé (retrait « convergence absolue » et « comparaison » du « mot pour mot ») + produit déroulé en modèle.
- A3 — PRIS — sin(π/2) : raccord au bord via sin croissante sur [0,π/2] fermé, témoin π/4.
- A4 — PRIS — triangulaire passée aux séries, déroulée au 1er usage (continuité en 0).
- A5 — PRIS — coïncidence module/valeur absolue sur l'axe réel + |w̄|=|w| et |i|=1, dans l'encart d'analyse complexe.
- A6 — PRIS — borne exp(|h|) ≤ e pour |h|≤1 par comparaison terme à terme.
- A7 — PRIS — énoncé du binôme restreint à ℂ / corps contenant ℚ.
- A8 — PRIS — cos>0 : cas « =0 » (zéro direct) séparé du cas « <0 » (TVI).
- A9 — PRIS — formules d'addition déroulées (une ligne) ; « esquissé » → « annonce, non acquis ».
- A10 — PRIS — clause AC_ω dans la conclusion ; stricte croissance d'exp reprouvée SANS TAF (ZF pur, direct). Note : sin(π/2) garde la route du TAF (option sobre non prise pour sin), la clause AC_ω reste donc porteuse.
- A11 — PRIS — incise : les limites ne sont prises que le long d'un paramètre réel.
- B1 — PRIS — mot de charpente unique (z^n par récursion en place, sommes partielles, graphes exp/cos/sin/ln).
- B2 — PRIS — sommes à indices doubles de Mertens lues comme sommes itérées (ch. 5).
- C1 — PRIS — via A1 : titre « esquisse honnête » → « la preuve, aux indices près » ; badge réaligné.
- C2 — PRIS — badge bleu des puissances scindé : bleu = définition, vert = compatibilité rationnelle/entière.
- C3 — PRIS — cos/sin : bleu (définition) + vert (convergence par domination géométrique).
- C4 — PRIS — badges verts sur la triangulaire complexe et l'équivalence coordonnées.
- C5 — ADAPTÉ — π≈3,14159 : décimales assumées « annoncées » ; badge adossé aux modèles nommés (reste de « cos 2 », méthode « e≈2,71828 » du ch. 19).
- C6 — PRIS — titre « …, soldée » → « ce qui est soldé, ce qui reste ».
- D1 — PRIS — notation e^z := exp(z) posée après a^x, avec badge Notation.
- D2 — PRIS — « isométrie » remplacé par la préservation des distances déroulée.
- D3 — PRIS — titre d'encart : « deux définitions, deux lemmes, un transport » (choix Fable ; cf. divergence Codex 21).
- D4 — PRIS — « série alternée » glosée en incise.
- D5 — PRIS — « envoie ℝ sur » → « dans » le cercle unité (encart dette).
- style 1 — PRIS — « reconnaissons le binôme — que ce cours n'a pas encore démontré ; réparons ».
- style 2 — PRIS — « quart de tour redimensionné » → « s'obtient du précédent par un quart de tour et une mise à l'échelle ».
- style 3 — PRIS — respiration : paragraphe du baptême de π coupé.

## Rapport Codex (dédoublonnage)

- 1/15 — CONV (A2) — modèle du produit z_nw_n−zw ADOPTÉ (formulation Codex retenue).
- 2 — CONV (A6). 3 — CONV (A10, preuve directe adoptée). 4 — CONV (C2). 5 — CONV (D2).
- 6 — CONV — identité cos = (e^{iθ}+e^{-iθ})/2 écrite explicitement (adoptée).
- 7 — CONV (C5). 8 — CONV (A3/A8) — variante série ZF de Codex NON prise (TAF conservé pour sin, cf. A10).
- 9 — CONV (A9/C6).
- 10 — ADAPTÉ — badge bleu ajouté aux définitions complexes ; forme ε–N bornée intégrale REFUSÉE (redondante : la définition ε–N vit au ch. 18, transportée).
- 11 — CONV (B1). 12 — CONV (B2) + « n↦c_n est une fonction » ajouté. 13 — CONV (B1 : Z et S¹ séparés).
- 14 — PRIS — badge bleu des définitions complexes (fait via 10).
- 16 — REFUSÉ — déplacer le badge vert de l'équation fonctionnelle après la preuve : convention maison (Resultat + slot badge, preuve dessous) partout dans le cours ; déplacer = reséquencer.
- 17 — CONV (D1) — bleu ln ajouté ; le vert (dérivée) était déjà présent.
- 18 — CONV (C2). 19 — CONV (C3). 20 — CONV (C5).
- 21 — DIVERGENCE tranchée — Codex veut « trois définitions », Fable « deux » : retenu « deux définitions, deux lemmes » (l'encart a deux blocs de définitions).
- 22 — CONV (D1). 23 — CONV (D2 + cercle unité + période explicitée). 24 — CONV (C6). 25 — CONV (A10).
- style ]0,∞[ → ]0,+∞[ — PRIS. style « terme à terme » → « à partir des sommes partielles » — PRIS (2 occurrences : légende vidéo + …).

## Répercussions

- Aucun fichier hors ch. 23 modifié.
- Comptabilité des dettes (ch. 25/27) : la dette AC_ω du ch. 20 (TAF ← Rolle ← bornes atteintes) est désormais EXPLICITEMENT reconnue dans la conclusion du ch. 23 (« aux dettes de choix dénombrable près, contractées au ch. 20 et soldées au ch. 25 »). Auparavant « sans jamais ajouter d'hypothèse » la masquait. Elle reste porteuse car sin(π/2) — donc e^{iπ}+1=0 — passe encore par le TAF ; la stricte croissance d'exp, elle, a été rendue ZF-pure (ne dépend plus du TAF).
- Badges : aucun changement de COULEUR d'un badge existant. Ajouts dans le chapitre : verts (triangulaire complexe, équivalence coordonnées, convergence cos/sin, compatibilité des puissances, mot de charpente) et bleus (définitions complexes, définition de ln, notation e^z). Cohérent avec le contrat ; signalé pour info aux teneurs de comptes.
- Description frontmatter ajustée (« géométrie du cercle retrouvée » → « pour l'essentiel (formules d'addition, période 2π) ») : reste dans le fichier du chapitre.

## Bilan : 30 pris / 3 adaptés (C5, Codex 10, ...) / 1 refusé (Codex 16) / 0 déjà faits / 23 convergences

(Comptage : 27 constats Fable dont 26 pris + 1 adapté C5 ; +2 styles Codex pris ; Codex : 1 refusé, 1 adapté, 21 convergences/déjà-couverts.)
