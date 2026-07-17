# Reste à faire — cours de maths (état au 11 juillet 2026, après le pilote)

## Relectures par sous-agents : étendre aux 13 chapitres restants

Le pilote (ch. 2, 9, 10, 11, 12) est intégré et publié : 5 rapports dans
`notes/relectures/`, 9 commits (d2d69e6..5f02424), ~101 constats pris sur 113,
0 répercussion ch. 25/27 nécessaire. Le prompt `notes/prompt-relecture-agent.md`
est validé tel quel — quasi aucun faux positif, les rustines ★ ont attrapé
l'angle mort produit-coupure (facture du ch. 8).

**ÉTAT (17 juillet 2026) : phase 1 du lot 2 TERMINÉE.** Les 26 rapports
(13 Fable + 13 Codex, ch. 15-27) sont commités dans notes/relectures/
(a28c2fe), tous relus au SHA 2330a69. **PHASE 2 À FAIRE — ordre d'attaque :**

1. Instruire les 5 arrêts-passe-0 de Codex (un constat bloquant chacun,
   proposition incluse) : ch. 19 (circularité), 22 (renvoi l. 76),
   24 et 25 (renvois), 27 (glissement de quantificateur dans la promesse
   fondatrice — constat de fond). Puis RELANCER Codex sur ces 5 chapitres
   pour obtenir leurs passes A-E complètes.
2. Intégration chapitre par chapitre, en commençant par le ch. 15 et par
   les lacunes amont partagées (produits finis / récursion à rang,
   |xy| = |x||y|, puissances entières). Méthode : rapport Fable instruit
   point par point, PUIS rapport Codex dont on ne retient que le neuf
   (convergences = confirmations). Un commit par chapitre, build +
   contrôle KaTeX. Vigilance ch. 25/27 : c'est la comptabilité elle-même.
   Les lourds : 22, 24, 25.

Leçons du pilote pour l'orchestrateur du prochain lot :

1. Lancer par vagues de ~5 agents xhigh en parallèle (~30 min, ~800k tokens),
   **plus un run Codex par chapitre** (gpt-5.6-sol, effort high, sandbox
   read-only) via `notes/relecture-codex.sh <chemin> <slug>` — à lancer
   depuis un terminal normal ou `!` dans Claude Code, JAMAIS depuis le bac
   à sable d'une session Claude (bwrap imbriqué bloqué ; détails dans
   `notes/prompt-relecture-agent.md`, section « Second relecteur croisé ») ;
   rapport Codex dans `notes/relectures/<slug>-codex.md`, exploité en
   phase 2 après le rapport Fable (ne retenir que le neuf, dédoublonner).
2. **Traiter les retouches amont partagées avant les commits de chapitres**
   (au pilote : lemmes de composition au ch. 3, compatibilité/simplification
   de l'ordre au ch. 5, neutre multiplicatif au ch. 8) — plusieurs rapports
   convergent souvent vers la même lacune amont.
3. Vérifier le **point d'insertion** des propositions sur pièces : deux fois
   sur cinq rapports, la proposition visait le mauvais endroit (insertion
   avant la définition de ≤ ; renvoi vers le ch. 6 au lieu du ch. 5).
4. Un commit par chapitre, décisions prendre/adapter/refuser motivées dans le
   message ; badge rouge ou dette qui bouge ⇒ répercuter ch. 25 (solde) et
   ch. 27 (synthèse) — au pilote, rien n'a bougé, mais les ch. 15-27
   contiennent la comptabilité elle-même : vigilance accrue.
5. Build + contrôle KaTeX (`grep -c katex-error`) après chaque chapitre ;
   attention aux apostrophes typographiques dans les grep de vérification.

## Divers (hors relecture)

- Warning KaTeX du build : `a = \mathrm{identité}` en mode math dans
  `src/pages/ia/partie-i/regression-lineaire.mdx` l. 20 (cours d'IA, antérieur
  au pilote) — une retouche d'un mot quand on repassera sur ce cours.
- Page récapitulative `/maths/exercices` : à maintenir quand un atelier s'ajoute.
- Certificat Lean (ch. 14) : rêve d'extension lean4game consigné dans la mémoire
  `mode-exercice-lean`.
