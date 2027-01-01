#import "../template-phch.typ": *
#show: doc => conf(
  doc,
  discipline: "Physique-Chimie",
  niveau: "1ère Spécialité",
  type-doc: "Cours",
  auteur: "M. FOURMENTIN",
  corrige: true,
)

#header-chapitre(
  "Chapitre 1 : Ondes mécaniques",
  numero: "Chapitre 1",
  sous-titre: "Thème 4 : Ondes et signaux",
)

#bloc-objectifs((
  "Décrire une onde mécanique progressive à partir des grandeurs physiques associées : direction de perturbation et de propagation, célérité, retard (APP, COM).",
  "Distinguer une onde transversale d'une onde longitudinale et identifier la nécessité d'un milieu matériel (APP, AN/RAI).",
  "Utiliser la relation entre célérité, distance parcourue et retard, notamment pour déterminer une distance à l'aide d'une onde sonore (AN/RAI, REA).",
  "Caractériser une onde mécanique périodique et une onde sinusoïdale par sa période temporelle T, sa fréquence f et sa longueur d'onde λ (APP, REA).",
  "Exploiter la représentation temporelle (à position fixée) et la représentation spatiale (à instant fixé) d'une onde progressive sinusoïdale (AN/RAI, VAL).",
  "Relier la longueur d'onde λ, la période T (ou la fréquence f) et la célérité v, et estimer l'incertitude-type associée à une mesure expérimentale (REA, VAL).",
))

#section-title("I", "Ondes mécaniques progressives dans la matière")

Lorsqu'un caillou tombe à la surface d'un étang, lorsqu'une corde est pincée ou lorsqu'un haut-parleur vibre, une modification locale et temporaire se crée puis se propage dans le milieu environnant. Ce phénomène constitue une onde mécanique progressive.

#bloc-vocabulaire("Perturbation et milieu matériel")[
  Une *perturbation* est une modification locale et temporaire d'une propriété physique d'un milieu (position, pression, déformation, masse volumique). Un *milieu matériel* est constitué de matière (solide, liquide ou gaz) : les ondes mécaniques ne peuvent *pas* se propager dans le vide.
]

#bloc-notion(titre: "Définition : Onde mécanique progressive")[
  Une *onde mécanique progressive* est le phénomène de propagation d'une perturbation dans un milieu matériel élastique, *sans transport global de matière*, mais *avec transport d'énergie*.

  - Chaque point du milieu subit temporairement la perturbation puis retrouve son état d'équilibre initial (aux pertes par amortissement près).
  - La déformation se transmet de proche en proche grâce aux interactions entre les constituants du milieu (molécules, atomes, spires d'un ressort).
  - On distingue les ondes à *une dimension* (corde, ressort), à *deux dimensions* (rides à la surface de l'eau) et à *trois dimensions* (onde sonore dans l'air, ondes sismiques dans la Terre).
]

#bloc-notion(titre: "Ondes transversales et ondes longitudinales")[
  Selon l'orientation relative de la direction de la perturbation et de la direction de propagation, on distingue deux familles d'ondes mécaniques :

  - Une onde est *transversale* lorsque la direction de la perturbation est *perpendiculaire* à la direction de propagation (exemples : onde le long d'une corde, onde sismique S, ola dans un stade).
  - Une onde est *longitudinale* lorsque la direction de la perturbation est *parallèle* (colinéaire) à la direction de propagation (exemples : compression d'un ressort, onde sonore ou ultrasonore dans l'air, onde sismique P).
]

#align(center)[#image("images/lecon_transversale_longitudinale.svg", width: 96%)]

#bloc-retenir(titre: "À retenir — Partie I")[
  - Une onde mécanique nécessite un *milieu matériel* : le son ne se propage pas dans le vide.
  - Une onde mécanique transporte de l'*énergie* (et de l'information), *jamais de matière* sur une longue distance.
  - Transversale : perturbation $perp$ propagation. Longitudinale : perturbation $parallel$ propagation.
]

#bloc-appliquer(chapitre: "I. Ondes mécaniques progressives")[
  On frappe brièvement l'extrémité d'une barre métallique horizontale avec un maillet, puis on observe la vibration d'une membrane de haut-parleur placée dans l'air.

  #question("1", "Préciser pour chacun de ces deux phénomènes si l'onde est transversale ou longitudinale, et justifier.", reponse: [
    - *Barre métallique frappée longitudinalement :* le choc comprime la barre selon son axe ; la perturbation (déplacement des atomes) est *parallèle* à la direction de propagation le long de la barre. C'est une *onde longitudinale*.
    - *Onde sonore dans l'air :* la membrane du haut-parleur provoque une succession de compressions et de dilatations des couches d'air dans la même direction que la propagation du son. C'est une *onde longitudinale*.
  ], hauteur: 2.2cm)

  #question("2", "Un élève affirme : « Quand je parle à mon camarade, les molécules d'air de ma bouche voyagent jusqu'à son oreille. » Expliquer pourquoi ce modèle est incorrect.", reponse: [
    Une onde sonore est une onde mécanique progressive : elle transporte de l'*énergie* mécanique mais *sans transport global de matière*. Les molécules d'air oscillent localement autour de leur position d'équilibre en transmettant la compression de proche en proche, puis reviennent à leur place initiale.
  ], hauteur: 2.0cm)
]

#section-title("II", "Célérité et retard d'une onde progressive")

Une perturbation mécanique ne se propage pas instantanément : elle met une certaine durée pour aller d'un point à un autre du milieu. Cette durée dépend des propriétés du milieu traversé.

#bloc-notion(titre: "Définitions : Retard et célérité")[
  Considérons une onde progressive qui atteint un point $A$ à la date $t_A$, puis un point $B$ situé à la distance $d = A B$ à la date $t_B > t_A$ :

  - Le *retard* $tau$ (lettre grecque _tau_) de la perturbation au point $B$ par rapport au point $A$ est la durée mise par l'onde pour parcourir la distance $d$ :
  $ tau = t_B - t_A $
  - La *célérité* $v$ de l'onde (vitesse de propagation de la perturbation, à ne pas confondre avec la vitesse de déplacement d'un point matériel) est définie par :
  $ v = (d) / (tau) $
  avec $d$ en mètre ($"m"$), $tau$ en seconde ($"s"$) et $v$ en mètre par seconde ($"m" dot.c "s"^(-1)$).
  - La perturbation observée en $B$ à l'instant $t$ reproduit la perturbation observée en $A$ à l'instant antérieur $t - tau$ : $y_B(t) = y_A(t - tau)$.
]

#align(center)[#image("images/lecon_retard_propagation.svg", width: 96%)]

#bloc-notion(titre: "Propriétés de la célérité")[
  Dans un milieu homogène donné, la célérité d'une onde mécanique est *constante* et *ne dépend pas de l'amplitude* ni de la forme de la perturbation (pour des perturbations de faible amplitude). Elle dépend exclusivement des *propriétés du milieu* (élasticité, rigidité, compressibilité, masse volumique, température) :

  #align(center)[
    #table(
      columns: (auto, auto, auto, auto, auto),
      inset: 6pt,
      align: center,
      [*Milieu (à $20 "°C"$)*], [Air], [Hélium], [Eau douce], [Acier],
      [*Célérité du son ($"m" dot.c "s"^(-1)$)*], [$340$], [$900$], [$1500$], [$5000$],
    )
  ]

  Remarque : pour un gaz comme l'air, la célérité du son augmente lorsque la température augmente (environ $331 "m" dot.c "s"^(-1)$ à $0 "°C"$, $340 "m" dot.c "s"^(-1)$ à $20 "°C"$).
]

#bloc-methode(titre: "Méthode : Déterminer une distance par écho (sonar / télémètre) en 4 étapes")[
  Lorsqu'un émetteur $E$ et un récepteur $R$ sont accolés face à un obstacle situé à la distance $d$, l'onde sonore effectue un trajet *aller-retour* de longueur $D = 2 d$ pendant la durée $Delta t$ mesurée entre l'émission et la réception de l'écho.

  + *Expression littérale :* écrire $v = (2 d) / (Delta t)$, puis isoler $d = (v times Delta t) / (2)$.
  + *Conversions SI :* convertir $Delta t$ en seconde ($1 "ms" = 10^(-3) "s"$, $1 "µs" = 10^(-6) "s"$) et $v$ en $"m" dot.c "s"^(-1)$.
  + *Application numérique :* remplacer chaque grandeur par sa valeur convertie.
  + *Conclusion :* rédiger une phrase réponse avec le nombre de chiffres significatifs cohérent et l'unité.
]

#bloc-appliquer(chapitre: "II. Célérité et retard")[
  Lors d'un orage, un observateur voit un éclair (la lumière est supposée parvenir quasi instantanément, car $c = 3,0 times 10^8 "m" dot.c "s"^(-1)$) et entend le tonnerre $Delta t = 4,5 "s"$ plus tard. La célérité du son dans l'air vaut $v_"air" = 340 "m" dot.c "s"^(-1)$.

  #question("1", "Calculer la distance d entre l'observateur et le lieu de l'impact de foudre.", reponse: [
    + *Expression littérale :* l'onde sonore effectue un trajet simple (aller uniquement), donc $v_"air" = (d) / (Delta t)$, soit $d = v_"air" times Delta t$.
    + *Conversions SI :* $v_"air" = 340 "m" dot.c "s"^(-1)$ et $Delta t = 4,5 "s"$ (déjà en unités SI).
    + *Application numérique :* $d = 340 times 4,5 = 1530 "m"$.
    + *Conclusion :* avec 2 chiffres significatifs (imposés par $4,5 "s"$), la foudre est tombée à environ $d = 1,5 times 10^3 "m" = 1,5 "km"$ de l'observateur.
  ], hauteur: 3.0cm)
]

#section-title("III", "Ondes mécaniques périodiques et ondes sinusoïdales")

Lorsque la source produit une perturbation qui se répète de façon identique à intervalles de temps égaux (vibreur, haut-parleur alimenté par un GBF, diapason), l'onde générée est dite *progressive périodique*.

#bloc-notion(titre: "Définitions : Période, fréquence et onde sinusoïdale")[
  - Une onde est *périodique* si la perturbation temporelle en un point quelconque du milieu se répète identique à elle-même au bout d'une durée constante appelée *période temporelle*, notée $T$ (en seconde, $"s"$).
  - La *fréquence* $f$ (en hertz, $"Hz"$) correspond au nombre de motifs élémentaires par seconde :
  $ f = (1) / (T) $
  - Un cas particulier essentiel est l'*onde mécanique progressive sinusoïdale* : la perturbation temporelle en tout point du milieu est une fonction sinusoïdale du temps d'amplitude $A$ et de période $T$ (son pur émis par un diapason, onde ultrasonore issue d'un GBF).
  - Un son perçu comme *grave* correspond à une basse fréquence ($20 "Hz"$ à quelques centaines de $"Hz"$) ; un son perçu comme *aigu* correspond à une haute fréquence (jusqu'à $20 "kHz"$ pour le domaine audible). Au-delà de $20 "kHz"$, ce sont des *ultrasons* ; en deçà de $20 "Hz"$, des *infrasons*.
]

#bloc-notion(titre: "Double périodicité : spatiale et temporelle")[
  Une onde progressive périodique présente une *double périodicité* qu'il ne faut jamais confondre :

  - *Périodicité temporelle (à position $x$ fixée) :* le tracé $y(t)$ d'un point du milieu (ex. : oscillogramme issu d'un microphone fixe) est périodique de période $T$ (exprimée en $"s"$, $"ms"$ ou $"µs"$).
  - *Périodicité spatiale (à instant $t$ fixé) :* la « photographie » instantanée du milieu $y(x)$ (ex. : cuve à ondes, corde figée) est périodique de période spatiale appelée *longueur d'onde*, notée $lambda$ (lettre grecque _lambda_, exprimée en $"m"$).
  - *Points en phase :* deux points $M_1$ et $M_2$ vibrent *en phase* (ils atteignent simultanément leurs maxima et minima) si la distance qui les sépare est un multiple entier de $lambda$ : $d = k times lambda$ (avec $k$ entier naturel non nul).
  - *Points en opposition de phase :* deux points $M_1$ et $M_3$ vibrent *en opposition de phase* (quand l'un est au maximum, l'autre est au minimum) si $d = (2 k + 1) times (lambda) / (2)$.
]

#align(center)[#image("images/lecon_double_periodicite.svg", width: 98%)]

#bloc-appliquer(chapitre: "III. Ondes périodiques et sinusoïdales")[
  Un haut-parleur émet un son pur sinusoïdal de fréquence $f = 500 "Hz"$. On place un microphone fixe devant la membrane et on enregistre la tension électrique délivrée.

  #question("1", "Calculer la période temporelle T du signal enregistré et préciser si ce son est audible par l'oreille humaine.", reponse: [
    - $T = (1) / (f) = (1) / (500) = 2,00 times 10^(-3) "s" = 2,00 "ms"$.
    - Sa fréquence ($500 "Hz"$) est comprise dans le domaine audible humain ($20 "Hz"$ à $20 "kHz"$) : ce son est donc audible.
  ], hauteur: 2.0cm)

  #question("2", "Deux microphones M₁ et M₂ sont placés dans l'air face au haut-parleur. La plus petite distance non nulle entre eux pour laquelle les signaux observés sont en phase est d = 0,68 m. Identifier la grandeur physique correspondant à d.", reponse: [
    La plus petite distance entre deux points consécutifs vibrant en phase est, par définition, la *longueur d'onde* (période spatiale) : $lambda = 0,68 "m"$.
  ], hauteur: 1.8cm)
]

#section-title("IV", "Relation entre longueur d'onde, période et célérité")

Comment sont reliées la périodicité spatiale ($lambda$) et la périodicité temporelle ($T$) ? Pendant exactement une période temporelle $T$, l'onde progressive avance dans le milieu d'une distance égale à une longueur d'onde $lambda$.

#bloc-retenir(titre: "Loi fondamentale des ondes progressives périodiques")[
  La longueur d'onde $lambda$, la période $T$, la fréquence $f$ et la célérité $v$ sont liées par la relation :
  $ lambda = v times T = (v) / (f) $
  Unités SI : $lambda$ en mètre ($"m"$), $v$ en $"m" dot.c "s"^(-1)$, $T$ en seconde ($"s"$) et $f$ en hertz ($"Hz"$).

  *Conséquence physique majeure :*
  - La fréquence $f$ (donc la période $T$) est imposée uniquement par la *source* : elle *ne change pas* lorsque l'onde change de milieu.
  - La célérité $v$ dépend uniquement du *milieu de propagation*.
  - Par conséquent, la longueur d'onde $lambda = v / f$ dépend *à la fois de la source et du milieu*.
]

#bloc-methode(titre: "Méthode : Mesurer précisément une période et évaluer une incertitude-type")[
  Pour diminuer l'incertitude relative sur la lecture d'une période $T$ (ou d'une longueur d'onde $lambda$) :

  + Mesurer la durée totale $n times T$ correspondant au *plus grand nombre entier* $n$ de périodes visibles sur l'écran, puis diviser par $n$ : $T = (n times T) / (n)$.
  + *Incertitude-type de type B* (mesure unique avec lecture sur une graduation ou un curseur de demi-étendue $a$) : $u(X) = (a) / (sqrt(3))$.
  + *Incertitude-type de type A* (série de $N$ mesures indépendantes d'écart-type expérimental $s_(n-1)$) : $u(X) = (s_(n-1)) / (sqrt(N))$.
  + Écrire le résultat sous la forme $X = (X_"mes" plus.minus u(X))$ unité, en arrondissant $u(X)$ par excès avec 1 ou 2 chiffres significatifs.
]

#align(center)[#image("images/lecon_modele_sinusoidal.svg", width: 96%)]

#bloc-appliquer(chapitre: "IV. Relation entre λ, T et v")[
  Une onde sonore sinusoïdale de fréquence $f = 680 "Hz"$ se propage d'abord dans l'air ($v_"air" = 340 "m" dot.c "s"^(-1)$), puis pénètre dans l'eau ($v_"eau" = 1500 "m" dot.c "s"^(-1)$).

  #question("1", "Calculer sa longueur d'onde dans l'air, puis dans l'eau. Conclure sur l'influence du milieu.", reponse: [
    - *Dans l'air :* $lambda_"air" = (v_"air") / (f) = (340) / (680) = 0,500 "m" = 50,0 "cm"$.
    - *Dans l'eau :* la fréquence $f = 680 "Hz"$ est conservée car elle est imposée par la source. Donc $lambda_"eau" = (v_"eau") / (f) = (1500) / (680) approx 2,21 "m"$.
    - *Conclusion :* lors du passage de l'air à l'eau, la célérité augmente ; à fréquence constante, la longueur d'onde est multipliée par $1500 / 340 approx 4,41$.
  ], hauteur: 2.8cm)
]

#bloc-custom(titre: "Lien épreuve anticipée de mathématiques : automatismes sans calculatrice", icone: "🧮")[
  Pour préparer les automatismes de calcul mental de fin de première (épreuve de 2 h sans calculatrice), entraînez-vous à résoudre mentalement ces trois relations :
  + Si $f = 250 "Hz"$, alors $T = 1 / 250 = 4,0 "ms"$.
  + Si $f = 40 "kHz"$, alors $T = 1 / (40 times 10^3) = 25 "µs"$.
  + Si $v = 340 "m" dot.c "s"^(-1)$ et $f = 680 "Hz"$, alors $lambda = 340 / 680 = 0,50 "m"$.
]

#bloc-memoriser(chapitre: "Synthèse du chapitre — Questions flash")[
  - Une onde mécanique peut-elle se propager dans le vide ? Que transporte-t-elle ?
  - Quelle est la différence entre une onde transversale et une onde longitudinale ?
  - Quelle relation relie la célérité $v$, la distance $d$ et le retard $tau$ ?
  - Quelle grandeur est lue sur une courbe $y(t)$ ? Sur une courbe $y(x)$ ?
  - Quelle relation lie $lambda$, $v$, $T$ et $f$ ? Quelle grandeur reste invariante lors d'un changement de milieu ?
]

#bloc-custom(titre: "Ouverture vers la Terminale (hors programme exigible en 1ère)", icone: "🚀")[
  En classe de Terminale Spécialité, l'étude des ondes mécaniques progressives sera prolongée par trois phénomènes caractéristiques : la *diffraction* (étalement d'une onde au passage d'une ouverture de taille proche de $lambda$), les *interférences* (superposition de deux ondes sinusoïdales de même fréquence, constructives ou destructives selon le décalage $T/2$ ou $lambda/2$) et l'*effet Doppler* (décalage de la fréquence perçue lorsque la source ou le récepteur est en mouvement relatif).
]
