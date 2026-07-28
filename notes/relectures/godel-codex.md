# Rapport de relecture

## Passe 0 — provenance

SHA du dépôt : `b03cc6887e3fefa418b9be4ae42981ff1e13c636`.

- `src/pages/maths/partie-vi/godel.mdx` — 178 lignes — premier titre : « Faire des mathématiques *sur* les mathématiques ».
- `src/pages/maths/partie-i/methode-axiomatique.mdx` — 218 lignes — « Pourquoi commencer par poser des règles du jeu ».
- `src/pages/maths/partie-iv/arithmetique.mdx` — 219 lignes — « Le plus vieux chapitre, et le plus vivant ».
- `src/pages/maths/partie-iii/denombrables.mdx` — 170 lignes — « Dénombrable : l'infini que l'on peut mettre en file ».
- `src/pages/maths/partie-iii/diagonale-cantor.mdx` — 163 lignes — « Tout serait-il dénombrable ? ».
- `src/pages/maths/partie-iii/hypothese-continu.mdx` — 122 lignes — « La question laissée ouverte ».
- `src/pages/maths/methodologie.mdx` — 54 lignes — « Les quatre niveaux ».
- `src/pages/maths/comment-lire.mdx` — 100 lignes — « Les encadrés “Hypothèses de départ” ».
- `src/data/maths/glossary.ts` — 99 lignes — aucun titre de section ; première rubrique : « Partie I : méthode axiomatique et ensembles ».

Les cinq routes distinctes appelées par les six balises `<Prereq>` existent et portent bien les faits annoncés : définition d’une preuve, factorisation unique, dénombrabilité des suites finies, diagonale de Cantor et indépendance de CH. En retour, le chapitre 1 renvoie à Gödel pour sa promesse, le chapitre CH lui transmet explicitement sa dette métamathématique, et méthodologie et glossaire pointent vers la page avec les mêmes statuts.

**Passe 0 : 0 constat.**

## Passe A — trace des dépendances

Trace achevée :

- Le codage de `0=0` utilise les opérations de ℕ et l’unicité de la factorisation, démontrée dans `arithmetique.mdx`.
- Le codage des preuves utilise l’ensemble des suites finies, formé et dénombré dans `denombrables.mdx`, puis l’effectivité de la syntaxe et du prédicat de preuve, citée ligne 50.
- Le lemme diagonal invoque codage, substitution syntaxique et représentabilité arithmétique ; sa preuve est citée ligne 70.
- Le cas 1 invoque le lemme diagonal, la vérification arithmétique d’un code concret, le modus ponens et la cohérence.
- Le cas 2 invoque la logique classique puis, selon le témoin choisi, l’ω-cohérence ou le raffinement de Rosser.
- L’argument sur l’arithmétique vraie invoque complétude et cohérence par définition, puis le premier théorème.
- La lecture sémantique invoque la correction logique et la vérité standard du prédicat de preuve.
- Le second théorème invoque la formalisation du cas 1 et les trois conditions de Hilbert–Bernays–Löb.
- L’application à ZF invoque son axiomatisation effective et son interprétation de l’arithmétique, annoncées en amont au chapitre 1.
- Gentzen, Goodstein, Kirby–Paris et Turing sont des résultats hors parcours cités ; la dette CH est bien soldée par les deux références déjà annoncées au chapitre 13.

1. [godel.mdx:64](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:64) — « Pour toute propriété \(P(x)\) exprimable dans le système » et, ligne 75, « calculable, donc exprimable » → la force requise de \(T\) et le théorème de représentabilité sont tus. Une fonction calculable ne devient pas un terme du langage par simple vocabulaire ; il faut représenter son graphe dans une arithmétique suffisamment forte.

   Proposition minimale : « Fixons une théorie \(T\) contenant une arithmétique faible capable de représenter les fonctions primitives récursives. La fonction de substitution est primitive récursive ; son graphe est donc représentable dans \(T\). Pour toute formule \(P(x)\) à une variable libre, la construction fournit alors un énoncé \(G\) tel que \(T\vdash(G\iff P(\ulcorner G\urcorner))\). »

2. [godel.mdx:96](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:96) — « \(\mathrm{Dem}(\ulcorner G\urcorner)\) est vrai et \(T\vdash\mathrm{Dem}(\ulcorner G\urcorner)\) » → le second membre ne découle pas de la seule vérité externe. Il utilise la vérifiabilité interne d’un code concret, autrement dit la première condition de dérivabilité.

   Proposition minimale : « Le code concret \(n\) est un certificat fini : le vérificateur primitif récursif confirme dans l’arithmétique de base que \(n\) est une preuve de \(G\). Puisque \(T\) contient cette arithmétique, \(T\vdash\mathrm{Dem}_T(\ulcorner G\urcorner)\). »

3. [godel.mdx:98](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:98) — le texte reconnaît que le cas 2 demande l’ω-cohérence ou Rosser, puis conclut néanmoins ligne 100 pour le même \(G\), sans condition. Or le \(G\) diagonal « je ne suis pas démontrable » et l’énoncé de Rosser ne sont pas le même témoin.

   Proposition minimale : « **Conclusion pour ce \(G\).** Sous l’hypothèse d’ω-cohérence, \(T\nvdash G\) et \(T\nvdash\lnot G\). Sous la seule cohérence, on remplace \(G\) par l’énoncé de Rosser décrit ci-dessous ; c’est lui qui donne la forme du théorème encadré. »

4. [godel.mdx:110](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:110) — « les axiomes arithmétiques de PA, ou de ZF, sont vrais dans \(\mathbb N\) » → \(\mathbb N\) est une structure pour le langage arithmétique, pas un modèle de ZF. Pour une théorie des ensembles, la bonne hypothèse est la correction de ses conséquences arithmétiques.

   Proposition minimale : « Si \(T\) est une théorie arithmétique dont \(\mathbb N\) est un modèle — comme PA —, ou plus généralement si \(T\) est correcte pour les énoncés arithmétiques — cas conditionnel pertinent pour ZF —, l’équivalence démontrée dans \(T\) est vraie dans le modèle standard. »

5. [godel.mdx:122](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:122) — trois conditions sont annoncées, mais une seule est donnée, et l’énoncé ligne 126 ne les porte pas explicitement. La force exacte du second théorème reste donc cachée.

   Proposition minimale : « Notons \(\Box\varphi:=\mathrm{Dem}_T(\ulcorner\varphi\urcorner)\). La formalisation utilise exactement : si \(T\vdash\varphi\), alors \(T\vdash\Box\varphi\) ; \(T\vdash\Box(\varphi\Rightarrow\psi)\Rightarrow(\Box\varphi\Rightarrow\Box\psi)\) ; \(T\vdash\Box\varphi\Rightarrow\Box\Box\varphi\). Pour le prédicat de preuve standard des théories usuelles considérées ici, ces trois conditions sont vérifiées. »

**Passe A : 5 constats.**

## Passe B — formations ensemblistes

6. [godel.mdx:32](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:32) — le code des symboles et l’opération de codage des chaînes sont manipulés sans alphabet ambiant, graphe ni positivité des exposants. Cette positivité est structurelle : un exposant terminal nul détruirait l’information sur la longueur.

   Proposition minimale : « Codons injectivement les symboles par des entiers strictement positifs. Une chaîne codée est alors un élément de \(\mathbb N^{<\mathbb N}\), déjà formé au chapitre 11. Le graphe du codage est la partie de \(\mathbb N^{<\mathbb N}\times\mathbb N\) définie par \(N=\prod_{i<\ell(s)}p_i^{s(i)}\) ; il existe par séparation, est total, et l’unicité de la factorisation le rend injectif. »

7. [godel.mdx:48](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:48) — la « relation » de preuve n’est pas formée comme ensemble et le quantificateur de \(\mathrm{Dem}\) n’est pas borné.

   Proposition minimale : « Fixons \(T\) et posons
   \[
   \mathrm{Prf}_T:=\{(n,m)\in\mathbb N^2:n\text{ est le code d’une preuve de }m\text{ dans }T\},
   \]
   séparation dans \(\mathbb N^2\). Puis
   \(\mathrm{Dem}_T(m):\!\iff\exists n\in\mathbb N,\,(n,m)\in\mathrm{Prf}_T\). »

8. [godel.mdx:75](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:75) — \(\mathrm{sub}(a,b)\) est présentée comme une fonction alors qu’elle n’est naturellement définie que pour les codes valides de formules appropriées. Aucun domaine, graphe ni totalisation n’est donné.

   Proposition minimale : « Totalisons la substitution en renvoyant \(0\) lorsque \(a\) n’est pas le code attendu. Son graphe
   \[
   \mathrm{Sub}\subseteq\mathbb N^3,\qquad (a,b,c)\in\mathrm{Sub}\iff c=\mathrm{sub}(a,b),
   \]
   est formé par séparation ; l’algorithme syntaxique donne existence et unicité de \(c\). »

9. [godel.mdx:90](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:90) — « l’ensemble de tous les énoncés vrais de \(\mathbb N\) » est employé sans ambiant ni formation de la satisfaction.

   Proposition minimale : « Si \(\mathrm{Sent}\subseteq\mathbb N\) est l’ensemble des codes d’énoncés arithmétiques, posons
   \[
   \mathrm{Th}(\mathbb N):=\{m\in\mathrm{Sent}:\mathbb N\models\varphi_m\}.
   \]
   La satisfaction d’une formule arithmétique se définit par récursion sur sa construction ; la séparation dans \(\mathrm{Sent}\) forme alors \(\mathrm{Th}(\mathbb N)\). »

10. **Frontière.** [godel.mdx:155](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:155) — la référence externe peut être tenue pour couvrir la définition standard, mais la page manipule elle-même « la suite de Goodstein » sans établir que l’écriture héréditaire et le pas donnent une fonction.

   Proposition minimale : « La division euclidienne répétée donne une unique écriture héréditaire en base \(b\). Le changement de base suivi de la soustraction définit donc une fonction de pas ; le théorème de récursion construit, pour chaque valeur initiale, une unique suite de Goodstein. »

**Passe B : 5 constats.**

## Passe C — contrat des badges

11. [godel.mdx:48](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:48) et [godel.mdx:126](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:126) — les définitions de \(\mathrm{Dem}\) et de \(\mathrm{Coh}(T)\) sont incluses dans des résultats entièrement badgés verts. La portée visuelle mélange définition bleue et théorème vert.

   Proposition minimale : définir d’abord \(\mathrm{Prf}_T\), \(\mathrm{Dem}_T\) et \(\mathrm{Con}(T):\!\iff\lnot\mathrm{Dem}_T(\ulcorner0=1\urcorner)\) sous un badge bleu ; réserver les deux badges verts aux propriétés démontrées de ces objets.

12. **Frontière.** [godel.mdx:86](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:86) — « Théorème de 1931 » couvre ici l’énoncé sous seule cohérence. La ligne 107 restitue Rosser, mais le badge lui-même attribue encore au seul Gödel la force exacte obtenue par Rosser.

   Proposition minimale : « Gödel (1931) sous l’ω-cohérence ; Rosser (1936) sous la seule cohérence. Preuve complète dans la référence indiquée. »

13. **Violation majeure du contrat vert.** [godel.mdx:128](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:128) — le badge vert du second théorème n’a aucun des trois abris. La preuve n’est pas déroulée, une seule condition n’est pas un modèle routinier de même nature, et aucune référence précise n’est fournie, alors même que la ligne 122 annonce « que nous citons ».

   Proposition minimale : « Théorème cité : Gödel (1931), second théorème d’incomplétude. La preuve complète vit dans la référence SEP donnée ci-dessus, section consacrée au second théorème ; ici nous n’en déroulons que l’ossature et les trois conditions de dérivabilité. »

**Passe C : 3 constats.**

## Passe D — vocabulaire, notation et cohérence

14. [godel.mdx:48](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:48), [godel.mdx:64](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:64) et [godel.mdx:75](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:75) — \(T\), \(T\vdash\varphi\), « primitive récursive » et le « chiffre de \(b\) » arrivent sans définition. Surtout, \(\mathrm{Dem}\) dépend de \(T\) : la notation sans indice suppose une unicité inexistante.

   Proposition minimale : « Fixons un système \(T\). La notation \(T\vdash\varphi\) signifie qu’il existe une preuve de \(\varphi\) dans \(T\), et nous écrivons \(\mathrm{Dem}_T\). Une fonction primitive récursive est obtenue à partir de zéro, du successeur et des projections par composition et récursion primitive. Enfin, on substitue le **numéral** \(\overline b\), c’est-à-dire le terme arithmétique qui désigne \(b\), non son “chiffre”. »

15. [godel.mdx:90](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:90) — « une machine peut vérifier si un texte donné est un axiome » se lit naturellement comme une décision oui/non, donc comme une condition plus forte que la définition amont : [methode-axiomatique.mdx:164](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-i/methode-axiomatique.mdx:164) fixe une liste d’axiomes « énumérée par un algorithme ».

   Proposition minimale : « “Récursivement axiomatisable” signifie qu’un algorithme peut **énumérer** les axiomes de \(T\). Cela suffit pour rendre la vérification des preuves effective ; cela ne promet pas nécessairement un test oui/non de l’appartenance à la présentation initiale. »

16. [godel.mdx:122](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:122) — la page alterne \(\mathrm{Coh}(T)\), \(\mathrm{Con(ZF)}\) et \(\mathrm{Con(PA)}\) sans convention.

   Proposition minimale : « Nous noterons partout \(\mathrm{Con}(T):\!\iff\lnot\mathrm{Dem}_T(\ulcorner0=1\urcorner)\). » Remplacer ensuite les deux occurrences de \(\mathrm{Coh}(T)\).

17. [godel.mdx:168](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:168) — « des ordinaux transfinis dont PA ne dispose pas » est trop grossier. PA peut coder des notations ordinales ; ce qu’elle ne peut pas établir est la bonne fondation nécessaire, jusqu’à \(\varepsilon_0\). « Ordinal » et \(\varepsilon_0\) ne sont par ailleurs définis dans aucun prérequis du corpus.

   Proposition minimale : « La preuve associe à chaque terme une notation ordinale sous \(\varepsilon_0\). PA sait manipuler ces notations, mais ne peut pas démontrer toute la bonne fondation requise pour exclure une descente infinie ; ZF le peut. »

18. [godel.mdx:172](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:172) — Paris–Harrington est seulement nommé. Le lecteur n’apprend ni l’énoncé de statut exact, ni le système d’indécidabilité, ni où vit la preuve ; « théorème de Ramsey » n’est pas défini en amont.

   Proposition minimale : « Le théorème de Paris–Harrington est un renforcement fini du théorème de Ramsey : démontrable dans ZF, il n’est pas démontrable dans PA si PA est cohérente. Résultat cité : J. Paris et L. Harrington, *A Mathematical Incompleteness in Peano Arithmetic* (1977). »

19. **Frontière.** [godel.mdx:175](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:175) — la citation externe abrite le théorème, mais « \(D\) boucle si \(H\) dit que \(D\) s’arrête » masque les deux entrées de \(H\) et la construction fonctionnelle de \(D\), alors que le badge annonce l’argument entier « dans son principe ».

   Proposition minimale : « Supposons un décideur \(H(P,x)\). Construisons \(D(x)\), qui boucle si \(H(x,x)\) répond “s’arrête”, et s’arrête sinon. Appliquons \(D\) à son propre code \(d\) : si \(H(d,d)\) répond oui, \(D(d)\) boucle ; s’il répond non, \(D(d)\) s’arrête. Contradiction. »

### Point de style mathématique

20. [godel.mdx:146](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-vi/godel.mdx:146) — « L’immense majorité des énoncés utiles reste tranchée » et « rares » supposent une mesure ou une notion de fréquence qui n’est pas définie. L’idée pédagogique est bonne, la quantification ne l’est pas.

   Proposition minimale : « L’incomplétude n’empêche nullement les systèmes usuels de trancher les énoncés ordinaires qui font vivre les mathématiques — à commencer par \(2+2=4\). Elle garantit cependant l’existence d’énoncés soigneusement construits, et parfois naturels comme Goodstein, qui leur échappent. »

Les comptes textuels sont conformes : deux apparitions antérieures de la diagonale, trois hypothèses annoncées, quatre rencontres avec le choix, dette du chapitre 13 et passage au chapitre 25. Aucun reséquencement n’est requis.

**Passe D : 7 constats, dont 1 point de style.**

## Passe E — anti-faux-positifs

Chaque passage complet a été relu, y compris les précisions postérieures sur Rosser, la correction, les conditions de dérivabilité et le caractère hors parcours des ordinaux. Les outils les plus sobres suffisent : séparation dans des ambiants déjà construits, récursion déjà acquise et citations précises. Les constats 10, 12 et 19 sont maintenus avec la mention « frontière » ; aucun nouveau constat n’est ajouté.

Le sommet annoncé pour la suite de Goodstein issue de \(4\),
\[
3\cdot2^{402653210}-1,
\]
est cohérent : le contrôle interne du changement de base et des emprunts ne révèle pas de décalage d’exposant.

**Passe E : 0 nouveau constat ; 3 frontières signalées.**

## Boucle de contrôle

Un second cycle complet A→E n’a produit aucun élément supplémentaire :

- passe A : 0 ;
- passe B : 0 ;
- passe C : 0 ;
- passe D : 0 ;
- passe E : 0.

## Priorités

1. **Priorité absolue :** constat 13, badge vert du second théorème sans aucun abri contractuel.
2. **Correction logique :** constats 1 à 5, particulièrement la confusion entre le \(G\) de Gödel et l’énoncé de Rosser.
3. **Charpente ZF :** constats 6 à 9, puis 10 si le niveau de formation exigé est maintenu jusque dans l’encart Goodstein.
4. **Taxonomie et notation :** constats 11, 14, 15 et 16.
5. **Précisions locales sans reprise du souffle :** constats 12 et 17 à 20.