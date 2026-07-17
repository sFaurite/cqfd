# Rapport de relecture

## Passe 0 — Provenance

SHA relu : `2330a69723d903d1a4b48e2871bb4980e58bb811`.

1. `src/pages/maths/partie-v/derivation.mdx` — 234 lignes — premier titre : « La pente d’un instant ».
2. `src/pages/maths/partie-v/suites-limites.mdx` — 310 lignes — premier titre : « L’analyse commence — et elle ne coûte aucun axiome ».
3. `src/pages/maths/partie-v/continuite.mdx` — 259 lignes — premier titre : « Une fonction n’est pas un dessin ».
4. `src/pages/maths/methodologie.mdx` — 54 lignes — premier titre : « Les quatre niveaux ».
5. `src/pages/maths/comment-lire.mdx` — 100 lignes — premier titre : « Les encadrés “Hypothèses de départ” ».
6. `src/data/maths/glossary.ts` — 99 lignes — aucun titre Markdown ; première section exportée : `GLOSSAIRE`.

Cohérence des renvois :

- Les deux prérequis directs de la page, `suites-limites` et `continuite`, existent.
- La limite fonctionnelle, ses opérations, la composition continue, les bornes atteintes et le théorème de la bijection se trouvent bien dans les pages indiquées.
- `continuite.mdx:113`, `:226` et `:259` annoncent bien la dérivée et Rolle au chapitre suivant.
- Les entrées « Dérivée » et « Théorème des accroissements finis » du glossaire renvoient à la page relue et en résument fidèlement le contenu.

Aucune incohérence bloquante de provenance ou de renvoi.

**Passe 0 : 0 constat.**

---

## Passe A — Trace des dépendances

### Trace exhaustive des preuves

1. **Dérivée de \(x^2\), lignes 39–49.** Invoque la factorisation dans \(\mathbb R\), l’intégrité pour simplifier par \(x-a\), la limite de l’identité et des constantes, puis la somme des limites. Tous ces faits sont établis en amont.

2. **Non-dérivabilité de \(|x|\) en \(0\), lignes 52–60.** Invoque la définition par cas de la valeur absolue (`suites-limites.mdx:42`), l’inégalité triangulaire (`:110–115`) et l’existence de points de chaque signe dans tout voisinage de \(0\). La non-dérivabilité est démontrée ; la continuité annoncée ne l’est pas.

3. **Dérivable implique continue, lignes 70–80.** Invoque le produit des limites, la limite de \(x-a\), la somme avec la constante \(f(a)\), et l’équivalence entre continuité et limite égale à la valeur (`continuite.mdx:123`). Trace valide, sous réserve de préciser le domaine dans la définition de la dérivée.

4. **Somme et produit, lignes 91–105.** Invoquent les opérations sur les limites, l’algèbre du corps et « dérivable implique continue ». La force des résultats est suffisante, mais les hypothèses de dérivabilité simultanée et de domaine commun ne sont pas énoncées.

5. **Inverse \(1/x\), lignes 109–115.** Invoque les identités du corps, \(a\ne0\), la limite de l’identité et la règle du quotient avec limite non nulle. Trace valide sur \(\mathbb R^\ast\).

6. **Chaîne, lignes 118–125.** Invoque la dérivabilité de \(f\) en \(a\), celle de \(g\) en \(f(a)\), « dérivable implique continue », la composition des fonctions continues et le produit des limites. La parade algébrique est correcte, mais les deux premières hypothèses et les domaines compatibles ne sont jamais posés.

7. **Quotient, ligne 127.** Invoque produit, chaîne et dérivée de \(1/x\). Il manque le sous-pas local qui permet réellement de composer avec \(h:\mathbb R^\ast\to\mathbb R\).

8. **Constante, identité et \(kx\), ligne 130.** Invoque les limites de fonctions constantes, la simplification du taux de l’identité et la règle du produit. Trace valide une fois les hypothèses de la règle du produit explicitées.

9. **Dérivée d’une réciproque, lignes 132–152.** Invoque le théorème de la bijection, l’injectivité, la continuité de \(f^{-1}\), le quotient des limites et la composition continue. Les hypothèses exactes du théorème amont sont bien présentes. Trace mathématique valide, sous réserve des formations de \(J\) et \(H\).

10. **Fermat, lignes 158–168.** Invoque la définition de la dérivabilité, le maximum local, les règles de signe du corps ordonné, l’existence de \(c\pm\delta/2\), et le fait que \(|r|<\varepsilon\) pour tout \(\varepsilon>0\) force \(r=0\). Tous ces sous-pas sont disponibles ; le cas du minimum est une symétrie du modèle entièrement déroulé.

11. **Exemples après Fermat, ligne 171.** Invoquent les dérivées de \(x^2\), de l’identité et le produit. Le calcul de \((x^3)'=3x^2\) est correct, mais sa fonction logique est mal annoncée.

12. **Rolle, lignes 175–188.** Invoque les bornes atteintes, Fermat, le caractère local d’un extremum global intérieur, et « maximum = minimum implique constante ». La preuve exige \(a<b\) et hérite de la force exacte du théorème des bornes atteint en amont : la preuve effectivement déroulée de celui-ci est en \(\mathrm{ZF}+AC_\omega\).

13. **Nécessité des hypothèses de Rolle, lignes 191–197.** Les trois exemples conviennent. Celui fondé sur \(|x-\tfrac12|\) dépend toutefois de la continuité de la valeur absolue, encore manquante au début de la page.

14. **TAF, lignes 203–213.** Invoque \(a<b\), les opérations sur les fonctions continues et dérivables, la dérivée de \(kx\), puis Rolle. La construction est correcte une fois \(a<b\) ajouté ; elle hérite de la même dette \(AC_\omega\).

15. **Signe de la dérivée, lignes 223–230.** Invoque que \(f'\ge0\) sur \(I\) signifie que \(f\) est dérivable en chaque point, donc continue ; l’intervalle contient \([x,y]\) ; le TAF s’applique. Le sous-pas de continuité est tacite mais entièrement démontré plus haut.

16. **Dérivée nulle et contre-exemple déconnecté, ligne 232.** Invoque le TAF sur chaque segment contenu dans l’intervalle. Pour la fonction sur \(\mathbb R\setminus\{0\}\), tout point possède un voisinage où elle est constante. Trace valide.

17. **Weierstrass, ligne 86.** Ce n’est pas présenté comme une preuve : le badge déclare explicitement une citation externe précise. Il relève donc du troisième abri du contrat.

### Constats A

1. **[Dérivation:33](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:33>) —** « \(f\) est dérivable en \(a\) si son taux d’accroissement admet une limite ».  
   **Diagnostic :** le chapitre précédent ne définit cette limite que pour \(f:D\to\mathbb R\) et lorsque \(a\) est adhérent à \(D\setminus\{a\}\). Sans ces données, la définition et plusieurs preuves n’ont pas de domaine déterminé.  
   **Proposition minimale :** « Soit \(f:D\to\mathbb R\), et soit \(a\in D\) adhérent à \(D\setminus\{a\}\). On dit que \(f\) est dérivable en \(a\) si la fonction taux définie sur \(D\setminus\{a\}\) admet une limite réelle en \(a\). »

2. **[Dérivation:60](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:60>) —** « \(x\mapsto|x|\) est continue partout ».  
   **Diagnostic :** seule la non-dérivabilité vient d’être prouvée ; aucun prérequis du corpus ne démontre la continuité de la valeur absolue.  
   **Proposition minimale :** « L’inégalité triangulaire donne \(|x|\le |x-a|+|a|\), puis, en échangeant \(x\) et \(a\), \(\bigl||x|-|a|\bigr|\le |x-a|\). Avec \(\delta=\varepsilon\), \(x\mapsto|x|\) est donc continue partout. »

3. **[Dérivation:91](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:91>) et [Dérivation:93](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:93>) —** « Somme » ; « Produit ».  
   **Diagnostic :** les formules sont énoncées sans dire que \(f\) et \(g\) sont dérivables au même point sur un domaine commun. La ligne 103 ne mentionne explicitement que la dérivabilité de \(f\), alors que la limite du taux de \(g\) est également utilisée.  
   **Proposition minimale :** « Soient \(f,g:D\to\mathbb R\), dérivables en \(a\in D\). Alors \(f+g\) et \(fg\) sont dérivables en \(a\), et… »

4. **[Dérivation:119](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:119>) —** « On veut \((g\circ f)'(a)=\cdots\) ».  
   **Diagnostic :** il manque \(f:D\to E\) dérivable en \(a\) et \(g:E\to\mathbb R\) dérivable en \(b=f(a)\). Sans ces hypothèses, \(g'(b)\), \(\varphi\) et la composition ne sont pas garantis.  
   **Proposition minimale :** « Soient \(f:D\to E\) dérivable en \(a\), et \(g:E\to\mathbb R\) dérivable en \(b:=f(a)\). Montrons que \(g\circ f\) est dérivable en \(a\). »

5. **[Dérivation:127](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:127>) — frontière —** « \(\frac fg=f\cdot(h\circ g)\) avec \(h(y)=1/y\) ».  
   **Diagnostic :** \(h\) n’est définie que sur \(\mathbb R^\ast\). À partir de \(g(a)\ne0\) et de la continuité de \(g\), il faut d’abord obtenir un voisinage de \(a\) où \(g\) ne s’annule pas, puis restreindre la composition à ce voisinage. Aucun nouvel outil n’est nécessaire, mais le sous-pas manque.  
   **Proposition minimale :** « Si \(g(a)\ne0\), la continuité de \(g\) fournit un voisinage de \(a\) où \(g\ne0\). Sur ce voisinage, \(h\circ g\) est bien définie avec \(h:\mathbb R^\ast\to\mathbb R\), \(h(y)=1/y\). »

6. **[Dérivation:171](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:171>) —** « Sans extremum : \(x\mapsto x^3\)… la réciproque de Fermat est donc fausse. »  
   **Diagnostic :** \(x^3\) démontre bien que la réciproque est fausse, mais ne montre pas que l’hypothèse d’extremum est nécessaire : sa dérivée s’annule malgré l’absence d’extremum.  
   **Proposition minimale :** « Sans extremum, \(x\mapsto x\) en \(0\) donne \(f'(0)=1\ne0\). Et la réciproque reste fausse : \(x\mapsto x^3\) vérifie \(f'(0)=0\) sans extremum en \(0\). »

7. **[Dérivation:177](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:177>) et [Dérivation:205](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:205>) —** énoncés de Rolle et du TAF.  
   **Diagnostic :** \(a<b\) manque. Pour \(a=b\), les hypothèses de Rolle peuvent être satisfaites alors que \(]a,b[=\varnothing\), et la pente \(k\) du TAF divise par \(b-a=0\).  
   **Proposition minimale :** commencer chaque énoncé par « Soient \(a<b\) ».

8. **[Continuité:222](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/continuite.mdx:222>) → [Dérivation:184](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:184>) —** « Démontré dans \(\mathrm{ZF}+AC_\omega\) » puis emploi dans Rolle.  
   **Diagnostic :** la preuve de Rolle utilise les bornes atteintes avec la force effectivement démontrée en amont, donc \(\mathrm{ZF}+AC_\omega\). La variante ZF pure est seulement annoncée, pas déroulée. Cette dette se propage à Rolle, au TAF et aux corollaires finaux. Elle n’est pas déclarée sur la page relue.  
   **Proposition minimale :** « Dette héritée. La preuve des bornes atteintes déroulée au chapitre précédent utilise \(AC_\omega\). Rolle, puis le TAF et les récoltes qui en découlent, sont donc démontrés ici dans \(\mathrm{ZF}+AC_\omega\). Rien n’est adopté : cette dette reste signalée et sera soldée au chapitre 25. »

**Passe A : 8 constats.**

---

## Passe B — Formations ensemblistes

1. **[Dérivation:33–35](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:33>) —** taux d’accroissement et fonction dérivée.  
   **Diagnostic :** le taux est traité comme une fonction sans graphe ; plus loin \(f'\) est manipulée comme une fonction sans que son domaine ni son graphe soient formés. Aucun remplacement n’est requis : les ambiants sont disponibles.  
   **Proposition minimale :** « Le graphe du taux est obtenu par séparation dans \((D\setminus\{a\})\times\mathbb R\). Si \(E\subseteq D\) est l’ensemble, formé par séparation, des points où cette limite existe, l’unicité de la limite donne une fonction \(f':E\to\mathbb R\), dont le graphe est séparé dans \(E\times\mathbb R\). »

2. **[Dérivation:121](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:121>) —** « définissons \(\varphi(y)\) ».  
   **Diagnostic :** le domaine de \(\varphi\) n’est pas nommé et son graphe par cas n’est pas formé.  
   **Proposition minimale :** « Sur le domaine \(E\) de \(g\), le graphe de \(\varphi:E\to\mathbb R\) est obtenu par séparation dans \(E\times\mathbb R\), avec les deux cas \(y=b\) et \(y\ne b\). Les opérations du corps donnent une unique valeur dans chaque cas. »

3. **[Dérivation:127](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:127>) —** fonction partielle \(h(y)=1/y\).  
   **Diagnostic :** l’application passée à la chaîne n’est pas \(h:\mathbb R\to\mathbb R\), mais \(h:\mathbb R^\ast\to\mathbb R\). Son domaine et la restriction de \(g\) doivent être explicites.  
   **Proposition minimale :** « Soit \(h:\mathbb R^\ast\to\mathbb R\), de graphe séparé dans \(\mathbb R^\ast\times\mathbb R\) par \(z=1/y\). Sur \(U=\{x\in D:g(x)\ne0\}\), formé par séparation dans \(D\), \(h\circ g_{\mid U}\) est une fonction. »

4. **[Dérivation:136–138](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:136>) —** \(J=f(I)\) et \(H\).  
   **Diagnostic :** \(J\) et le graphe par cas de \(H\) ne sont pas formés. Ici encore, un ambiant évite le remplacement.  
   **Proposition minimale :** « Puisque \(f:I\to\mathbb R\), \(J=\{y\in\mathbb R:\exists x\in I,\ (x,y)\in f\}\) existe par séparation dans \(\mathbb R\). Le graphe de \(H:I\to\mathbb R\) est séparé dans \(I\times\mathbb R\), avec les cas \(x=a\) et \(x\ne a\). »

5. **[Dérivation:207](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:207>) et [Dérivation:232](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:232>) —** fonction auxiliaire du TAF et fonction déconnectée.  
   **Diagnostic :** ces deux nouvelles fonctions sont données par leur valeur seulement. Leurs graphes doivent être rattachés à des ambiants nommés.  
   **Proposition minimale :** « Le graphe de \(g:[a,b]\to\mathbb R\), \(g(x)=f(x)-kx\), est obtenu par séparation dans \([a,b]\times\mathbb R\). De même, le contre-exemple final est la fonction \(q:\mathbb R\setminus\{0\}\to\mathbb R\) dont le graphe, séparé dans \((\mathbb R\setminus\{0\})\times\mathbb R\), est défini par les deux signes de \(x\). »

**Passe B : 5 constats.**

---

## Passe C — Contrat des badges

1. **[Dérivation:37](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:37>) —** badge bleu : « tout le reste du chapitre en découlera par pure déduction ».  
   **Diagnostic :** la définition est correctement bleue, mais la portée de l’infobulle est fausse tant que Rolle et ses descendants héritent de la preuve \(ZF+AC_\omega\) des bornes atteintes.  
   **Proposition minimale :** « Rien n’est à démontrer ici — le chapitre déduira le reste de cette définition et des résultats antérieurs, avec toute dette héritée annoncée sur place. »

2. **[Dérivation:83](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:83>) —** badge vert : « \(x\mapsto|x|\) est continue en \(0\) ».  
   **Diagnostic : violation grave du contrat vert.** La non-dérivabilité est déroulée, mais la continuité n’est ni prouvée, ni vérifiée sur un modèle nommé, ni citée précisément.  
   **Proposition minimale :** insérer la preuve \(\bigl||x|-|a|\bigr|\le|x-a|\) proposée en A.2 avant ce badge.

3. **[Dérivation:91](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:91>), [Dérivation:125](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:125>) et [Dérivation:127](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:127>) —** badges verts des règles.  
   **Diagnostic : violation grave du contrat vert en l’état.** Les badges couvrent des théorèmes dont les hypothèses ou les applications partielles ne sont pas formées. Les calculs deviennent des preuves complètes après les corrections A.3–A.5 et B.2–B.3, pas avant.  
   **Proposition minimale :** conserver les badges verts, mais seulement après avoir explicité les hypothèses, domaines, graphes et la non-annulation locale.

4. **[Dérivation:171](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:171>) —** « les contre-exemples montrent que chaque hypothèse est nécessaire ».  
   **Diagnostic : violation grave du contrat vert.** \(x^3\) établit la fausseté de la réciproque, pas la nécessité de l’hypothèse d’extremum.  
   **Proposition minimale :** remplacer par « Théorème démontré ; \(x\mapsto x\) montre que l’extremum et son intériorité ne peuvent être supprimés, tandis que \(x\mapsto x^3\) réfute la réciproque. »

5. **[Dérivation:179](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:179>), [Dérivation:217](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:217>), [Dérivation:227](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:227>) et [Dérivation:232](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:232>) —** badges verts de Rolle, du TAF et des récoltes.  
   **Diagnostic : violation la plus grave.** Ils annoncent des démonstrations sans qualifier la dette \(AC_\omega\) transmise par les bornes atteintes.  
   **Proposition minimale :** ajouter dans chaque infobulle : « Démontré ici dans \(ZF+AC_\omega\), via les bornes atteintes ; dette héritée, non adoptée, renvoyée au chapitre 25. »

6. **[Dérivation:49](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:49>), [Dérivation:105](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:105>) et [Dérivation:115](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:115>) —** résultats encadrés ou boxed sans badge.  
   **Diagnostic :** \((x^2)'=2x\), la règle du produit et \((1/x)'=-1/x^2\) sont des affirmations notables, mais ne portent aucun statut contrairement au contrat général de `comment-lire.mdx:76–82`.  
   **Proposition minimale :** ajouter après chacun un badge vert nommant la preuve immédiatement déroulée : factorisation et limites ; terme croisé et limites ; simplification algébrique et limite du quotient.

Le badge bleu de la définition, le badge de l’inverse fonctionnel et la citation de Weierstrass sont correctement taxonomisés une fois les problèmes ci-dessus isolés.

**Passe C : 6 constats.**

---

## Passe D — Vocabulaire et cohérence

1. **[Dérivation:33–35](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:33>) —** notation \(f'(a)\), puis \(f'\) comme fonction.  
   **Diagnostic :** l’unicité de la limite est démontrée en amont (`continuite.mdx:125–133`), mais elle n’est pas invoquée pour légitimer la notation fonctionnelle. « Dérivable sur \(I\) » et \(f'\ge0\) apparaissent ensuite sans définition de la fonction dérivée.  
   **Proposition minimale :** « L’unicité de la limite démontrée au chapitre précédent rend \(f'(a)\) univoque. Sur l’ensemble \(E\) des points de dérivabilité, \(a\mapsto f'(a)\) est la fonction dérivée \(f':E\to\mathbb R\). »

2. **[Dérivation:132](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:132>) —** titre « \((f^{-1})'=1/(f'\circ f^{-1})\) ».  
   **Diagnostic :** le titre affirme une égalité globale de fonctions, tandis que les hypothèses et la preuve ne supposent la dérivabilité de \(f\) et la non-nullité de \(f'\) qu’en un point \(a\). La boîte finale est correctement pointwise.  
   **Proposition minimale :** renommer l’encart « Au point \(b=f(a)\) : \((f^{-1})'(b)=1/f'(a)\) ».

3. **[Dérivation:5](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:5>) —** « \(f\) croissante ssi \(f'\ge0\) ».  
   **Diagnostic :** la page ne démontre que \(f'\ge0\Rightarrow f\) croissante. La réciproque, sous hypothèse de dérivabilité, est vraie mais absente. Le glossaire décrit correctement la seule implication démontrée.  
   **Proposition minimale :** remplacer dans la description `f croissante ssi f′ ≥ 0` par `f′ ≥ 0 ⇒ f croissante`.

4. **[Dérivation:171](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:171>) —** « Les deux hypothèses sont indispensables ».  
   **Diagnostic :** Fermat met en jeu un extremum, son intériorité et la dérivabilité. La phrase compte mal et confond nécessité des hypothèses avec fausseté de la réciproque.  
   **Proposition minimale :** « Les rôles ne se confondent pas. Sans extremum, la conclusion peut échouer ; sans intériorité, elle peut échouer au bord ; la dérivabilité est nécessaire pour que \(f'(c)\) soit défini. Enfin, \(x^3\) montre que la réciproque est fausse. »

5. **[Dérivation:196](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:196>) —** « un coin : \(f'=\pm1\) ».  
   **Diagnostic :** cette notation peut laisser entendre que \(f'\) existe aussi au coin, précisément là où la dérivabilité a été retirée.  
   **Proposition minimale :** « \(f'=-1\) sur \(]0,\tfrac12[\), \(f'=1\) sur \(]\tfrac12,1[\), et \(f'\) n’est pas définie en \(\tfrac12\). »

**Passe D : 5 constats.**

---

## Passe E — Auto-contrôle anti-faux-positifs

Relus et non retenus comme constats :

1. Le \(\delta\) de Fermat peut bien être pris \(\le\eta\), en remplaçant le premier rayon par son minimum avec \(\eta\).
2. Les points des deux côtés peuvent être explicitement choisis comme \(c\pm\delta/2\) ; aucun lemme de densité supplémentaire n’est requis.
3. De \(-\varepsilon<f'(c)<\varepsilon\) pour tout \(\varepsilon>0\), on conclut avec \(\varepsilon=|f'(c)|/2\) si \(f'(c)\ne0\).
4. Le cas du minimum de Fermat est une vérification routinière de même nature, adossée au modèle « maximum » nommé et entièrement déroulé.
5. La dichotomie de la preuve de Rolle est exhaustive.
6. Dans la récolte, \(f'\ge0\) sur \(I\) fournit bien la dérivabilité, donc la continuité nécessaire au TAF.
7. La citation de Weierstrass possède un lien précis et annonce explicitement l’absence de preuve sur la page.
8. Le défaut du quotient est conservé comme **frontière** : la continuité déjà disponible suffit, mais le sous-pas local doit être écrit.

**Passe E : 0 constat nouveau.**

---

## Points de style et de maintenance

1. **[Dérivation:10](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:10>) et [Dérivation:13](</home/sfaurite/projets/cqfd/src/pages/maths/partie-v/derivation.mdx:13>) —** `Hypotheses` et `Tournant` sont importés mais jamais employés.  
   **Proposition minimale :** retirer ces deux imports, sauf si le bandeau de dette proposé pour Rolle est justement rendu avec l’un de ces composants.

Aucun constat de style sur le souffle, les images ou le rythme : ils n’entravent pas la rigueur et doivent être conservés.

---

## Seconde boucle A → E

Après reprise intégrale du chapitre et des passages amont :

- Passe A, seconde boucle : 0 nouveau constat.
- Passe B, seconde boucle : 0 nouveau constat.
- Passe C, seconde boucle : 0 nouveau constat.
- Passe D, seconde boucle : 0 nouveau constat.
- Passe E, seconde boucle : 0 nouveau constat.

La boucle est donc stabilisée.

## Priorités

1. **Critique :** déclarer la dette \(AC_\omega\) héritée par Rolle, le TAF et leurs corollaires, et corriger la portée de tous les badges verts concernés.
2. **Critique :** ajouter \(a<b\) à Rolle et au TAF ; expliciter les hypothèses et domaines des règles de somme, produit, chaîne et quotient.
3. **Haute :** démontrer la continuité de \(|x|\) avant de la placer sous badge vert ; corriger le faux argument de nécessité autour de \(x^3\).
4. **Haute :** former le taux, la fonction dérivée et les fonctions auxiliaires par séparation dans leurs ambiants nommés.
5. **Moyenne :** corriger le `ssi` de la description, le titre global de la dérivée d’une réciproque et la notation \(f'=\pm1\).
6. **Basse :** ajouter les badges absents aux résultats notables et nettoyer les imports inutilisés.