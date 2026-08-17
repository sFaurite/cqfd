# Reste à faire — cours de maths (état au 18 août 2026, lot 2 SOLDÉ)

## Relectures par sous-agents : TERMINÉ

Pilote (ch. 2, 9, 10, 11, 12) publié le 11 juillet ; lot 2 (les 13 restants)
intégré en deux nuits :

- **28 juillet** : ch. 15, 16, 17, 18, 20, 21, 22, 23, 25, 26 (commits
  e2e8414..661da0f) + socle (cdfe899, b03cc68).
- **Nuit du 17-18 août** : ch. 19 (c63d869), 24 (f5557b5), 27 (84f9c2f),
  plus finitions croisées (c22eae5 : 1/n quantifié n≥1 au ch. 22, glossaire
  « Théorème de Bézout ») et prompt d'intégration reconstitué et VERSIONNÉ
  dans notes/prompt-integration.md (827bf19 — il vivait dans /tmp, purgé).

Chaque chapitre : rapport Fable instruit point par point puis Codex (neuf
seulement), un agent d'intégration à périmètre strict, journal dans
notes/relectures/decisions/, build vert + 0 katex-error maths, un commit.

Notes de la seconde nuit :
- La note de reprise du 28/07 était PÉRIMÉE sur le ch. 27 : le synthese-codex
  régénéré (dc1c64a) ne s'arrêtait PAS en passe 0 — il était complet, aucune
  relance Codex n'a été nécessaire.
- Arbitrage comptable du ch. 27 : badges rouges recomptés sur pièces = HUIT
  (Paris–Harrington ajouté au ch. 24 par sa relecture, puis recensé comme
  4ᵉ limite de système ; propagé jusqu'au frontmatter).
- Les constats Codex du ch. 27 visant d'autres fichiers (sin(π/2)=1 au ch. 23,
  récursions de B-W au ch. 18, 1/n au rang 0 ch. 20/22) étaient tous DÉJÀ
  SOLDÉS par les intégrations antérieures — vérifiés sur pièces, rien à faire.

## Passes futures possibles (hors relecture, non planifiées)

- **Promesse « forme irréductible » du ch. 7** : le lemme de Gauss du ch. 15
  rend le solde facile — passe dédiée si on veut la fermer.
- **Badge Con(ZF) de la synthèse** : aligné mot pour mot sur le Resultat
  « Vrai, mais indémontrable » du ch. 24 — si le ch. 24 rebouge, resynchroniser
  (répercussion notée dans decisions/synthese.md).
- **Astuce de Craig (ch. 24)** : mentionnée en incise sans badge ; si on veut
  un badge, une réf. Craig 1953 suffit.

## Divers (hors cours de maths)

- **8 pages avec katex-error réel au rendu** dans les cours `ia` et `chimie`
  (constaté au build du 18 août ; AUCUNE en maths) : ia/generation-decodage,
  ia/regression-logistique, ia/regularisation-overfitting,
  ia/sequences-limite-rnn, ia/non-linearites, chimie/tendances-periodiques,
  chimie/entropie-second-principe, chimie/ecrantage-charge-effective.
  À instruire quand on repassera sur ces cours (le vieux warning
  regression-lineaire l. 20 du build n'en fait pas partie — à re-trier).
- Page récapitulative `/maths/exercices` : à maintenir quand un atelier s'ajoute.
- Certificat Lean (ch. 14) : rêve d'extension lean4game consigné dans la
  mémoire `mode-exercice-lean`.
