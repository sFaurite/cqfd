# Journal de décisions — ch. 16 « Anneaux, corps et arithmétique modulaire »

Fichier édité : src/pages/maths/partie-iv/anneaux-corps.mdx (seul fichier touché).

## Rapport Fable (notes/relectures/anneaux-corps.md)

- A1 — PRIS — restriction n ≥ 2, [1] ≠ [0] tiré du compte, cas n = 1 exclu explicitement.
- A2 — PRIS — ordre p − 1 par transport de l'étalon via k ↦ [k+1], finitude notée.
- A3 — PRIS — puissances entières définies en place (moule ch. 12), raccords [aᵏ]=[a]ᵏ et [1]ᵐ=[1] tracés.
- A4 — PRIS — « Par définition » remplacé par le fait du chapitre 3 (bien défini).
- A5 — PRIS — « composé » défini (non premier) et adossé à la factorisation du ch. 15.
- A6 (frontière) — ADAPTÉ — récurrences signalées en demi-phrases dans l'encart caractéristique.
- A7 (frontière) — ADAPTÉ — demi-phrase « itérer et réordonner : récurrences non déroulées » (CONV Codex 4).
- B1 — PRIS — charpente du troisième quotient encaissée en fin d'encart, moule du ch. 6 cité.
- C1 — PRIS — (a) soldé par A1 ; (b) distributivité déroulée en modèle, badge la nomme.
- C2 — ADAPTÉ — badges bleus ajoutés : congruence, opérations, diviseurs de zéro ; pas sur 𝔽_p (prose).
- C4 (frontière) — ADAPTÉ — demi-phrase : intégral pour ℚ, routinier déclaré sur modèle pour ℝ/ℂ.
- D1 — PRIS — unicité de l'inverse en une ligne (comme au ch. 7) avant la notation a⁻¹.
- D2 — DÉJÀ FAIT — glossaire corrigé par commit amont ; volet en page soldé par A1.
- Style 1 — PRIS — badge L44 précisé (n ∣ 0 pour la réflexivité, linéarité pour les deux autres).
- Style 2 — REFUSÉ — le label « Corps finis 𝔽_p » annonce ; la notation est expliquée douze lignes plus bas.
- Style 3 — PRIS — titre de section harmonisé en n (aucune ancre ne pointait dessus, vérifié).
- Style 4 — REFUSÉ — redondance « unitaire » assumée : la convention récapitule, registre du cours.
- Style 5 — PRIS — badge jaune (conjecture) sur l'hypothèse de difficulté de la factorisation.
- Style 6 — PRIS — imports Hypotheses et Tournant inutilisés supprimés.

## Rapport Codex (notes/relectures/anneaux-corps-codex.md)

- 1 — PRIS — dichotomie r/r′ explicitée : totalité de l'ordre, quitte à échanger.
- 2 — CONV — = Fable A5.
- 3 — CONV — = Fable A3.
- 4 — CONV — = Fable A7, appliqué en demi-phrase.
- 5 — CONV — formation de la relation couverte par l'encaissement B1.
- 6 — CONV — graphes des opérations couverts par l'encaissement B1.
- 7 — REFUSÉ — registre du ch. 14 (cardinal de ⟨a⟩) : liste exhaustive et distincte suffit pour « exactement n ».
- 8 — REFUSÉ — (ℤ/pℤ)* par séparation sur le modèle amont ℕ*/ℤ*/ℚ* ; sur-charpente contraire au registre.
- 9 — REFUSÉ — scrupule du pas-fonction déjà payé au ch. 14 (L205), que la page cite.
- 10 — REFUSÉ — quantificateurs portés par la prose, registre du cours ; a ∈ ℤ explicité par le fix A3.
- 11 — ADAPTÉ — badge L30 élargi : « Définition et convention », clause 1 ≠ 0 incluse.
- 12 — CONV — = Fable C2, appliqué en version modérée (trois badges).
- 13 — REFUSÉ — 𝔽_p en milieu de prose et caractéristique dans un encart plusloin non badgé ; souffle.
- 14 — CONV — violation verte L44 soldée par l'encaissement B1.
- 15 — REFUSÉ — avec le 7 : le compte démontré couvre le badge au standard du cours.
- 16 — CONV — = Fable C1(b), distributivité déroulée.
- 17 — CONV — violation verte L146 soldée par A2 + A3.
- 18 — REFUSÉ — mini-preuve inline + renvois Prereq suffisent ; badge réservé aux résultats structurants (nuance C4 prise).
- 19 — CONV — = Fable style 5, badge conjecture appliqué.
- 20 — CONV — = Fable D1.
- 21 — CONV — = Fable A5 (version Fable retenue : renvoi au ch. 15 plutôt que définition sèche).
- 22 — ADAPTÉ — caractéristique définie en général (plus petit m ≥ 1), minimalité dans 𝔽_p en une ligne.
- 23 — ADAPTÉ — (p−1)! glosé comme produit 1·2⋯(p−1) dans l'esquisse ; pas de Prereq nouveau.
- 24 — PRIS — « arithmétique modulaire » définie en une phrase après le quotient.
- 25 — REFUSÉ — phrase 𝔽_q actuelle déjà exacte et prudente ; la réécriture proposée est quasi identique.
- 26 — ADAPTÉ — volet n/p pris (titre de section) ; « trois lignes » gardé (image assumée, promesse du ch. 14 en amont) ; « ne leur ressemblent », « milliards », « seul le détenteur » refusés (souffle ; l'encart et le badge jaune portent déjà la nuance).

## Répercussions

- Comptabilité ch. 25/27 : un badge JAUNE nouveau dans ce chapitre (sécurité RSA, hypothèse de factorisation) et trois badges BLEUS nouveaux (congruence, opérations sur les classes, diviseurs de zéro). Aucun badge n'a changé de couleur, aucune dette verte créée ou levée.
- Puissances entières a^k (a ∈ ℤ) : leur seule définition du cours vit désormais au ch. 16 (fin de preuve de Fermat, moule du ch. 12 transporté). Si un chapitre aval en a besoin (partie V), c'est le point d'ancrage à citer.
- Glossaire (src/data/maths/glossary.ts) : rien à faire, volet D2 déjà traité par commit amont — vérifié hors périmètre, non modifié.
- groupes.mdx L221 (« en trois lignes ») : promesse intacte, « trois lignes » conservé sur la page — aucune retouche amont requise.

## Bilan : 14 pris / 8 adaptés / 10 refusés / 1 déjà fait / 12 convergences
