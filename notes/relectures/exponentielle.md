# Relecture — chapitre 23 « L'exponentielle, π et la formule d'Euler »

Fichier relu : `src/pages/maths/partie-v/exponentielle.mdx`.
Méthode : cinq passes (A trace des dépendances, B formations ensemblistes, C contrat des
badges, D vocabulaire et cohérence, E auto-contrôle anti-faux-positifs), bouclées jusqu'à
épuisement. Corrections ciblées uniquement, dans la voix du cours.

---

## Passe 0 — Provenance

SHA du dépôt : `2330a69723d903d1a4b48e2871bb4980e58bb811` (branche main, arbre propre).

Fichiers lus (chemin · lignes · premier titre de section) :

| Fichier | Lignes | Premier titre |
|---|---|---|
| `src/pages/maths/partie-v/exponentielle.mdx` | 253 | « La définition qui contient tout » |
| `src/pages/maths/partie-v/series.mdx` (ch. 19) | 247 | « Sommer une infinité de termes sans rien inventer » |
| `src/pages/maths/partie-ii/complexes.mdx` (ch. 9) | 206 | « Le scandale des “imaginaires” » |
| `src/pages/maths/partie-v/suites-limites.mdx` (ch. 18) | 310 | « L'analyse commence — et elle ne coûte aucun axiome » |
| `src/pages/maths/partie-v/continuite.mdx` (ch. 20) | 259 | « Une fonction n'est pas un dessin » |
| `src/pages/maths/partie-v/derivation.mdx` (ch. 21) | 234 | « La pente d'un instant » |
| `src/pages/maths/partie-ii/reels-dedekind.mdx` (ch. 8) | 395 | « Le dernier pas : combler les trous de ℚ » |
| `src/pages/maths/partie-iii/diagonale-cantor.mdx` (ch. 12) | 163 | « Tout serait-il dénombrable ? » |
| `src/pages/maths/methodologie.mdx` | 54 | « Les quatre niveaux » |
| `src/pages/maths/comment-lire.mdx` | 100 | « Les encadrés “Hypothèses de départ” » |
| `src/data/maths/glossary.ts` | 99 | (données ; première entrée : « Axiome ») |

Cohérence d'ensemble vérifiée, dans les deux sens :

- Numérotation : la page cite ch. 8/9/12/18/19/20/21 ; ces numéros concordent avec l'ordre
  des répertoires et avec les usages croisés en amont (ch. 18 appelle arithmetique
  « chapitre 15 », ch. 20 appelle groupes « chapitre 14 », ch. 21 annonce « le logarithme
  (chapitre 23) » — et la synthèse (ch. 27, l. 68) attribue bien e^{iπ}+1=0 au
  « 23 · exponentielle »). « Vingt-deux chapitres nous mènent ici » (l. 19) : exact.
- Renvois aval tenus : l'anticipation du ch. 9 (« Ils seront définis par des séries, et π
  construit, au chapitre “L'exponentielle, π et la formule d'Euler” ») est honorée ; les
  annonces des ch. 20 et 21 (« l'exponentielle et le logarithme (chapitre 23) feront un
  usage constant » ; « ressort du logarithme ») sont honorées ; la dette « racine carrée du
  module » du ch. 9 est bien soldée au ch. 20, comme la page le dit (l. 35).
- « le binôme — qui n'a pas encore été démontré dans ce cours » (l. 64) : vérifié par
  recherche sur tout `src/pages/maths` — aucune autre occurrence de « binôme » ; le mini-lemme
  des sous-suites revendique « utilisé deux fois » : exact (l. 161 et l. 203).
- Glossaire : les entrées « Exponentielle » et « Formule d'Euler » renvoient vers la page
  relue (elles ne comptent donc pas comme définitions amont) ; leur contenu concorde avec la
  page. Aucune incohérence bloquante : l'analyse peut commencer.

---

## Passe A — Trace des dépendances

**A1. Mertens : deux sous-pas jamais établis, sous le badge qui porte l'équation
fonctionnelle.**
l. 108 : « Les sommes complètes sont finies (convergence absolue), et les *queues*
$\sum_{k\gt N/2}|a_k|$ tendent vers $0$. »
Diagnostic : (i) « la queue d'une série convergente tend vers 0 » n'est démontré nulle part
— ni aux ch. 18/19, ni ici (le ch. 19 ne contrôle que des restes particuliers) ; (ii) la
majoration affichée domine une somme *finie* sur $\{k,j\le N,\ k+j\gt N\}$ par deux produits
de sommes *de séries* — le pas « toute somme finie de termes positifs est majorée par la
somme de sa série, facteur par facteur » est tacite. L'équation fonctionnelle (Resultat
l. 80-86, badge vert) repose intégralement sur cet encart : tant que ces deux pas ne sont pas
au sol, la preuve n'est pas « correcte », elle est suspendue.
Proposition minimale (à insérer après « tendent vers $0$ ») : « — deux mots pour chacun de
ces pas : la queue $\sum_{k\gt m}|a_k|$ vaut $S - S_m$, différence de la somme et de la somme
partielle des modules, et $S_m \to S$ (opérations du chapitre 18) ; et chaque somme finie de
termes positifs est majorée par la somme de sa série (c'est leur sup, chapitre 19), appliqué
facteur par facteur pour dominer la zone $k+j\gt N$ par les deux produits affichés. » (Voir
C1 pour l'alignement du badge.)

**A2. L'inventaire du transport est faux sur un point : la convergence absolue.**
l. 41 : « opérations sur les limites, unicité, convergence absolue, comparaison, produit de
suites… tout se transporte à $\mathbb{C}$, mot pour mot. »
Diagnostic : la preuve du ch. 19 §5 (« convergence absolue ⇒ convergence ») passe par
$u_n^{+} = \max(u_n, 0)$ — l'ordre de $\mathbb{R}$, qui n'a aucun sens dans $\mathbb{C}$ :
elle ne se transporte *pas* mot pour mot. La page le sait d'ailleurs : l'encart suivant
(l. 46) redémontre la version complexe par les coordonnées. Quant à « comparaison », c'est un
théorème sur les séries réelles positives : il n'a rien à voyager. L'inventaire est l'unique
abri du badge vert du transport ; il doit être exact.
Proposition : « opérations sur les limites, unicité, produit de suites… tout se transporte à
$\mathbb{C}$, mot pour mot. (La convergence absolue, elle, tenait à l'ordre de $\mathbb{R}$
par ses parties positives : sa version complexe passe par les coordonnées — c'est l'étape 1
de l'encart suivant. Et la comparaison, affaire de séries réelles, n'a pas à voyager.) »

**A3. $\sin(\pi/2) \gt 0$ : la stricte croissance s'arrête juste avant le point voulu.**
l. 224 : « Donc $\sin'=\cos\gt 0$ sur $[0,\pi/2[$ : $\sin$ y est strictement croissante
(chapitre 21). Comme $\sin 0=0$, on a $\sin(\pi/2)\gt 0$ ».
Diagnostic : la croissance stricte est acquise sur $[0,\pi/2[$ — intervalle qui ne contient
pas $\pi/2$. Elle donne $\sin \gt 0$ sur $]0,\pi/2[$, mais rien au bord : le raccord manque
(et l'on ne peut pas prendre un point-témoin fixe comme $1$, car on ne sait de $m = \pi/2$
que $m \in \left]0,2\right[$).
Proposition : « Donc $\sin' = \cos \ge 0$ sur $[0,\pi/2]$ *tout entier* ($\cos(\pi/2)=0$) :
$\sin$ y est croissante (chapitre 21), et strictement sur $[0,\pi/2[$ où $\cos \gt 0$. Comme
$\sin 0 = 0$, on a $\sin(\pi/4) \gt 0$, puis $\sin(\pi/2) \ge \sin(\pi/4) \gt 0$, donc
$\sin(\pi/2) = +1$. »

**A4. L'inégalité triangulaire des séries, utilisée deux fois, jamais démontrée.**
l. 120 : « $|\exp(h)-1| = \big|\sum_{n\ge 1}h^n/n!\big| \le \sum_{n\ge 1}|h|^n/n!$ » (et de
même l. 128).
Diagnostic : $|\sum w_n| \le \sum |w_n|$ pour une série est un énoncé neuf — ni établi aux
ch. 18/19 (qui n'énoncent la triangulaire que pour deux termes), ni couvert par le transport
(qui transporte des théorèmes existants). Deux lignes suffisent, mais elles manquent.
Proposition (au premier usage, en incise) : « — la triangulaire passe aux séries : chaque
somme partielle vérifie $|S_N| \le \sum_{n\le N}|w_n| \le \sum_{n\ge 1}|w_n|$ (récurrence sur
la triangulaire, puis le sup du chapitre 19), et $|S| \le |S - S_N| + |S_N|$ donne
l'inégalité à la limite (passage à la limite dans les inégalités) — ».

**A5. Module et valeur absolue sur l'axe réel : la coïncidence fondatrice n'est jamais
énoncée.**
l. 35 : « $z_n \to z$ signifie $|z_n - z| \to 0$ — une suite *réelle*, celle du chapitre 18
— où $|\cdot|$ est le module du chapitre 9 ».
Diagnostic : tout le va-et-vient réel/complexe du chapitre — $\exp(x)$ réel pour $x$ réel,
$\exp(1) = e$ (l. 60), $|z^n/n!| = |z|^n/n!$ (l. 46), $\cos\theta$, $\sin\theta$ réels,
continuité de $\cos$ comme fonction réelle (l. 209) — suppose $|(x,0)| = |x|$ : le module
d'un réel plongé est sa valeur absolue. Jamais dit. Même famille de micro-faits utilisés sans
énoncé : $|\bar w| = |w|$ (nécessaire à $|z\bar w| = |z||w|$, l. 37, et à l'« isométrie »,
l. 174) et $|i| = 1$ (l. 39, affirmé sans calcul).
Proposition (une phrase dans l'encart l. 33-43) : « Sur l'axe réel, module et valeur absolue
coïncident : $N((x,0)) = x^2$, et l'unique racine positive de $x^2$ est $|x|$ (chapitre 20)
— une suite réelle converge donc dans $\mathbb{C}$ exactement comme au chapitre 18. Notons
au passage $N(\bar w) = \bar w \overline{\bar w} = \bar w w = N(w)$ et $N(i) = 1$, d'où
$|\bar w| = |w|$ et $|i| = 1$. »

**A6. « $|h|\exp(|h|)\to 0$ » : la borne de $\exp(|h|)$ près de $0$ est tacite.**
l. 122 : « Quand $h\to 0$, $|h|\exp(|h|)\to 0$, donc $\exp(h)\to 1=\exp(0)$. »
Diagnostic : il faut borner $\exp(|h|)$ au voisinage de $0$ — la croissance de $\exp$ n'est
établie que *plus bas* (et via la dérivée, qui dépend de cette majoration : l'ordre des
raisons interdit de l'invoquer ici). La comparaison terme à terme la remplace en une ligne.
Proposition : « — pour $|h| \le 1$, la comparaison terme à terme donne
$\exp(|h|) \le \exp(1) = e$ (chaque $|h|^n \le 1$, et le passage à la limite dans les
inégalités), donc $|h|\exp(|h|) \le e\,|h| \to 0$ — ».

**A7. Binôme : l'énoncé promet plus que la preuve écrite.**
l. 67 : « Pour $a,b$ dans un anneau commutatif et $n\in\mathbb{N}$, $(a+b)^n = \sum
\binom{n}{k}a^k b^{n-k}$, avec $\binom{n}{k}=\frac{n!}{k!(n-k)!}$. »
Diagnostic : dans un anneau commutatif quelconque, la formule factorielle (une division) n'a
pas de sens, et l'action des coefficients entiers sur un élément d'anneau ($m \cdot x$ comme
somme itérée, avec ses compatibilités) est tacite ; l'identité de Pascal est prouvée « par
mise au même dénominateur », donc dans $\mathbb{Q}$. Le seul usage du chapitre est
$\mathbb{C}$, où tout est licite.
Proposition minimale : « Pour $a,b$ dans $\mathbb{C}$ — ou tout corps contenant $\mathbb{Q}$
— et $n\in\mathbb{N}$… ».

**A8. « cos > 0 sur $[0,\pi/2[$ » : une dichotomie compressée.**
l. 224 : « sinon $\cos$ y prendrait une valeur négative et, continue avec $\cos 0=1\gt 0$,
s'annulerait par le TVI *avant* $\pi/2$ — contredisant la minimalité. »
Diagnostic : la négation de « $\cos \gt 0$ » est « $\cos \le 0$ quelque part » ; le cas
« $= 0$ » ne passe pas par le TVI — c'est directement un zéro positif avant $\pi/2$, qui
contredit la minimalité. Le texte saute ce cas.
Proposition : « sinon $\cos$ y prendrait une valeur négative *ou nulle* — nulle : voilà un
zéro positif avant $\pi/2$ ; négative : continue avec $\cos 0 = 1 \gt 0$, le TVI en
fournirait un — contredisant dans les deux cas la minimalité. »

**A9. La dette du chapitre 9 : les formules d'addition ne sont pas soldées, et
« esquissé » ne renvoie à rien.**
l. 250 : « Que ce paramétrage recouvre *tout* le cercle exactement une fois par tour demande
encore un argument (surjectivité et injectivité sur $[0,2\pi[$), esquissé mais entièrement
fondé sur ce chapitre ».
Diagnostic : (i) aucune esquisse de cet argument ne figure sur la page — « esquissé » est
factuellement faux ; (ii) l'emprunt effectif de l'anticipation du ch. 9, ce sont les
*formules d'addition* de $\cos$ et $\sin$ (« la définition du produit reproduit exactement
les formules d'addition ») — or elles ne sont dérivées nulle part au ch. 23, alors qu'elles
tombent en une ligne de l'équation fonctionnelle.
Proposition : ajouter, avant la périodicité : « D'abord, les formules d'addition
qu'anticipait le chapitre 9 tombent en une ligne : $e^{i(\theta+\theta')} =
e^{i\theta}e^{i\theta'}$, et l'on sépare parties réelle et imaginaire —
$\cos(\theta+\theta') = \cos\theta\cos\theta' - \sin\theta\sin\theta'$ et
$\sin(\theta+\theta') = \sin\theta\cos\theta' + \cos\theta\sin\theta'$. » ; et remplacer
« esquissé mais entièrement fondé sur ce chapitre » par « que nous ne déroulons pas — les
outils de ce chapitre y suffisent, mais tant qu'il n'est pas écrit, c'est une annonce ».

**A10 (frontière). La chaîne héritée de choix dénombrable n'est pas signalée, et la clôture
la contredit presque.**
l. 253 : « depuis les seuls axiomes de ZF, sans jamais ajouter d'hypothèse, nous avons bâti
suites, séries, continuité, dérivée, intégrale ».
Diagnostic : la stricte croissance par $f' \gt 0$ (ch. 21) passe par le TAF ← Rolle ← bornes
atteintes (ch. 20), dont la preuve *adoptée* porte une dette AC$_\omega$ déclarée au ch. 20
et renvoyée au ch. 25. L'injectivité d'$\exp$ (l. 138) et surtout le signe de $\sin(\pi/2)$
(l. 224) — donc l'identité d'Euler telle que démontrée — en héritent. La dette a été
déclarée à son lieu de contraction, conformément au contrat ; mais la phrase de clôture
« sans jamais ajouter d'hypothèse » gomme la nuance. (Outil plus sobre, au passage : la
stricte croissance d'$\exp$ se prouve sans dérivée — $\exp(y)-\exp(x) =
\exp(x)(\exp(y-x)-1) \gt 0$ car $\exp(t) \ge 1+t \gt 1$ pour $t \gt 0$ — mais le signe de
$\sin(\pi/2)$, lui, garde la route du TAF.)
Proposition minimale : « sans jamais ajouter d'hypothèse — aux dettes de choix dénombrable
près, contractées au chapitre 20 et soldées au chapitre 25 — ».

**A11 (frontière). « $h \to 0$ » pour $h$ complexe n'est pas défini par le cadre.**
l. 118-122 : « Pour tout $h$ (réel ou complexe), […] Quand $h\to 0$, […] $\exp(h)\to 1$ ».
Diagnostic : l'encart l. 35 ne définit limites, continuité et dérivées que pour les
*fonctions d'une variable réelle* ; une limite le long d'un $h$ complexe n'existe pas dans le
cours. Tous les usages effectifs sont sains (les limites ne sont prises que le long de
paramètres réels ; pour l'argument complexe on n'utilise que les *majorations*, l. 209 et
l. 224), mais la phrase telle quelle invite une lecture hors-cadre.
Proposition : une incise : « (les majorations valent pour $h$ complexe ; les limites, elles,
ne seront jamais prises que le long d'un paramètre réel — le seul cas que notre cadre
définit) ».

**Passe A : 11 constats (dont 2 frontière).**

---

## Passe B — Formations ensemblistes

**B1. Le « mot de charpente » manque : ni puissances complexes, ni sommes partielles, ni
graphes de $\exp$, $\cos$, $\sin$, $\ln$.**
l. 27 : « $\exp(z) := \sum_{n=0}^{\infty} z^n/n!$ » ; l. 212 : « Soit $Z := \{x\gt 0 :
\cos x = 0\}$ ».
Diagnostic : le chapitre manipule $z^n$ (jamais défini pour $z$ complexe — le ch. 12 ne le
fait que pour $\mathbb{Q}$), des sommes partielles complexes (théorème de récursion, version
à rang), la convention $z^0 := 1$ (qui fait vivre $\exp(0)=1$ et $\cos 0 = 1$), puis parle
des *fonctions* $\exp$, $\cos$, $\sin$, $\ln$ (continuité, séparation de $Z$ avec $\cos$ en
paramètre) sans jamais former leurs graphes — contraste net avec le scrupule des ch. 8
(« Mot de charpente ») et 12 (graphe de $J$). Tout est routinier, mais la maison a
l'habitude de le dire une fois.
Proposition (un « mot de charpente » unique, après l'encart l. 43) : « Mot de charpente, une
fois pour toutes : les puissances $z^n$ s'entendent au sens du théorème de récursion
($z^0 := 1$, $z^{n+1} := z^n \cdot z$, le pas “$\cdot\,z$” étant une fonction de
$\mathbb{C}$ dans $\mathbb{C}$ — graphe par séparation dans $\mathbb{C}\times\mathbb{C}$),
de même les sommes partielles (version à rang, chapitre 5) ; et les graphes de $\exp$,
$\cos$, $\sin$ se forment par séparation dans les produits cartésiens appropriés — univoques
par unicité de la limite (chapitre 18, transportée), totaux par la convergence partout ;
celui de $\ln$ est le graphe renversé de $\exp$. »

**B2 (frontière). Mertens : les sommes sur des ensembles d'indices doubles.**
l. 104 : « $C_N=\sum_{n=0}^N c_n = \sum_{k+j\le N}a_k b_j$ ».
Diagnostic : les sommes indexées par $\{(k,j) : k+j \le N\}$ ne relèvent des sommes finies du
ch. 5 (récursion le long de $\mathbb{N}$) qu'une fois lues comme sommes itérées ; c'est le
cœur des « détails d'indices » que l'encart déclare routiniers — un demi-mot les rangerait.
Proposition : « (les sommes sur $k+j\le N$ se lisent $\sum_{k\le N}\sum_{j\le N-k}$ — sommes
finies du chapitre 5) ».

**Passe B : 2 constats (dont 1 frontière).**

---

## Passe C — Contrat des badges

**C1. Mertens : le titre dit « esquisse », le badge dit « assemblage complet » — et aucun
des trois abris n'est pleinement tenu.**
l. 103 : « Le théorème de Mertens : esquisse honnête » ; l. 108 : « <Badge
niveau="demontre">Théorème classique, démontré ; assemblage complet donné, détails d'indices
signalés comme routiniers.</Badge> »
Diagnostic : contradiction interne titre/badge. Au regard du contrat : la preuve n'est pas
déroulée en entier (cf. A1) ; « routinier » n'est pas adossé à un modèle nommé pour les pas
manquants ; et contrairement à toutes les autres citations du cours (Bâle, Riemann,
Weierstrass, d'Alembert–Gauss, Lindemann), aucune référence précise n'est fournie. C'est le
badge qui soutient l'équation fonctionnelle : constat le plus lourd du chapitre.
Proposition : appliquer A1 (les deux pas manquants tiennent en trois lignes), puis réaligner
le badge : « Majoration-clé et bornes de queue déroulées ci-dessus ; les regroupements de
sommes finies restent routiniers, sur le modèle des réindexations du binôme. » — ou, si l'on
préfère l'abri de la citation, ajouter une référence précise en sus.

**C2. Badge bleu l. 148 : deux théorèmes logés dans une définition.**
l. 148 : « <Badge niveau="admis">Définition qui étend les puissances rationnelles ;
$2^{\sqrt2}$ existe désormais. Pour $x$ entier, l'équation fonctionnelle redonne le produit
itéré.</Badge> »
Diagnostic : « étend les puissances rationnelles » et « redonne le produit itéré » sont des
énoncés démontrables — le premier n'est même pas esquissé (il faut
$(\exp(\tfrac pq \ln a))^q = \exp(p\ln a)$ puis l'unicité de la racine positive, ch. 20). Le
bleu doit porter la seule définition.
Proposition : garder le bleu pour « $a^x := \exp(x\ln a)$ » et ajouter dans le texte : « Pour
$x = p/q$, l'équation fonctionnelle donne $(a^{p/q})^q = \exp(p \ln a) = a^p$, et l'unicité
de la racine $q$-ième positive (chapitre 20) identifie $a^{p/q}$ à la racine du lycée ; pour
$x$ entier, même jeu. <Badge niveau="demontre">Compatibilité avec les puissances d'avant —
deux lignes par l'équation fonctionnelle.</Badge> »

**C3. Badge bleu l. 156 : la convergence de $\cos$ et $\sin$ est un théorème.**
l. 156 : « <Badge niveau="admis">Définitions : deux séries absolument convergentes partout
(même majoration géométrique), réelles pour $\theta$ réel.</Badge> »
Diagnostic : la convergence (et la réalité des valeurs) se démontrent ; les loger dans le
badge de définition brouille la taxonomie, alors que l'abri « modèle de même nature
déroulé » existe (l'encart de convergence d'$\exp$).
Proposition : scinder — bleu : « Définitions : nous nommons ces deux séries. » ; vert :
« Convergence absolue partout par la même domination géométrique que $\exp$ (modèle déroulé
plus haut) ; valeurs réelles pour $\theta$ réel — sommes partielles réelles, limite réelle
par coordonnées. »

**C4. La triangulaire complexe et l'équivalence coordonnées n'ont pas de badge.**
l. 37-39 : les deux lemmes se terminent (« $\square$ ») sans badge ; le seul badge de
l'encart (l. 41) ne parle que du transport. Or la description (l. 5) met en avant
« inégalité triangulaire complexe DÉMONTRÉE » — une affirmation notable doit porter sa
pastille (comment-lire).
Proposition : après le $\square$ de l. 37 : « <Badge niveau="demontre">Triangulaire complexe
démontrée depuis les règles du conjugué et la multiplicativité — le lemme dont toutes les
majorations du chapitre dépendent.</Badge> » (au besoin, un jumeau pour l'équivalence).

**C5 (frontière). « $\pi \approx 3{,}14159$ » : la valeur affichée ne relève d'aucun abri.**
l. 219 : « Les mêmes séries, poussées assez loin, donnent $\pi\approx 3{,}14159$. <Badge
niveau="demontre">Calculable *en principe* […] pas sur des décimales vérifiées ici.</Badge> »
Diagnostic : le badge cadre honnêtement sa portée (la méthode, pas les décimales) — et la
méthode est effectivement fondée (l'encart $\cos 2$ est le modèle du reste alterné contrôlé,
la dichotomie vit sur le TVI). Mais les cinq décimales imprimées restent, elles, sans abri.
Signal, pas exigence : une référence précise (ou un « $\approx 3{,}14$ » assumé comme
annonce) fermerait la porte.

**C6 (frontière). « La dette géométrique du chapitre 9, soldée » : le titre survend.**
l. 249 : titre de l'encart ; l. 5 : « la géométrie du cercle retrouvée ».
Diagnostic : l'encart concède lui-même que le recouvrement du cercle, la longueur d'arc,
l'aire et les angles restent à établir. Avec le correctif A9 (formules d'addition déroulées),
le titre devient défendable pour la dette *effective* du ch. 9 — les formules d'addition ;
sans lui, adoucir (« …, soldée pour l'essentiel »).

**Passe C : 6 constats (dont 2 frontière).**

---

## Passe D — Vocabulaire et cohérence

**D1. La notation $e^z$ n'est posée nulle part.**
l. 167 : « $\boxed{e^{i\theta} = \cos\theta + i\sin\theta.}$ » (puis partout jusqu'à
$e^{i\pi}+1=0$).
Diagnostic : $a^x := \exp(x\ln a)$ (l. 148) ne couvre que l'exposant *réel* ; $e^{i\theta}$
est donc une notation jamais définie — dans un cours qui, au ch. 9, refuse d'écrire
$\sqrt{-1}$ précisément pour ce genre de raison.
Proposition (une ligne, à la fin de la section 3, après $a^x$) : « Et puisque $\ln e = 1$
(car $\exp(1) = e$), la définition ci-dessus donne $e^x = \exp(x)$ pour $x$ réel : nous
écrirons désormais $e^z := \exp(z)$ pour tout $z \in \mathbb{C}$ — cohérence sur l'axe réel,
pure notation au-delà. <Badge niveau="admis">Notation.</Badge> »

**D2. « isométrie » : terme jamais défini dans le cours.**
l. 174 : « La conjugaison est une isométrie de $\mathbb{C}$, donc continue ».
Diagnostic : unique occurrence du mot dans tout `src/pages/maths` ; ni les chapitres amont ni
le glossaire ne le définissent.
Proposition : « La conjugaison préserve les distances — $|\bar z - \bar w| =
|\overline{z-w}| = |z - w|$, car $N(\bar u) = N(u)$ — donc envoie toute suite convergente
sur une suite convergeant vers le conjugué de la limite ».

**D3. Le compte du titre d'encart ne colle pas.**
l. 33 : « L'analyse complexe minimale : trois définitions, un lemme, un transport ».
Diagnostic : le contenu offre deux blocs de définitions (convergence des suites ; limites,
continuité, dérivées des fonctions à valeurs complexes) et *deux* lemmes (la triangulaire ;
l'équivalence coordonnée par coordonnée, démontrée elle aussi).
Proposition : « L'analyse complexe minimale : deux définitions, deux lemmes, un transport ».

**D4 (frontière). « série alternée » (l. 194, l. 219) jamais défini.**
Diagnostic : emploi descriptif en titre et dans un badge ; le terme n'apparaît nulle part
ailleurs dans le cours ni au glossaire. Une incise suffirait : « série alternée — les signes
alternent, le mot suffit ».

**D5 (frontière). « envoie $\mathbb{R}$ *sur* le cercle unité » (l. 250).**
Diagnostic : « sur » se lit surjectif — précisément ce que la phrase suivante déclare non
acquis. La l. 186 disait, mieux : « prend ses valeurs sur le cercle unité ».
Proposition : « envoie $\mathbb{R}$ dans le cercle unité ».

**Passe D : 5 constats (dont 2 frontière).**

---

## Passe E — Auto-contrôle anti-faux-positifs

Contrôles effectués sur chaque constat avant émission ; trois griefs ont été *abandonnés* à
ce stade (justification présente à la relecture fine) :

- $\mathrm{Re}\,u \le |u|$ (l. 37) : justifié en incise (« car $N(u) \ge (\mathrm{Re}\,u)^2$ »),
  la comparaison des carrés étant citée en fin de preuve (ch. 20) — pas de constat.
- « deux séries réelles dominées par $|w_n|$, donc convergentes » (l. 46) : la domination
  s'entend en valeur absolue et l'assemblage (comparaison du ch. 19, puis « absolue ⇒
  convergente » réel) est cité — compression légitime, pas de constat.
- TVI appliqué à $\cos$ avec $\cos 0 \gt 0 \gt \cos 2$ (l. 209) : couvert par la forme
  générale du ch. 20 (« appliquer à $f - \gamma$ », au signe près) — pas de constat.

Outillage plus sobre vérifié pour chaque réclamation : la triangulaire des séries (A4) et la
borne d'$\exp(|h|)$ (A6) n'ont aucun substitut en amont ; la remarque « stricte croissance
d'$\exp$ sans TAF » est jointe à A10 comme option, non comme exigence. Les constats
discutables sont étiquetés « frontière » : A10, A11, B2, C5, C6, D4, D5.

Une seconde itération complète des passes A-D après rédaction des constats n'a rien produit
de neuf : la boucle est close.

**Passe E : 0 constat nouveau.**

---

## Points de style (hors constats)

1. l. 64 : « et reconnaissons le binôme — qui n'a pas encore été démontré dans ce cours. »
   — on « reconnaît » une chose non encore établie ; « que ce cours n'a pas encore démontré
   — réparons cela d'abord » serait plus net.
2. l. 186 : « chaque terme de la série est un quart de tour redimensionné » — chaque terme
   est $n$ quarts de tour ($i^n$) redimensionnés ; l'image écrase l'exposant.
3. l. 219 : le paragraphe enchaîne baptême, calculabilité « en principe » et manifeste
   anti-lycée entre deux badges — une respiration (couper en deux phrases/paragraphes)
   aiderait le souffle, sans rien changer au fond.

---

## Priorités

1. **A1 + C1 — Mertens** : compléter les deux sous-pas (queue → 0, domination des sommes
   finies) et réaligner titre/badge — c'est le socle de l'équation fonctionnelle, donc du
   chapitre entier.
2. **A3 — $\sin(\pi/2)$** : le raccord au bord manque au point précis qui décide du signe
   dans $e^{i\pi} = -1$.
3. **A2 — inventaire du transport** : retirer « convergence absolue » (et « comparaison »)
   de la liste « mot pour mot » ; l'inventaire est l'unique abri du badge.
4. **A4 — triangulaire des séries** : deux lignes, utilisées deux fois.
5. **A5 + B1 — module/valeur absolue et mot de charpente** : une phrase chacun, qui fondent
   tout le va-et-vient réel/complexe et les objets du chapitre.
6. **A9 + C6 — dette du ch. 9** : dérouler les formules d'addition (une ligne), corriger
   « esquissé », ajuster le titre.
7. **D1 — notation $e^z$** : une ligne de convention.
8. **A10 — clause AC$_\omega$** (l. 253) : une incise d'honnêteté comptable.
9. Menue monnaie : A6, A7, A8, C2, C3, C4, D2, D3 ; frontières A11, B2, C5, D4, D5.
