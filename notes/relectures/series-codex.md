# Rapport de relecture

## Passe 0 — Provenance

SHA relu : `b03cc6887e3fefa418b9be4ae42981ff1e13c636`.

Fichiers lus, et aucun autre contenu consulté :

- [src/pages/maths/partie-v/series.mdx](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:15) — 247 lignes — premier titre : « Sommer une infinité de termes sans rien inventer ».
- [src/pages/maths/partie-ii/arithmetique-de-n.mdx](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-ii/arithmetique-de-n.mdx:16) — 255 lignes — « Qu’est-ce que 2 + 2 ? ».
- [src/pages/maths/partie-v/suites-limites.mdx](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/suites-limites.mdx:16) — 310 lignes — « L’analyse commence — et elle ne coûte aucun axiome ».
- [src/pages/maths/methodologie.mdx](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/methodologie.mdx:17) — 54 lignes — « Les quatre niveaux ».
- [src/pages/maths/comment-lire.mdx](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/comment-lire.mdx:25) — 100 lignes — « Les encadrés “Hypothèses de départ” ».
- [src/data/maths/glossary.ts](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/data/maths/glossary.ts:12) — 99 lignes — aucun titre Markdown ; première subdivision interne : « Partie I : méthode axiomatique et ensembles ».

Tous les renvois internes du corpus ont une cible locale. Les deux `<Prereq>` de la page conduisent bien aux chapitres portant les outils nommés ; `suites-limites.mdx` annonce réciproquement les séries comme chapitre suivant ; les entrées « Série » et « Nombre e » du glossaire renvoient à la page relue et concordent avec ses annonces. Les deux liens externes présents dans le fichier n’ont pas été ouverts.

Passe 0 : cohérente, analyse autorisée.

## Passe A — Trace des dépendances

Trace exhaustive des preuves :

- A1, somme géométrique finie, lignes 31–45 : sommes partielles, puissances naturelles, distributivité, associativité, opposés, inverse de \(1-q\). Dette signalée au constat 1.
- A2, Bernoulli, lignes 54–60 : loi \(x^{n+1}=x^nx\), compatibilité de l’ordre avec la multiplication positive, distributivité et récurrence. Correct une fois la puissance formée.
- A3, limite de \(q^n\), lignes 64–74 : multiplicativité de la valeur absolue ([suites, ligne 42](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/suites-limites.mdx:42)), archimédianité et \(1/n\to0\) (lignes 54–81), opérations sur les limites (lignes 148–184), gendarmes (lignes 190–206), décalage d’une suite, condition nécessaire du §3. Dette signalée au constat 2.
- A4, \(0{,}999\ldots=1\), lignes 81–93 : série géométrique, retrait du terme initial, multiplication d’une limite par la constante \(9\). Chaîne correcte après formation des séries.
- A5, condition nécessaire, lignes 106–110 : décalage des sommes partielles et différence de deux suites convergentes. La restriction \(n\ge1\) manque, voir constat 6.
- A6, série harmonique, lignes 115–125 : positivité des termes, cardinal du paquet dyadique, inégalité terme à terme, archimédianité, « convergente implique bornée » ([suites, lignes 140–142](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/suites-limites.mdx:140)). Correct hors notation de départ.
- A7, comparaison, lignes 134–144 : positivité \(\Rightarrow\) croissance ; sommation des inégalités ; convergence \(\Rightarrow\) bornitude ; convergence monotone ([suites, lignes 218–237](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/suites-limites.mdx:218)) ; unicité de la limite. La phrase sur \(T=\sup T_n\) condense ces deux derniers sous-pas, mais ils sont disponibles avec la force requise.
- A8, \(\sum1/n^2\), lignes 149–155 : positivité des dénominateurs, inversion de l’ordre, identité de fractions, télescopage, \(1/N\to0\), retrait d’un nombre fini de termes, comparaison. Correct.
- A9, convergence absolue, lignes 166–168 : décomposition positive/négative par cas, comparaison, linéarité des sommes finies, différence de limites. Dette de formation au constat 7.
- A10, existence et bornes de \(e\), lignes 185–196 : factorielle, récurrence, comparaison géométrique, déficit fixe, passage à la limite dans une inégalité, convergence monotone. Dette logique au constat 3 et dette de vocabulaire au constat 5.
- A11, reste de \(e\), lignes 203–215 : identité factorielle, comparaison géométrique, déficit fixe, passage à la limite. Défaut de portée et conséquence numérique incorrectement obtenue, constat 4.
- A12, irrationalité de \(e\), lignes 222–242 : représentation rationnelle, identités factorielles, clôture de \(\mathbb Z\), positivité de \(q!\), estimation du reste, discrétion des entiers. Dernier sous-pas classé « frontière », constat 15.

Les deux résultats cités, Bâle et Riemann, ont chacun un lien précis et relèvent formellement du troisième abri ; leurs problèmes propres sont ceux des termes employés et de la portée, non l’absence matérielle de lien.

1. « la somme finie étant […] définie […] par le théorème de récursion (\(S_0=u_0\), \(S_{n+1}=S_n+u_{n+1}\)) » ([ligne 23](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:23)) → Le théorème amont est énoncé pour \(f(S(n))=h(f(n))\), avec un pas \(h:X\to X\) indépendant du rang. Ici le pas utilise \(u_{n+1}\). La remarque amont sur la récursion par couples ([arithmétique, ligne 42](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-ii/arithmetique-de-n.mdx:42)) n’en forme ni le graphe ni la réduction. C’est une dépendance de force insuffisante → Proposition minimale :

   > Pour ne rien laisser dans les pointillés, prenons \(X=\mathbb N\times\mathbb R\) et formons, par séparation dans \(X\times X\), la fonction  
   > \[
   > H(n,s)=(S(n),\,s+u_{S(n)}).
   > \]
   > La récursion appliquée à \((0,u_0)\) donne une unique fonction \(F:\mathbb N\to X\) ; une récurrence montre que \(F(n)=(n,S_n)\). La suite des sommes partielles est donc bien formée.

2. « la condition nécessaire du §3 fait diverger la série » ([ligne 74](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:74)) → Le badge vert invoque un résultat démontré seulement plus bas, contrairement à l’exigence d’amont. La référence est honnête mais la dette n’est pas encore soldée au point d’usage → Proposition minimale, juste avant le résultat :

   > Rappelons-le dès maintenant : si les sommes partielles \(S_n\) convergent, alors, pour \(n\ge1\), \(u_n=S_n-S_{n-1}\to0\). Ainsi, lorsque \(|q|\ge1\), le terme \(q^n\) ne tend pas vers \(0\), donc la série diverge.

3. « \(e:=\sum_{n=0}^{\infty}1/n!\) » puis « Encore faut-il que cette somme existe » ([lignes 177–181](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:177)), puis des inégalités entre sommes infinies avant « la série converge » ([ligne 190](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:190)) → \(e\) et les sommes infinies sont utilisés avant que leur existence soit acquise. L’argument sous-jacent sur les sommes partielles est bon, mais son ordre rédactionnel ne l’est pas → Proposition minimale :

   > Considérons d’abord la série \(\sum_{n=0}^{\infty}1/n!\) ; si elle converge, nous nommerons sa somme \(e\).  
   > […] Chaque somme partielle est croissante et majorée par \(3\) : elle converge. Nommons \(e\) sa limite. Le passage à la limite dans les bornes ci-dessus donne alors \(2<e<3\).

4. « Pour \(k\ge n+1\) » et \(R_n<1/(n\,n!)\), sans \(n\ge1\), puis « Avec \(n=7\) […] d’où \(e=2{,}71828\ldots\) » ([lignes 203–215](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:203)) → Pour \(n=0\), la raison géométrique vaut \(1\) et \(1/(n\,n!)\) n’est pas défini. Par ailleurs,
   \[
   S_7=2{,}718253968\ldots,\qquad
   S_7+1/(7\cdot5040)=2{,}718282312\ldots ;
   \]
   cet intervalle ne fixe pas la cinquième décimale. Le badge vert couvre donc une conséquence non démontrée → Proposition minimale :

   > Pour \(n\ge1\), […] \(0<R_n<1/(n\,n!)\). Comme \(1/(n\,n!)\le1/n\to0\), cet encadrement donne autant de précision que l’on veut. Avec \(n=9\) :
   > \[
   > R_9<\frac1{9\cdot362880}<4\cdot10^{-7},
   > \qquad
   > \sum_{k=0}^{9}\frac1{k!}=2{,}7182815\ldots,
   > \]
   > d’où \(e=2{,}71828\ldots\).

Passe A : 4 constats.

## Passe B — Formations ensemblistes

5. Les puissances \(q^n\) sont employées dès [la ligne 31](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:31), et \(n!\) dès [la ligne 179](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:179) → Ni la puissance réelle d’exposant naturel ni la factorielle ne sont définies ou formées dans le corpus. Le glossaire dit seulement que la récursion « autorise […] la factorielle » ; ce n’est ni une définition ni une formation → Propositions minimales, avec badges bleus pour les définitions :

   > Pour \(q\in\mathbb R\), la puissance naturelle est l’unique suite définie par \(q^0:=1\) et \(q^{n+1}:=q^nq\). Son pas \(x\mapsto xq\) est la fonction \(\{(x,y)\in\mathbb R^2:y=xq\}\), formée par séparation.
   >
   > La factorielle est l’unique suite obtenue en faisant évoluer le couple \((n,r)\) par \((n,r)\mapsto(S(n),rS(n))\), à partir de \((0,1)\) ; on note \(n!\) sa seconde coordonnée.

6. « \(0\le|q|^n<1/(nh)\) » ([ligne 66](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:66)), « \(S_{n-1}\to S\) » ([ligne 106](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:106)), « \(\sum1/n\) » ([ligne 115](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:115)) → Le premier majorant et \(S_{n-1}\) ne sont pas définis à \(n=0\), tandis que la convention initiale des séries commence précisément au rang \(0\). Les domaines de \(q\), \(M\), \(n\) et \(k\) restent souvent implicites → Proposition minimale :

   > Pour \(q\in\mathbb R\) et \(n\ge1\), […]  
   > Pour \(n\ge1\), la suite décalée \(S_{n-1}\) tend elle aussi vers \(S\).  
   > Considérons \(\sum_{n=1}^{\infty}1/n\).  
   > Dans le théorème de comparaison : « deux suites réelles, pour tout \(n\in\mathbb N\) ».  
   > Dans le contrôle du reste : « pour \(n\in\mathbb N\), \(n\ge1\), et \(k\in\mathbb N\), \(k\ge n+1\) ».

7. « \(u_n^+=\max(u_n,0)\) » et « en réordonnant ses termes » ([lignes 168–170](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:168)) → Le maximum binaire n’a pas été défini comme fonction ; un réordonnement n’est ni défini comme permutation ni formé. Des outils plus sobres sont disponibles → Proposition minimale :

   > Posons
   > \[
   > u_n^+:=\frac{|u_n|+u_n}{2},
   > \qquad
   > u_n^-:=\frac{|u_n|-u_n}{2}.
   > \]
   > Alors \(u_n=u_n^+-u_n^-\) et \(0\le u_n^\pm\le|u_n|\), par les deux cas de signe.
   >
   > Réordonner signifie choisir une bijection \(\sigma:\mathbb N\to\mathbb N\) et considérer la série \(\sum_{n=0}^{\infty}u_{\sigma(n)}\).

8. « un développement décimal est la série de ses chiffres » ([ligne 81](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:81)) et « \(R_n=\sum_{k=n+1}^{\infty}1/k!\) » ([ligne 203](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:203)) → La première phrase définit implicitement toute une famille de développements sans former la suite des chiffres ni démontrer la convergence générale. La seconde introduit une famille de queues à borne variable sans la ramener à la fonction des sommes partielles → Proposition minimale :

   > Pour la seule écriture qui nous occupe, posons
   > \[
   > 0{,}999\ldots:=\sum_{n=1}^{\infty}\frac9{10^n};
   > \]
   > cette série converge puisqu’elle est géométrique.
   >
   > Pour \(n\ge1\), posons \(R_n:=e-\sum_{k=0}^{n}1/k!\). Les sommes partielles montrent aussitôt que \(R_n=\sum_{k=n+1}^{\infty}1/k!\).

Passe B : 4 constats.

## Passe C — Contrat des badges

9. Les badges verts des lignes [45](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:45), 74, 93, 110, 125, 144, 155, 172, 196, 215 et 242 reposent tous sur au moins une des suites, puissances ou factorielles non formées ci-dessus → En l’état, leurs preuves ne sont pas des preuves ZF complètes : une propriété structurelle indispensable manque. C’est la violation la plus grave du contrat vert. La correction n’est pas de changer la couleur d’un théorème vrai, mais de solder les formations des constats 1, 5 et 8 avant de conserver le vert → Proposition minimale :

   > Une fois les graphes de la somme partielle, de la puissance et de la factorielle formés comme ci-dessus, conserver les badges verts ; avant cela, ils sur-vendent la portée réellement démontrée.

10. L’encart « L’inégalité de Bernoulli (par récurrence) » ([lignes 52–60](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:52)) → Il démontre un théorème notable mais ne porte aucun badge, contrairement à la facture du reste du chapitre → Proposition minimale à la fin de l’encart :

   > <Badge niveau="demontre">Démontré par récurrence, après formation des puissances naturelles.</Badge>

11. Le `<Resultat>` affiche simultanément « \(e:=\sum1/n!\) » et \(2<e<3\), sous un unique badge vert qui reconnaît que « nommer cette somme \(e\) est une définition » ([lignes 192–196](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:192)) → Faute taxonomique explicite : la définition est bleue, seuls l’existence, la convergence et l’encadrement sont verts → Proposition minimale :

   > <Badge niveau="admis">Définition : la somme désormais construite est nommée \(e\).</Badge>  
   > <Badge niveau="demontre">La série converge et sa somme vérifie \(2<e<3\).</Badge>

12. Badge vert « \(\sum1/n^2=\pi^2/6\) », immédiatement suivi de « nous n’avons encore ni \(\pi\) » ([ligne 160](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:160)) → La référence est précise, mais l’énoncé n’est pas encore formé dans le vocabulaire du cours : le glossaire ne définit \(\pi\) que par un renvoi futur à l’exponentielle. Un lien ne donne pas rétroactivement un sens interne au symbole → Proposition minimale :

   > <Badge niveau="demontre">Annonce citée : une fois \(\pi\) construit plus loin, un théorème d’Euler identifiera cette somme à \(\pi^2/6\). Ce résultat n’est pas utilisé ici. [référence]</Badge>

13. « il faudrait de l’ordre de \(10^{43}\) termes […] — un fait […] que nous ne prouverons donc pas ici » ([ligne 128](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:128)) → Affirmation quantitative notable, expressément non démontrée, sans badge ni référence. Elle n’entre dans aucun des trois abris → Proposition minimale :

   > Sa divergence est d’une lenteur vertigineuse ; le logarithme, une fois construit, permettra de la quantifier.

Passe C : 5 constats.

## Passe D — Vocabulaire et cohérence

Les termes « somme partielle », « série », « télescopage », « convergence absolue », « semi-convergente », « reste », « archimédien » et « convergence monotone » sont définis localement ou en amont. Les dettes `n!`, puissance, `max`, réordonnement et \(\pi\) sont déjà recensées aux passes B et C. Les entrées « Série » et « Nombre e » du glossaire ne servent pas artificiellement de définitions amont puisqu’elles renvoient précisément à la page relue.

14. Les notations « \(\sum q^n\) » ([ligne 72](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:72)), « \(\sum1/n\) » (ligne 115), « \(\sum1/n^2\) » (ligne 153), « \(\sum u_k=\sum u_k^+-\sum u_k^-\) » (ligne 168) et « \(\sum(-1)^{n+1}/n\) » (ligne 170) omettent leurs bornes → La convention initiale commence au rang \(0\), si bien que deux de ces écritures contiennent littéralement \(1/0\). La même lettre \(S_n\) désigne successivement des sommes commençant à \(0\) puis à \(1\). Enfin \(\mathbb N^*\), ligne 222, n’est pas défini dans le corpus → Proposition minimale :

   > Écrire partout les bornes : \(\sum_{n=0}^{\infty}q^n\), \(\sum_{n=1}^{\infty}1/n\), \(\sum_{n=1}^{\infty}1/n^2\), et, pour les sommes partielles,
   > \[
   > \sum_{k=0}^{n}u_k
   > =\sum_{k=0}^{n}u_k^+-\sum_{k=0}^{n}u_k^-.
   > \]
   > Remplacer \(\mathbb N^*\) par \(\mathbb N\setminus\{0\}\), ou le définir.

Passe D : 1 constat.

## Passe E — Auto-contrôle anti-faux-positifs

15. **Frontière.** « Aucun entier n’habite entre \(0\) et \(1\) » ([ligne 236](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:236)) → Le passage complet ne donne pas la caractérisation des éléments positifs de \(\mathbb Z\), et le chapitre qui construit \(\mathbb Z\) n’appartient pas au corpus autorisé. Le fait est probablement disponible plus tôt, mais sa force exacte n’est pas certifiable ici → Proposition minimale :

   > Comme \(x\in\mathbb Z\) et \(x>0\), la caractérisation déjà démontrée des entiers positifs donne \(x\in\mathbb N\setminus\{0\}\), donc \(x\ge1\), contradiction avec \(x<1\).

   Cette phrase doit recevoir un `<Prereq>` exact si la caractérisation n’est pas redémontrée localement.

16. **Frontière.** « \(\sum u_n\) est absolument convergente si […] Alors \(\sum u_n\) converge », sous le badge vert final « Le premier énoncé est démontré » ([lignes 166–172](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:166)) → Le badge peut être lu comme portant seulement sur l’implication, mais « premier énoncé » laisse la définition dans sa portée visuelle. Pour supprimer toute ambiguïté taxonomique → Proposition minimale :

   > <Badge niveau="admis">Définition de la convergence absolue.</Badge>  
   > […]  
   > <Badge niveau="demontre">L’implication « absolument convergente \(\Rightarrow\) convergente » est démontrée ci-dessus.</Badge>

17. **Frontière.** « comme \(\sum (-1)^{n+1}/n\) » dans l’exemple de série semi-convergente ([ligne 170](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:170)) → La convergence conditionnelle de cette série n’est pas démontrée dans le corpus. Le lien final vise le théorème de réarrangement, mais le badge ne dit pas explicitement que la référence couvre aussi cet exemple → Proposition minimale : supprimer la parenthèse, ou écrire « exemple classique, cité dans la même référence ».

18. **Frontière.** « Voici la seconde preuve du cours » et « première irrationalité analytique » ([lignes 218–242](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:218)) → Ce compte global ne peut pas être vérifié dans le corpus imposé. Rien dans les fichiers lus ne le contredit, mais rien ne le certifie → Proposition minimale :

   > Voici une nouvelle preuve d’irrationalité, d’une autre nature : analytique plutôt qu’arithmétique.

Faux positifs écartés après relecture :

- La convergence des suites constantes se déduit directement de la définition avec \(N=0\) : aucun lemme supplémentaire n’est nécessaire.
- Le décalage fini d’une suite est déjà modélisé dans `suites-limites.mdx`, ligne 267, et se redémontre immédiatement en décalant le rang.
- Dans la comparaison, \(T=\sup T_n\) se récupère bien par « convergente donc bornée », convergence monotone et unicité.
- Les deux passages au strict des lignes 190 et 211 utilisent explicitement un déficit fixe : ils sont corrects.

Passe E : 4 constats, tous signalés « frontière ».

## Points de style, regroupés

19. « six siècles avant les \(\varepsilon\) » ([ligne 125](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:125)) → Les seules dates internes donnent environ 1350 contre 1817–1870, soit environ cinq siècles → « près de cinq siècles avant la formalisation \(\varepsilon\)–\(N\) ».

20. « va nous servir à bien plus » ([ligne 215](/tmp/claude-1001/-home-sfaurite-projets-cqfd/0bd7084e-890d-460b-bd4a-c4c3d78586c3/scratchpad/codex-frozen/src/pages/maths/partie-v/series.mdx:215)) → Annonce vague, alors que l’usage visible est immédiat et précis → « et va servir, dès l’encart suivant, à prouver l’irrationalité de \(e\) ».

## Boucle de stabilisation

Après réintégration de l’absence de badge sur Bernoulli, une nouvelle boucle complète n’a produit aucun constat supplémentaire :

- passe A, boucle finale : 0 nouveau constat ;
- passe B, boucle finale : 0 ;
- passe C, boucle finale : 0 ;
- passe D, boucle finale : 0 ;
- passe E, boucle finale : 0.

## Priorités

1. **Critique — contrat vert :** former réellement la suite des sommes partielles, les puissances et la factorielle avant de conserver les badges verts concernés.
2. **Critique — correction mathématique :** réparer l’argument décimal au rang \(7\), restreindre l’estimation à \(n\ge1\), et remettre la construction de \(e\) dans l’ordre logique.
3. **Haute — taxonomie :** séparer le bleu de la définition de \(e\) du vert de sa convergence ; ajouter le badge de Bernoulli ; reformuler le badge employant \(\pi\) encore indéfini.
4. **Haute — domaines :** expliciter tous les indices de départ, particulièrement les séries contenant \(1/n\), et former \(R_n\), les parties positive/négative et les réordonnements.
5. **Moyenne :** supprimer ou référencer le chiffre \(10^{43}\), puis solder les quatre points « frontière ».
6. **Basse :** corriger les deux formulations de style.

Aucune modification n’a été apportée au dépôt.