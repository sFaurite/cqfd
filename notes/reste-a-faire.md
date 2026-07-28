# Reste à faire — cours de maths (état au 11 juillet 2026, après le pilote)

## Relectures par sous-agents : étendre aux 13 chapitres restants

Le pilote (ch. 2, 9, 10, 11, 12) est intégré et publié : 5 rapports dans
`notes/relectures/`, 9 commits (d2d69e6..5f02424), ~101 constats pris sur 113,
0 répercussion ch. 25/27 nécessaire. Le prompt `notes/prompt-relecture-agent.md`
est validé tel quel — quasi aucun faux positif, les rustines ★ ont attrapé
l'angle mort produit-coupure (facture du ch. 8).

**ÉTAT (28 juillet 2026, ~7h40) : phase 2 du lot 2 aux 3/4.** Session Fable
interrompue faute de crédits, remise en sommeil propre. Tout est commité
en local (rien de poussé n'a été perdu). Bilan de la nuit :

INTÉGRÉS ET COMMITÉS (10 chapitres, un commit chacun, build vert + 0 katex-error
à chaque étape) : ch. 15 (e2e8414), 16 (a5d3cc2), 17 (7635351), 18 (3d6421a),
20 (ae6af18), 21 (f0a5f35), 22 (5a9330a), 23 (ec96edb), 25 (661da0f),
26 (f2d3439). Plus deux commits de socle : les 5 arrêts-passe-0 Codex
(cdfe899) et les retouches amont partagées + passe-0 bis godel/synthese
(b03cc68). Journaux de décisions par chapitre : notes/relectures/decisions/.

RESTE À FAIRE à la reprise (3 chapitres + finitions) :
1. **ch. 19 (series)** : passe-0 (circularité |xy|) déjà soldée. Intégrer les
   rapports complets Fable (series.md) + Codex (series-codex.md, régénéré,
   206 l.) point par point. Pas encore fait.
2. **ch. 24 (godel)** : passe-0 bis déjà soldée (Con(ZF) conditionnel, dette
   CH). Intégrer Fable (godel.md) + Codex complet (godel-codex.md, 174 l.).
   Le godel-codex régénéré liste 3 constats passe-0 déjà instruits — vérifier
   qu'il ne reste que du neuf en A-E.
3. **ch. 27 (synthese) — EN DERNIER (chapitre-miroir)** : passe-0 soldée, mais
   synthese-codex régénéré s'arrête ENCORE en passe 0 sur un constat ligne 78
   (hypothèse de cohérence sur CH manquante dans une puce) — l'instruire, puis
   relancer Codex, puis intégrer. Répercuter les badges/dettes qui ont bougé
   cette nuit (voir répercussions ci-dessous).
4. **Finitions / répercussions croisées** (détail : le commit dc1c64a et les
   journaux) :
   - ch. 22 l. ~137 : « δ = 1/n » indéfini en n=0 → « pour chaque n≥1 »
     (le ch. 20 l'a déjà corrigé chez lui ; vérifier le ch. 22).
   - ch. 27 l. 84-85 : alignements lexicaux (« Trichotomie (comparabilité
     des tailles) », glose « copie de ℕ » → image).
   - Badges ajoutés cette nuit sans changement de couleur (ch. 15/16/22/25/26)
     — si le ch. 27 tient des totaux de badges, les recompter.
   - Glossaire : harmonisation « Identité/Théorème de Bézout » (non bloquant).
   - Promesse « forme irréductible » du ch. 7 : le lemme de Gauss du ch. 15
     rend le solde facile (passe future, hors périmètre).

MÉTHODE (validée cette nuit) : rapport Fable instruit point par point, PUIS
Codex dont on ne retient que le neuf (convergences = confirmations) ; un agent
d'intégration par chapitre (prompt : scratchpad prompt-integration.md — à
recréer, il était dans /tmp) écrivant un journal, périmètre STRICT au seul
fichier du chapitre ; l'orchestrateur relit le diff, build + katex, commit.
LEÇON worktree : relancer Codex dans un worktree git FIGÉ (jamais éditer le
dépôt pendant qu'un Codex lit — sinon il avorte en passe 0 sur « dépôt modifié »).
Vigilance ch. 27 : c'est la comptabilité (badges, dettes de choix) elle-même.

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
