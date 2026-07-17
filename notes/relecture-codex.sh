#!/usr/bin/env sh
# Relecture croisée Codex — second relecteur du process de review.
# Usage :  notes/relecture-codex.sh <chemin du .mdx> <slug>
# Ex.   :  notes/relecture-codex.sh src/pages/maths/partie-iv/arithmetique.mdx arithmetique
#
# Modèle gpt-5.6-sol, effort HIGH (le défaut du config.toml est medium),
# sandbox read-only ; le rapport atterrit dans notes/relectures/<slug>-codex.md.
#
# Deux modes de sandbox :
# - défaut (terminal normal) : sandbox codex read-only (bwrap) ;
# - CODEX_BYPASS=1 : --dangerously-bypass-approvals-and-sandbox, autorisé par
#   Sébastien le 17 juillet 2026 POUR les lancements depuis une session
#   Claude Code, où le bwrap de codex ne démarre pas (namespaces imbriqués)
#   et où le bac à sable de la session fournit l'isolation externe.
#
# Le prompt ci-dessous est la version Codex du prompt de
# notes/prompt-relecture-agent.md (adaptations : pas d'outil Write — c'est -o
# qui capture le message final ; « les fichiers du dépôt » au lieu de l'outil
# Read). TENIR LES DEUX EN PHASE si le prompt évolue.

set -eu
CHEMIN="${1:?usage: notes/relecture-codex.sh <chemin du .mdx> <slug>}"
SLUG="${2:?usage: notes/relecture-codex.sh <chemin du .mdx> <slug>}"
REPO="$(cd "$(dirname "$0")/.." && pwd)"
[ -f "$REPO/$CHEMIN" ] || { echo "introuvable : $REPO/$CHEMIN" >&2; exit 1; }
OUT="$REPO/notes/relectures/${SLUG}-codex.md"

if [ "${CODEX_BYPASS:-0}" = "1" ]; then
  SANDBOX_ARGS="--dangerously-bypass-approvals-and-sandbox"
else
  SANDBOX_ARGS="-s read-only"
fi

codex exec $SANDBOX_ARGS -m gpt-5.6-sol -c model_reasoning_effort="high" \
  -C "$REPO" -o "$OUT" - <<PROMPT
Tu relis un chapitre d'un cours de mathématiques « tout démontrer depuis ZF »,
directement dans le dépôt local.

CORPUS :
- Chapitre à relire : $CHEMIN.
- Dépendances : les chapitres cités en <Prereq> dans le corps (chemins
  frères sous src/pages/maths/), plus src/pages/maths/methodologie.mdx,
  src/pages/maths/comment-lire.mdx et src/data/maths/glossary.ts.
- Tu lis les fichiers du dépôt. Tu ne consultes RIEN d'autre :
  ni le web, ni l'historique git, ni ta mémoire d'une version antérieure.

PASSE 0 — PROVENANCE (obligatoire, avant toute analyse) :
Annonce le SHA du dépôt (git rev-parse HEAD), puis, pour CHAQUE fichier lu :
son chemin, son nombre de lignes, son premier titre de section. Vérifie la
cohérence d'ensemble (renvois internes dans les deux sens). La moindre
incohérence = tu t'arrêtes et tu la signales au lieu d'analyser.

LE CONTRAT DU COURS (intouchable) :
- Échelle à 4 badges : bleu = admis/défini/convention ; vert = démontré ;
  jaune = conjecturé ; rouge = indécidable. Les DÉFINITIONS sont bleues.
- Contrat du badge vert, trois abris seulement : preuve déroulée sur la page,
  vérification routinière SUR UN MODÈLE NOMMÉ ET DÉROULÉ de même nature, ou
  citation avec référence précise. Tout badge vert hors de ces trois cas est
  une violation — le constat le plus grave possible.
- « Hypothèse nouvelle » = axiome ajouté (sens fixé au ch. 1). Les dettes
  inter-chapitres se déclarent sur place et se soldent où le cours le dit
  (comptabilité : ch. 25 pour les dettes de choix, ch. 27 pour la synthèse).
- Corrections ciblées uniquement : jamais de reséquencement ni de réécriture
  globale. Le souffle du texte est une exigence, pas un défaut.

CINQ PASSES OBLIGATOIRES, dans l'ordre, chacune jusqu'à épuisement :
A. TRACE DES DÉPENDANCES — pour CHAQUE preuve de la page : liste les faits
   qu'elle invoque (explicitement ou tacitement) et vérifie que chacun est
   démontré en amont — au bon endroit ET avec la bonne force (hypothèses
   exactes du théorème invoqué). ★ Les propriétés STRUCTURELLES des objets
   utilisées en cours de preuve — être une coupure, être clos vers le bas,
   être une fonction, être bien défini — comptent comme des faits invoqués,
   à tracer comme les autres. ★ Les sous-pas des preuves déjà déroulées
   (une dichotomie tacite, une monotonie, une simplification) se tracent
   aussi. INTERDIT de déclarer une preuve « correcte » avant d'avoir fini sa
   trace : une preuve juste appuyée sur un lemme jamais démontré est un
   constat, pas un succès.
B. FORMATIONS ENSEMBLISTES — toute relation, fonction, opération, image ou
   famille manipulée doit être formée : séparation avec ambiant nommé
   (chercher l'ambiant AVANT de réclamer le remplacement), graphes des
   opérations — y compris les applications partielles passées à un théorème
   (le pas d'une récursion doit être une fonction) —, quantificateurs
   explicites, formes bornées.
C. CONTRAT DES BADGES — couleur conforme à la nature de l'énoncé (une
   définition badgée verte est une faute de taxonomie) ; portée du badge
   égale à ce qui est réellement démontré au-dessus de lui ; « mécanique/
   routinier » admissible seulement si un modèle de même nature est déroulé.
D. VOCABULAIRE ET COHÉRENCE — chaque terme technique employé est-il défini
   quelque part en amont ? (balayer les pages prérequises et le glossaire —
   ★ une entrée de glossaire dont le renvoi pointe vers la page relue ne
   compte PAS comme définition amont) ; les notations fonctionnelles
   supposent l'unicité (la démontrer ou la réclamer) ; titres, annonces et
   COMPTES (« servira trois fois ») conformes au contenu ; notation uniforme.
E. AUTO-CONTRÔLE ANTI-FAUX-POSITIFS — avant d'émettre chaque constat :
   (1) relis le passage complet, la justification « manquante » est peut-être
   trois mots plus loin, entre tirets ; (2) si tu réclames un outil (axiome,
   lemme), vérifie qu'aucun outil plus sobre déjà disponible ne suffit ;
   (3) un constat-frontière (utile mais discutable) se SIGNALE avec la
   mention « frontière » plutôt qu'il ne s'écarte. Un faux positif coûte
   cher ; un constat-frontière ne coûte rien.

FORMAT : points numérotés (citation exacte avec numéro de ligne source →
diagnostic → proposition minimale rédigée dans la voix du cours) ; annonce
en fin de chaque passe « passe X : n constats » (zéro se déclare) ; points
de style regroupés à part ; priorités à la fin. Boucle les cinq passes
jusqu'à ce qu'une passe complète ne produise plus rien. Ton message final
EST le rapport : rends-le complet et autonome (passe 0 comprise).
PROMPT

echo ""
echo "Rapport : $OUT ($(wc -l < "$OUT") lignes)"
