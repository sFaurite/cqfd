# Relecture — Chapitre 20 « La continuité et les valeurs intermédiaires »

Fichier relu : `src/pages/maths/partie-v/continuite.mdx`
Méthode : cinq passes (A–E), bouclées deux fois ; la seconde itération n'a produit aucun constat nouveau.

---

## Passe 0 — Provenance

SHA du dépôt : `2330a69723d903d1a4b48e2871bb4980e58bb811`

Fichiers lus (chemin — lignes — premier titre de section) :

| Fichier | Lignes | Premier titre |
|---|---|---|
| `src/pages/maths/partie-v/continuite.mdx` | 259 | « Une fonction n'est pas un dessin » |
| `src/pages/maths/partie-v/suites-limites.mdx` | 310 | « L'analyse commence — et elle ne coûte aucun axiome » |
| `src/pages/maths/partie-ii/reels-dedekind.mdx` | 395 | « Le dernier pas : combler les trous de ℚ » |
| `src/pages/maths/partie-i/relations-fonctions.mdx` | 150 | « Relier les objets entre eux » |
| `src/pages/maths/partie-iii/equipotence.mdx` | 154 | « Peut-on compter l'infini ? » |
| `src/pages/maths/partie-iii/denombrables.mdx` | 170 | « Dénombrable : l'infini que l'on peut mettre en file » |
| `src/pages/maths/partie-vi/axiome-du-choix.mdx` | 137 | « Le neuvième axiome » |
| `src/pages/maths/partie-ii/complexes.mdx` | 206 | « Le scandale des « imaginaires » » |
| `src/pages/maths/methodologie.mdx` | 54 | « Les quatre niveaux » |
| `src/pages/maths/comment-lire.mdx` | 100 | « Les encadrés « Hypothèses de départ » » |
| `src/data/maths/glossary.ts` | 99 | (fichier TS, pas de section ; en-tête « Glossaire — termes du cours ») |

Cohérence des renvois, dans les deux sens — tout vérifié, aucune incohérence bloquante :
- Le ch. 20 déclare deux dettes AC$_\omega$ (réciproque séquentielle l. 93 ; bornes atteintes l. 216/222) → le ch. 25 les recense toutes deux (« caractérisation séquentielle, chapitre 20 » ; « bornes atteintes, chapitre 20 »), avec la même analyse (implication indémontrable dans ZF pour la première ; dette *de preuve* seulement pour la seconde). Rien n'est recensé au ch. 25 pour cette page qui n'y existe plus.
- « Troisième dette de choix dénombrable » (l. 93) : décompte exact — ch. 10 (Dedekind-infini), ch. 11 (réunion dénombrable), puis celle-ci ; la trichotomie (ch. 10) relève de l'AC plein, hors décompte. ✓
- Le ch. 9 (complexes) déclare la dette « racine carrée du module, soldée en partie V » → le ch. 20 la solde (l. 210, « enfin fondée ») — au raccord près, voir constat 5.
- Numérotation des chapitres cohérente (18 = suites, 20 = continuité, 22 = intégrale, 23 = exponentielle, 25 = choix), renvois « chapitre 8, §4 » et « §6 » exacts.
- Glossaire : les entrées « Continuité » et « Théorème des valeurs intermédiaires » renvoient vers la page relue (donc, règle ★, ne comptent pas comme définitions amont) et leurs libellés sont conformes au contenu.

---

## Passe A — Trace des dépendances

**1. (l. 45) Le bon ordre étendu à ℤ est invoqué avec un majorant réel, alors que le lemme du ch. 8 exige un majorant entier.**
> « l'ensemble des entiers $\leq x$ est non vide […] et majoré par $x$, donc admet un plus grand élément par le bon ordre étendu à $\mathbb{Z}$ »

Le lemme du ch. 8 (§5) commence par « Soit $N \in \mathbb{Z}$ un majorant de $S$ » : sa force exacte est « majorée *dans* ℤ ». Ici le majorant produit est le réel $x$. Le pas manquant est gratuit — Archimède, déjà cité dans la même phrase, fournit un entier $m > x$. Proposition minimale : « … et majoré — Archimède, cette fois appliqué à $x$, fournit un entier $m > x$, le majorant *entier* que réclame le lemme du chapitre 8 — donc admet un plus grand élément… ».

**2. (l. 45) Le calcul $\lfloor x\rfloor = n-1$ repose sur la discrétude de ℤ, non établie dans les prérequis cités.**
> « pour $x$ un peu inférieur à $n$, $\lfloor x \rfloor = n-1$ »

Pour conclure que le plus grand entier $\leq x$ (avec $n-1 \leq x < n$) est $n-1$, il faut : $m \in \mathbb{Z}$ et $m < n$ impliquent $m+1 \leq n$. Ce fait est acquis pour ℕ (ch. 5, cité par le ch. 8 dans son lemme de parité), jamais pour ℤ dans le corpus accessible depuis cette page. Proposition minimale : une parenthèse « (aucun entier ne loge dans $\left]n-1, n\right[$ : $m < n$ force $m + 1 \leq n$ dans $\mathbb{Z}$ — par translation vers $\mathbb{N}$, le geste même du bon ordre étendu du chapitre 8) », ou un renvoi précis si le chapitre 6 l'établit.

**3. (l. 31, 109, 155) La multiplicativité de la valeur absolue, $|uv| = |u|\,|v|$, n'est démontrée nulle part en amont — et sert trois fois.**
> « $|x^2 - a^2| = |x-a|\,|x+a|$ » (l. 31) ; « $\le |f(x)|\,|g(x)-g(a)| + |g(a)|\,|f(x)-f(a)|$ » (l. 109) ; « $= \dfrac{|g(x)-\ell'|}{|g(x)|\,|\ell'|}$ » (l. 155)

Le ch. 18 définit $|\cdot|$ sur ℝ et démontre exactement trois faits (positivité, $|-x| = |x|$, l'encadrement $|x| \leq c \iff -c \leq x \leq c$) plus l'inégalité triangulaire. La multiplicativité n'y figure pas (le lemme « bornée × tend vers 0 » du ch. 18 l'utilise d'ailleurs déjà tacitement — dette amont à signaler). Proposition minimale, à la première utilisation (l. 31) : « — avec $|uv| = |u|\,|v|$, quatrième fait de la valeur absolue, par la même disjonction sur les signes que les trois du chapitre 18 : les quatre cas redonnent $\pm uv$, et le bon signe est $\geq 0$ ».

**4. (l. 216 et 218) « une sous-suite $x_{n_k} \to \ell \in [a,b]$ » : l'appartenance $\ell \in [a,b]$ excède l'énoncé de Bolzano–Weierstrass cité.**
Le théorème du ch. 18 fournit une sous-suite convergente, sans localiser la limite. Le pas manquant est disponible : passage à la limite dans les inégalités (ch. 18, §5), appliqué à $a \leq x_{n_k} \leq b$. Proposition minimale : « $x_{n_k} \to \ell$ — et $\ell \in [a,b]$, par passage à la limite dans les inégalités (chapitre 18, §5) appliqué aux deux bornes ».

**5. (l. 210) Le raccord avec la dette du chapitre 9 est incomplet : rien n'identifie la racine construite par TVI à la borne supérieure qui définit $|z|$.**
> « La « racine » du module $|z| = \sqrt{a^2+b^2}$, employée au chapitre 9, est ainsi **enfin fondée** en toute généralité. »

Le ch. 9 définit $\sqrt{N(z)}$ comme $\sup\{t \geq 0 : t^2 \leq N(z)\}$ et met en dette la vérification que *le carré de cette borne* vaut $N(z)$. Le ch. 20 construit un $c \geq 0$ avec $c^n = y$ — objet a priori distinct de ce sup. La ligne qui solde vraiment : par stricte croissance, $t^2 \leq y \iff t \leq c$ (pour $t \geq 0$), donc $\{t \geq 0 : t^2 \leq y\} = [0, c]$ et son sup est $c$, dont le carré vaut $y$. Proposition minimale : « — et c'est bien la borne supérieure du chapitre 9 qui est ainsi fondée : par stricte croissance, $t^2 \leq y \iff t \leq c$, donc $\sup\{t \geq 0 : t^2 \leq y\} = c$, dont le carré vaut $y$. »

**6. (l. 210) « la seconde stricte par $x'^n \gt 0$ » : la positivité des puissances d'un réel $> 0$ est une troisième récurrence, non déroulée — alors que le badge annonce « les deux récurrences déroulées ».**
Fait vrai et facile ($x' > 0$ et produit de facteurs $> 0$), mais c'est un sous-pas invoqué, à tracer. Proposition minimale : « par $x'^n \gt 0$ — produit de facteurs $\gt 0$, récurrence du même pas que $b^n \geq b$ » (et le badge reste honnête, la troisième étant désormais adossée aux deux premières).

**7. (l. 188) La forme générale du TVI ne couvre qu'un sens de l'encadrement.**
> « La forme générale (si $\gamma$ est entre $f(a)$ et $f(b)$, alors $\gamma$ est atteint) s'obtient en appliquant ce résultat à $f - \gamma$. »

Si $f(a) > \gamma > f(b)$, c'est $\gamma - f$ (et non $f - \gamma$) qui vérifie les hypothèses du théorème encadré ; et la continuité de $f - \gamma$ (somme avec une constante) mérite ses trois mots. Proposition minimale : « en appliquant ce résultat à $f - \gamma$ — ou à $\gamma - f$ si les signes sont renversés —, continues par les opérations ci-dessus ».

**8. (l. 194, resservi l. 210 et 247) « $g$ est continue (restriction d'un polynôme) » : le sous-pas « une restriction d'une fonction continue est continue » n'est énoncé nulle part.**
La restriction elle-même est définie (ch. 10, encart des tiroirs) ; le fait de continuité, jamais. Il tient en une ligne : la définition $\varepsilon$-$\delta$ quantifie sur $x \in D$, et restreindre $D$ affaiblit l'antécédent — le même $\delta$ sert. Proposition minimale, à la première occurrence (l. 194) : « (restriction d'un polynôme — et restreindre le domaine préserve la continuité : le même $\delta$ répond, le $\forall x$ portant sur moins de points ; le fait resservira pour $[0,b]$ et $[x_1,x_2]$) ».

**9. (l. 123) « c'est le cas de tout point d'un intervalle non réduit à un point » — affirmé sans preuve ni badge.**
La justification tient en deux lignes : si $a \in I$ et $b \in I$, $b \neq a$ — disons $b > a$ —, alors pour tout $\eta > 0$ le point $a + \tfrac12\min(\eta,\, b-a)$ est dans $\left]a-\eta, a+\eta\right[$ et dans $I \setminus \{a\}$ (compris entre $a$ et $b$). Proposition minimale : l'ajouter entre tirets, dans la voix du cours.

Signalements **frontière** (passe A, non comptés) :
- (l. 71) « pour toute suite $x_n \to a$ » : les $x_n$ doivent être *dans $D$* pour que $f(x_n)$ ait un sens — la notation le sous-entend ; « à valeurs dans $D$ » lèverait le doute (la correction du constat 12 l'absorbe).
- (l. 103) Composée : la composabilité ($g$ à valeurs dans le domaine de $f$) est tacite.
- (l. 150) $\lim \tfrac{f}{g}$ : la bonne position de la notation (l'écriture $\tfrac fg$ sur le voisinage épointé où $g \neq 0$, et $a$ encore adhérent à ce domaine réduit) est tacite mais correcte.
- (l. 168, 214) $a \leq b$ tacite pour $[a,b] \neq \varnothing$ — convention standard.

**Passe A : 9 constats** (+ 4 signalements frontière).

---

## Passe B — Formations ensemblistes

**10. (l. 91) $A_n$ est formé sans ambiant.**
> « l'ensemble $A_n = \{x : |x-a| \lt \tfrac1n \text{ et } |f(x)-f(a)| \ge \varepsilon\}$ »

Séparation sans ensemble ambiant nommé — alors que la négation de la continuité fournit précisément des témoins *dans $D$*. Proposition minimale : « $A_n = \{x \in D : \dots\}$ » — et, dans la foulée, la famille $n \mapsto A_n$ que réclame AC$_\omega$ se forme par séparation dans $\mathbb{N} \times \mathcal{P}(D)$ (une demi-ligne, dans l'esprit de la charpente du cours).

**11. (l. 109 et 210) L'opération puissance $x \mapsto x^n$ n'est jamais formée.**
Elle porte la continuité des polynômes, la fonction $f(x) = x^n - y$, les deux récurrences des racines, et $0^n = 0$. Le cours a un modèle exact pour ce geste : $n \cdot x$ au ch. 8 (récursion, pas « $\oplus\, x$ » dont le graphe est formé par séparation) et la famille $(h_k)$ au ch. 11 (version « à rang »). Proposition minimale, au premier usage substantiel (l. 210) : « — où $x^n$ est défini par récurrence, $x^0 := 1$ et $x^{k+1} := x^k \cdot x$, le pas « $\cdot\, x$ » étant une fonction de $\mathbb{R}$ dans $\mathbb{R}$ (graphe par séparation, le scrupule du chapitre 8 pour $n \cdot x$) ; le graphe en $(x, n)$ se forme de même ».

Signalements **frontière** (passe B, non comptés) :
- (l. 45, 49) Les graphes de $\lfloor\cdot\rfloor$ et de $\mathbf{1}_{\mathbb{Q}}$ ne sont pas donnés — le « mot de charpente » habituel du cours les expédierait en une ligne (séparation dans $\mathbb{R} \times \mathbb{Z}$, resp. $\mathbb{R} \times \mathbb{R}$).
- (l. 45) « l'ensemble des entiers $\leq x$ » : séparation dans ℤ (paramètre $x$), non nommée.
- (l. 251) $\{g(y) : y \in J,\ y \gt d\}$ : image directe d'une séparation, formation non nommée.

**Passe B : 2 constats** (+ 3 signalements frontière).

---

## Passe C — Contrat des badges

**12. (l. 69–75) Badge VERT sur l'équivalence $\iff$ dont le sens réciproque n'est pas un théorème de ZF — violation de portée, le constat le plus grave de la page.**
> « $f$ continue en $a \iff$ pour toute suite $x_n \to a$, $f(x_n) \to f(a)$ » avec `<Badge niveau="demontre">`

Le texte du badge avoue lui-même la scission (« le badge du réciproque porte […] le rouge de son vrai statut »), mais la *couleur* couvre l'équivalence entière, dont un sens n'est ni prouvable dans le cadre (rouge, encart l. 93), ni couvert par aucun des trois abris du vert. Aux ch. 10 et 11, le même cas de figure est traité sans encadré vert sur l'équivalence : chaque sens porte son badge. Proposition minimale, sans reséquencer : restreindre l'encadré au sens que le cours utilise —
$$ f \text{ continue en } a \implies \big(\text{pour toute suite } x_n \to a \text{ à valeurs dans } D,\ f(x_n) \to f(a)\big) $$
badge vert : « Théorème de ZF pur, preuve déroulée ci-dessous. La réciproque, elle, vaut exactement un choix dénombrable : l'encart qui suit la démontre sous AC$_\omega$ et son badge rouge dit son vrai statut. » (Corrige au passage la frontière « à valeurs dans $D$ ».)

**13. (l. 123, 125–135, 188) Trois énoncés démontrés sans badge.**
Le lien continuité/limite (démontré inline, l. 123), l'unicité de la limite (encart complet, aucune pastille — c'est pourtant elle qui légitime la *notation* $\lim$), la forme générale du TVI (l. 188). Trois affirmations notables, trois preuves présentes, zéro badge. Proposition minimale : un badge vert après chacune, dans le style de la page (« Les deux définitions ne diffèrent que par le cas $x = a$ » ; « La limite mérite l'article défini » — la formule du ch. 18 peut resservir ; « Conséquence du théorème, via $f - \gamma$ ou $\gamma - f$ »).

Signalements **frontière** (passe C, non comptés) :
- (l. 222) Badge vert « Démontré dans $\text{ZF}+AC_\omega$ » : un vert adossé à un axiome *non adopté*. Le montage du cours le rattrape — dette de preuve déclarée sur place, ch. 25 établissant (méta-théorème référencé) que l'*énoncé* est un théorème de ZF pur — mais l'abri exact serait mieux servi si le badge disait aussi cela : « Preuve déroulée dans $\text{ZF}+AC_\omega$ ; l'énoncé, lui, est un théorème de ZF pur (variante par borne supérieure — comptabilité au chapitre 25) ». D'autant que Rolle (ch. 21) s'y adossera.
- (l. 147) « Somme et produit : recopie des preuves $\varepsilon$-$\delta$ des opérations sur la continuité » : pour le *produit*, le modèle invoqué est lui-même condensé (l. 109 ne donne que l'inégalité-clé et la borne locale). Le modèle intégralement déroulé de même nature existe : le produit des *suites*, ch. 18 §4, décomposition identique. Le nommer aussi fermerait la chaîne.

**Passe C : 2 constats** (+ 2 signalements frontière).

---

## Passe D — Vocabulaire et cohérence

**14. (l. 109, 194) « polynôme » : terme jamais défini dans les prérequis cités.**
> « **tout polynôme est continu sur $\mathbb{R}$** — récurrence immédiate sur le nombre de monômes »

Le glossaire loge « Polynôme » au chapitre des polynômes (partie IV — amont dans l'ordre du cours, mais *non lié* depuis cette page, et l'objet y est formel, « pas une fonction »). Ni « polynôme », ni « monôme », ni « fonction polynomiale » ne sont disponibles depuis les prérequis de la page. Proposition minimale : gloser au premier usage — « tout polynôme — entendez ici : toute fonction $x \mapsto a_0 + a_1 x + \dots + a_d x^d$, l'objet formel attendant son chapitre — est continu sur $\mathbb{R}$ » — ou ajouter le `<Prereq>` vers le chapitre des polynômes si la fonction polynomiale y est bien définie.

**15. (l. 236, 243–245) « strictement croissante » (pour une *fonction*) : jamais défini.**
Le ch. 18 ne définit la croissance que pour les suites. La preuve (l. 245) utilise directement « $x \lt x' \Rightarrow f(x) \lt f(x') $ » ; la l. 210 aussi (« stricte croissance de $x \mapsto x^n$ »). Une ligne bleue suffit, avant le théorème de la bijection ou dès la l. 210 : « $f$ est **strictement croissante** sur $D$ si $x \lt x'$ (dans $D$) entraîne $f(x) \lt f(x')$ ; décroissante en renversant la conclusion. »

**16. (l. 45, 115, 168…) Les notations d'intervalles $[a,b]$, $\left]a,b\right[$, $\left]a-\delta, a+\delta\right[$ ne sont définies nulle part dans le corpus.**
Le ch. 18 les employait déjà sans les poser (Bolzano–Weierstrass) — dette amont dont cette page hérite et qu'elle aggrave (le TVI est *énoncé* sur $[a,b]$). Une ligne au premier usage sérieux : « $[a,b] := \{x \in \mathbb{R} : a \leq x \leq b\}$, $\left]a,b\right[ := \{x : a \lt x \lt b\}$ — séparations dans $\mathbb{R}$ » ; et signaler l'amont (ch. 18) dans les notes de relecture.

**17. (l. 152) « au voisinage épointé de $a$ » : locution jamais définie.**
Gloser entre tirets : « — c'est-à-dire pour $0 \lt |x - a| \lt \delta_0$, pour un certain $\delta_0$ — ».

**18. (l. 251, 255) « extrémité droite / gauche de $J$ » : locution jamais définie.**
Le sens opérant est : $d$ n'est pas l'extrémité droite $\iff$ il existe $y \in J$ avec $y \gt d$. Gloser à la première occurrence : « si $d$ n'est pas l'extrémité droite de $J$ — s'il existe $y \in J$ au-delà de $d$ — ».

**19. (l. 214–216) L'énoncé promet « bornée », la preuve ne déroule que « majorée ».**
> « **Énoncé.** Une fonction continue sur $[a,b]$ y est bornée et atteint ses bornes. **Bornée.** Si $f$ n'était pas majorée… »

Le « de même pour le minimum » final couvre l'atteinte, pas explicitement la minoration. Proposition minimale : « **Bornée.** Si $f$ n'était pas majorée (le cas « minorée » est le symétrique exact, via $-f$, continue par les opérations)… ».

Signalements **frontière** (passe D, non comptés) :
- « sous-suite » / « extraction » : employés ici (l. 216, 218) comme au ch. 18, jamais définis formellement ($u_{n_k}$ avec $(n_k)$ strictement croissante) — dette amont du ch. 18, à solder là-bas.
- (ch. 18, l. 20–22) Le bloc « Le contrat de toute la partie V » promet « aucune hypothèse nouvelle […] tout se déduira de ZF » ; le ch. 20 contracte deux dettes AC$_\omega$ — déclarées et non *adoptées*, donc la lettre est sauve, mais la tension avec le bandeau amont mérite d'être notée (amont, pas cette page).
- (l. 232) « Segments, intervalles ouverts ou semi-ouverts, demi-droites et $\mathbb{R}$ lui-même en relèvent » : mini-vérifications (transitivité de l'ordre) non déroulées — routinières.

**Passe D : 6 constats** (+ 3 signalements frontière).

---

## Passe E — Auto-contrôle anti-faux-positifs

Chaque constat a été relu contre son passage complet ; résultat du crible :
- Rétrogradés en frontière (et non comptés) : « $x_n$ à valeurs dans $D$ » (la notation $f(x_n)$ le sous-entend presque), la composabilité de $f \circ g$, la position de $\lim \tfrac fg$, $a \leq b$, les graphes de $\lfloor\cdot\rfloor$ et $\mathbf{1}_{\mathbb{Q}}$, le badge « ZF+AC$_\omega$ » (le dispositif dette + ch. 25 existe), le modèle du produit des limites (un modèle déroulé de même nature existe au ch. 18), « sous-suite » (dette amont), le bandeau de la partie V (amont).
- Vérifiés sans outil plus sobre disponible : constat 1 (Archimède est déjà dans la phrase — la correction est gratuite), constat 3 (aucun des trois faits du ch. 18 n'implique la multiplicativité), constat 11 (le théorème de récursion et son mode d'emploi existent, ch. 8/11 — il suffit de s'y adosser).
- Aucun constat retiré : pour chacun, la justification « manquante » a été cherchée trois lignes plus loin, entre tirets, et n'y était pas.

**Passe E : 0 constat nouveau.**

Seconde itération des cinq passes sur le texte corrigé mentalement : rien de neuf.

---

## Points de style (hors constats)

- (l. 45) Paragraphe très long : construction de $\lfloor\cdot\rfloor$ *et* preuve de discontinuité d'un seul tenant ; un alinéa avant « Cela posé » aérerait sans rien reséquencer.
- (l. 164) « Voici le climax. » — anglicisme isolé dans une voix par ailleurs très française ; « Voici le sommet. » dirait la même chose.
- (l. 210) Même remarque qu'en l. 45 : existence, unicité et raccord au ch. 9 en un seul bloc ; un alinéa avant « L'**unicité** » suffirait.
- Source : mélange `\lt`/`<` et `\ge`/`\geq` selon les lignes — rendu identique, purement cosmétique.

---

## Priorités

1. **Constat 12** (badge vert sur l'équivalence séquentielle, l. 73) — violation du contrat du vert ; correction purement présentationnelle (encadrer le seul sens direct), aucun contenu à réécrire.
2. **Constat 3** (multiplicativité de $|\cdot|$) — fait jamais démontré, trois usages porteurs sur la page (et dette amont au ch. 18 à signaler).
3. **Le bloc racines n-ièmes** : constats 11 (formation de $x^n$), 5 (raccord à la dette du ch. 9), 6 (troisième récurrence) — c'est le passage qui prétend solder une dette inter-chapitres, il doit être irréprochable.
4. **La partie entière** : constats 1 et 2 (majorant entier ; discrétude de ℤ).
5. **Vocabulaire porteur** : constats 14 (polynôme), 15 (stricte croissance), 16 (notation $[a,b]$ — avec signalement amont ch. 18).
6. **Le reste** : constats 4, 7, 8, 9, 10, 13, 17, 18, 19 — petits raccords et gloses, tous à correction locale d'une phrase.

**Total : 19 constats** (A : 9, B : 2, C : 2, D : 6, E : 0), 12 signalements frontière.
