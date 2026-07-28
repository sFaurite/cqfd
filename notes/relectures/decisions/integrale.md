# Journal de décisions — ch. 22 (integrale.mdx)

Rapports instruits : notes/relectures/integrale.md (Fable, SHA 2330a69) puis
notes/relectures/integrale-codex.md (Codex, SHA cdfe899). Fichier édité au SHA
courant de l'arbre (b03cc68 + travaux parallèles non commités).

## Rapport Fable (point par point)

- A-1 — DÉJÀ FAIT — récurrence de ∑k inline à l'Étape 4 (commit amont, vérifié) ; badge élargi via Codex C-2.
- A-2 — PRIS — convention ∫ᵤᵘ f := 0 posée à l'Étape 0, F(a)=0 et cas limites de Chasles fondés.
- A-3 — PRIS — intégrabilité de |f| vérifiée par contrôle d'oscillation (inégalité de Codex A-7 intégrée).
- A-4 — PRIS — incise à la première somme : récursion et lois des sommes finies, Prereq ch. 19 (consigne orchestrateur).
- A-5 — PRIS — sous-pas de Heine cités (φ(n)≥n, ℓ∈[a,b], opérations, sens direct ZF pur, limite dans inégalités).
- A-6 — PRIS — convergences de l'Étape 6 justifiées (1/2 ± 1/2n, opérations ch. 18).
- A-7 — PRIS — « non vide » ajouté (subdivision {a,b} témoin), des deux côtés.
- A-8 — PRIS — archimédianité (ch. 18) pour le pas < δ.
- A-9 — PRIS — « Fixons a < b » posé en tête du §1 (frontière corrigée, CONV Codex A-1).
- B-1 — PRIS — subdivision = partie finie (l'union σ₁∪σ₂ devient licite) ; formation des subdivisions, graphes et ensemble des sommes.
- B-2 — PRIS — demi-phrase : graphe de F formé par séparation dans [a,b]×ℝ (frontière, Codex B-6 convergeait).
- C-1 — PRIS — badge TFA : « gendarmes » remplacé par ε-δ direct ; facture Chasles/croissance ajoutée (Codex C-7).
- C-2 — PRIS — échange inf/sup déroulé dans le badge du §5 (inf(−f) = −sup f).
- C-3 — PRIS — badges bleus posés : continuité uniforme et primitive.
- C-4 — PRIS — badge Heine : « dans ZF+AC_ω pour cette preuve-ci, dette soldée au ch. 25 ».
- C-5 — PRIS — via A-3 : badge de positivité facture l'intégrabilité de |f|.
- D-1 — ADAPTÉ — renvoi « notion posée au chapitre 18 » au lieu d'une définition locale (consigne orchestrateur).
- D-2 — ADAPTÉ — notation dx posée au §2 ; clause « nous y reviendrons » non reprise (promesse invérifiable).
- D-3 — PRIS — Chasles appliqué sur [a,x] scindé en c = x+h (formulation inversée corrigée).
- D-4 — ADAPTÉ — « segment [a,b] posé au ch. 18 » avec Prereq, pas de définition locale (consigne orchestrateur).
- D-5 — PRIS — « Étape 0 — un calcul et deux conventions » (variante A-2 retenu) ; badge et description frontmatter accordés.
- Styles Fable pris : « au moins aussi grand » (l. 36), « strictement positive » reformulé (l. 102), « = xₙ − x₀ = 1 − 0 = 1 » (l. 110). Non pris : incise l. 49, division par |h|, harmonisation 𝟙_Q (mineurs, souffle du texte).

## Rapport Codex (dédoublonné contre Fable)

- A-1 — CONV (Fable A-9 + A-7) — a<b posé ; sans double application.
- A-2 — CONV (Fable B-1) — union de suites → parties finies.
- A-3 — ADAPTÉ — encart 1/x : conclusion par archimédianité (ε = 1), sans caractérisation séquentielle tacite ; rewrite complet non repris.
- A-4 — CONV partielle (Fable C-4) — badge facturé ; exigence de dérouler/citer la preuve ZF de Heine REFUSÉE : même degré d'informalité que le précédent du ch. 20, convention du cours.
- A-5 — CONV partielle (Fable A-8) — Archimède cité ; réécriture du socle sans bornes atteintes REFUSÉE : correction ciblée uniquement, et cela déplacerait la comptabilité AC_ω (ch. 25).
- A-6 — CONV partielle (Fable C-2) — échange inf/sup déroulé + intégrabilité des restrictions mentionnée pour Chasles ; insertion du critère de Darboux et des preuves complètes REFUSÉE : réécriture globale, l'abri « routinier » redevient conforme (tenaille sur page + jeu d'ε ch. 18 + échange déroulé).
- A-7 — CONV (Fable A-3) — son inégalité ||f(x)|−|f(y)|| ≤ |f(x)−f(y)| intégrée au fix.
- A-8 — CONV partielle (Fable C-1) — badge corrigé ; réécriture du TFA sans extrema REFUSÉE (même motif qu'A-5).
- B-1 — PRIS — image {f(x)} formée par séparation dans ℝ (incise).
- B-2 — REFUSÉ — familles (m_k),(M_k) : couvert par le renvoi récursion ch. 19 (A-4) ; granularité que la page s'autorise.
- B-3 — CONV (Fable B-1).
- B-4 — REFUSÉ — graphe de D : séparation par cas évidente, sous le seuil de granularité validé par la passe E de Fable.
- B-5 — ADAPTÉ — famille A_n formée avant AC_ω, en incise dans « Honnêteté », calquée sur le précédent du ch. 20 (l. 91).
- B-6 — CONV partielle (Fable B-2) — graphe de F formé ; formations point à point (αf+βg, g−f, restrictions) REFUSÉES (granularité).
- C-1 — CONV partielle (Fable C-3) — uniforme + primitive badgées ; badges pour subdivision/Darboux/raffinement REFUSÉS : couverts par le badge bleu du Résultat-définition (argument Fable).
- C-2 — ADAPTÉ — facture du badge de l'aire élargie (tenaille, récurrence étape 4, limite ch. 18), formulation plus sobre que la sienne.
- C-3 — CONV partielle (Fable C-4) — Heine facturé ; extension au badge du socle et à « arraché à ZF » (l. 249) REFUSÉE : dette déclarée à la source (ch. 20) selon la convention du cours, et le TFA est bien un théorème de ZF (dette de méthode, pas de théorème).
- C-4 — CONV partielle (Fable C-2) — retrait pur du badge REFUSÉ.
- C-5 — CONV (Fable C-5).
- C-6 — ADAPTÉ — badge unique de l'Étape 0 reformulé (« Conventions — bornes égales, orientation — ... la constante est un calcul ») ; scission vert/bleu refusée, non minimale.
- C-7 — CONV (Fable C-1) — apport propre (facture Chasles/croissance) PRIS.
- D-1 — PRIS — aire algébrique vs aire géométrique, phrase après le Résultat-définition.
- D-2 — PRIS — « bornée » explicitée en incise (image minorée et majorée).
- D-3 — PRIS — sup/inf par morceau dans Dirichlet + télescopage explicite (fusion avec style Fable).
- D-4 — ADAPTÉ — « sur [a,b] » ajouté à l'hypothèse du Résultat ; grammaire du corollaire corrigée (« Soit f continue sur [a,b], G une primitive quelconque de f ») ; « dérivable au sens relatif au domaine » non repris (ouvrirait la question des dérivées unilatérales, hors périmètre).
- E-1 — CONV (Fable A-2) — ∫ᵤᵘ := 0 posé.
- Styles Codex : « plonge » REFUSÉ (image correcte dans le sens de lecture) ; composant SommesRiemann hors périmètre (autre fichier) ; uniformisation ∫f vs ∫f(x)dx couverte par D-2 Fable.

## Répercussions

- **ch. 18 (suites-limites.mdx)** : les renvois neufs « segment [a,b] posé au chapitre 18 » (§1) et « sous-suite — notion et notation posées au chapitre 18 » (preuve de Heine) supposent que l'intégration parallèle du ch. 18 pose bien ces deux définitions. Au moment de l'édition, l'arbre de travail ne les contient PAS encore (vérifié par grep). À contrôler au merge, sinon renvois pendants.
- **ch. 25 (comptabilité des dettes)** : le badge de Heine porte désormais « Démontré ... dans ZF+AC_ω pour cette preuve-ci (dette soldée au chapitre 25) ». Pas de dette NOUVELLE (le paragraphe Honnêteté la déclarait déjà), mais le libellé badge bouge — la comptabilité du ch. 25 doit lister Heine (ch. 22) parmi les usages d'AC_ω, aux côtés des bornes atteintes (ch. 20).
- **Dettes AC_ω héritées (socle + TFA via bornes atteintes ch. 20)** : inchangées — je n'ai PAS pris les réécritures Codex (A-5, A-8) qui auraient purgé AC_ω du socle et du TFA. Si l'orchestrateur veut réduire cette comptabilité, c'est une décision transverse ch. 20/22/25/27, pas une correction locale.
- **Description frontmatter modifiée** (compte des conventions) : si un index ou une page de sommaire reprend cette description, elle a changé.
- **Harmonisation Dirichlet** : ch. 20 note 𝟙_Q, ch. 22 note D — signalé par Fable en style, non touché (viserait le ch. 20).
- **Composant MathsSommesRiemann.astro** : remarque Codex (limiter « regardez l'écart fondre » aux fonctions intégrables du composant) — autre fichier, non touché.

## Bilan

Fable (21 constats + 6 styles) : 17 pris / 3 adaptés / 0 refusé / 1 déjà fait ; 3 styles pris, 3 écartés.
Codex (26 constats) : 3 pris / 5 adaptés / 3 refusés / 15 convergences (dont 8 partielles : l'apport neuf pris, l'excédent refusé).
Total éditions : 24 retouches ciblées dans src/pages/maths/partie-v/integrale.mdx (aucun autre fichier touché, ni build ni commit).
