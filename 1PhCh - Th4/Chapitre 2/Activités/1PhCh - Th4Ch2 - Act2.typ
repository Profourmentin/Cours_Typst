#import "/template-phch.typ": *
#show: doc => conf(
  doc,
  discipline: "Physique-Chimie",
  niveau: "1ère Spécialité",
  type-doc: "Fiche d'activité",
  auteur: "M. FOURMENTIN",
  corrige: false,
)

#header-chapitre(
  "Act2 : Déterminer une distance avec une onde sonore",
  numero: "Activité 2",
  sous-titre: "Th4Ch1 — Ondes mécaniques",
)

#section-title("I", "Situation problème et documents")

Les chauves-souris, les dauphins, les radars de recul automobiles et les sonars marins exploitent le principe de l'écholocation : ils émettent une salve d'ondes sonores ou ultrasonores et mesurent la durée séparant l'émission de la réception de l'écho réfléchi par un obstacle.

*Problématique :* Comment mesurer expérimentalement la distance séparant un capteur ultrasonore d'un obstacle, et comment évaluer la fiabilité de cette mesure ?

#bloc-document("1", "Dispositif ultrasonore de laboratoire et oscillogramme")[
  #align(center)[#image("/Chapitre 2/images/act2_sonar_ultrasons.svg", width: 90%)]
  Un émetteur $E$ envoie une brève salve ultrasonore de fréquence $f = 40 "kHz"$ vers une plaque plane rigide située à une distance inconnue $d$. Un récepteur $R$, placé juste à côté de $E$, détecte l'écho réfléchi. Les deux signaux sont visualisés sur un oscilloscope (base de temps : $1,0 "ms/div"$). La température de la salle est de $20 "°C"$ ($v_"air" = 340 "m" dot.c "s"^(-1)$).
]

#bloc-document("2", "Célérité du son dans différents milieux (à 20 °C) et métrologie")[
  #align(center)[
    #table(
      columns: (auto, auto, auto, auto, auto),
      inset: 6pt,
      align: center,
      [*Milieu*], [Air], [Hélium], [Eau douce / mer], [Acier],
      [*Célérité $v$ ($"m" dot.c "s"^(-1)$)*], [$340$], [$900$], [$1500$], [$5000$],
    )
  ]
  - *Incertitude-type de type B (lecture unique) :* si l'incertitude de lecture est assimilée à une demi-étendue $a$, l'incertitude-type vaut $u(X) = (a) / (sqrt(3))$.
  - *Incertitude-type de type A (série de $N$ mesures) :* pour 5 mesures indépendantes de la durée aller-retour réalisées par un microcontrôleur Arduino sur le même obstacle, on obtient (en $"ms"$) : $4,95$ ; $5,02$ ; $5,06$ ; $4,98$ ; $5,04$.
  - *Règle de comparaison :* on compare la valeur mesurée à la valeur de référence $d_"ref" = 86 "cm"$ mesurée au mètre ruban.
]

#bloc-custom(titre: "Sécurité et matériel", icone: "⚠️")[
  Les émetteurs ultrasonores fonctionnent à $40 "kHz"$ (inaudibles pour l'oreille humaine) et sous faible tension : ne pas approcher le transducteur directement contre l'oreille et vérifier le câblage (masse commune) avant de mettre l'alimentation sous tension.
]

#section-title("II", "Analyse et modélisation")

#bloc-questions[
  #question("1",
  [*(APP)* Justifier pourquoi la salve de fréquence $f = 40 "kHz"$ appartient au domaine des ultrasons. Quelle est la nature (longitudinale ou transversale) de cette onde dans l'air ?],
  reponse :[
    Le domaine audible s'étend de $20 "Hz"$ à $20 "kHz"$. Comme $f = 40 "kHz" > 20 "kHz"$, cette onde est bien une onde *ultrasonore*. Dans l'air, elle se propage par compressions-dilatations parallèles à la direction de propagation : c'est une *onde longitudinale*.
  ], hauteur: 2.0cm)

  #question("2",
  [*(AN/RAI)* Exprimer littéralement la distance $d$ entre le couple $(E, R)$ et l'obstacle en fonction de la célérité $v_"air"$ et de la durée aller-retour $Delta t$.],
  reponse :[
    La salve parcourt la distance aller-retour $D = 2 d$ pendant la durée $Delta t$. Or $v_"air" = (D) / (Delta t) = (2 d) / (Delta t)$, donc :
    $ d = (v_"air" times Delta t) / (2) $
  ], hauteur: 2.0cm)

  #question("3",
  [*(REA)* Lire le retard aller-retour $Delta t$ sur l'oscillogramme du document 1, puis calculer la distance $d$ en respectant les 4 étapes de rédaction (littéral, conversions SI, application numérique, conclusion avec chiffres significatifs).],
  reponse :[
    - *Lecture graphique :* entre le début de la salve émise ($t_1 = 1,0 "div"$) et le début de l'écho reçu ($t_2 = 6,0 "div"$), on compte $5,0 "div"$ à $1,0 "ms/div"$, soit $Delta t = 5,0 "ms"$.
    - *Expression littérale :* $d = (v_"air" times Delta t) / (2)$.
    - *Conversions SI :* $v_"air" = 340 "m" dot.c "s"^(-1)$ et $Delta t = 5,0 times 10^(-3) "s"$.
    - *Application numérique :* $d = (340 times 5,0 times 10^(-3)) / (2) = 0,85 "m"$.
    - *Conclusion :* l'obstacle est situé à $d = 0,85 "m" = 85 "cm"$ (2 chiffres significatifs).
  ], hauteur: 3.0cm)

  #question("4",
  [*(VAL)* La lecture de $Delta t$ sur l'oscillogramme est estimée avec une demi-étendue $a = 0,2 "ms"$. Calculer l'incertitude-type $u(Delta t)$ (type B), puis comparer qualitativement la valeur $d = 85 "cm"$ à la valeur de référence $d_"ref" = 86 "cm"$ mesurée à la règle.],
  reponse :[
    - *Incertitude-type B :* $u(Delta t) = (a) / (sqrt(3)) = (0,2) / (sqrt(3)) approx 0,12 "ms"$, soit $u(Delta t) = 0,1 "ms"$ (ou $0,2 "ms"$ par excès).
    - *Comparaison qualitative :* l'écart avec la référence ($1 "cm"$, soit environ $1,2 %$) est très faible et s'explique par l'incertitude de lecture temporelle ainsi que par le léger décalage entre l'avant des transducteurs et leur membrane interne. La mesure est donc cohérente avec $d_"ref"$.
  ], hauteur: 2.5cm)

  #question("5",
  [*(REA)* Exploitation statistique (type A) : à partir des 5 mesures du microcontrôleur (document 2), la moyenne vaut $overline(Delta t) = 5,01 "ms"$ et l'écart-type expérimental vaut $s_(n-1) = 0,045 "ms"$. Calculer l'incertitude-type $u_A(Delta t)$ et écrire le résultat sous la forme $(overline(Delta t) plus.minus u_A(Delta t))$ en $"ms"$. En déduire la distance moyenne $d_"moy"$.],
  reponse :[
    - $u_A(Delta t) = (s_(n-1)) / (sqrt(N)) = (0,045) / (sqrt(5)) approx 0,020 "ms"$.
    - Résultat : $Delta t = (5,01 plus.minus 0,02) "ms"$.
    - Distance moyenne : $d_"moy" = (340 times 5,01 times 10^(-3)) / (2) = 0,852 "m" = 85,2 "cm"$.
  ], hauteur: 2.4cm)

  #question("6",
  [*(AN/RAI)* Application au sonar marin : un navire émet une onde ultrasonore vers le fond marin (document 2) et capte l'écho $Delta t' = 0,16 "s"$ plus tard. Calculer la profondeur $h$ du fond marin. Expliquer pourquoi on n'utilise pas la célérité dans l'air.],
  reponse :[
    Dans l'eau de mer, la célérité du son vaut $v_"eau" = 1500 "m" dot.c "s"^(-1)$ (l'onde se propage dans un liquide beaucoup moins compressible que l'air, donc beaucoup plus rapidement).
    $ h = (v_"eau" times Delta t') / (2) = (1500 times 0,16) / (2) = 120 "m" = 1,2 times 10^2 "m" $
    La profondeur du fond marin sous le navire est de $1,2 times 10^2 "m"$.
  ], hauteur: 2.4cm)
]
/*
#bloc-custom(titre: "Coup de pouce — Piège fréquent", icone: "💡")[
  N'oubliez jamais le facteur $1/2$ lors d'une mesure par *écho* (aller-retour). En revanche, lors d'une mesure *en transmission directe* (émetteur face au récepteur sans réflexion), l'onde ne parcourt qu'une seule fois la distance $d$.
]
*/