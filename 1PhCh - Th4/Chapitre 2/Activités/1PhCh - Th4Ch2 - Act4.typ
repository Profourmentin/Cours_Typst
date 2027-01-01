#import "/template-phch.typ": *
#show: doc => conf(
  doc,
  discipline: "Physique-Chimie",
  niveau: "1ère Spécialité",
  type-doc: "Fiche d'activité",
  auteur: "M. FOURMENTIN",
  corrige: true,
)

#header-chapitre(
  "Act4 : Mesurer T, λ et v d'une onde ultrasonore",
  numero: "Activité 4",
  sous-titre: "Th4Ch1 — Ondes mécaniques",
)

#section-title("I", "Situation problème et documents")

Une onde ultrasonore sinusoïdale se propage dans l'air de la salle de travaux pratiques (température ambiante $theta = 20 "°C"$). On souhaite déterminer expérimentalement ses caractéristiques temporelle ($T$), spatiale ($lambda$) et sa célérité ($v$), puis évaluer la dispersion des mesures.

*Problématique :* Comment mesurer précisément la période $T$, la longueur d'onde $lambda$ et la célérité $v$ d'une onde progressive sinusoïdale ?

#bloc-document("1", "Chaîne de mesure ultrasonore et oscillogrammes")[
  #align(center)[#image("/Chapitre 2/images/act4_mesure_lambda_ultrasons.svg", width: 100%)]
  - L'émetteur $E$, alimenté en mode continu par un GBF réglé sur $f = 40,0 "kHz"$, émet une onde sinusoïdale vers deux récepteurs alignés le long d'une règle graduée : $R_1$ est *fixe* (à $x_0 = 10,0 "cm"$) et $R_2$ est *mobile*.
  - Lorsque $R_1$ et $R_2$ sont côte à côte ($x_0 = 10,0 "cm"$), les deux signaux sinusoïdaux visualisés à l'oscilloscope (base de temps $10,0 "µs/div"$) sont *en phase* (écran A).
  - En reculant progressivement $R_2$, on observe une alternance régulière de situations *en phase* (écran A) et *en opposition de phase* (écran B). Pour la *10ème remise en phase*, $R_2$ se trouve à l'abscisse $x_(10) = 18,6 "cm"$.
]

#bloc-document("2", "Série de mesures répétées et valeur de référence")[
  Six binômes de la classe ont mesuré de manière indépendante la distance $d = 10 lambda$ correspondant à 10 remises en phase successives (à $theta = 20 "°C"$) :
  #align(center)[
    #table(
      columns: (auto, auto, auto, auto, auto, auto, auto),
      inset: 6pt,
      align: center,
      [*Binôme*], [1], [2], [3], [4], [5], [6],
      [*$d = 10 lambda$ ($"cm"$)*], [$8,50$], [$8,60$], [$8,40$], [$8,70$], [$8,50$], [$8,50$],
    )
  ]
  - Valeur de référence de la célérité du son dans l'air à $20 "°C"$ : $v_"ref" = 340 "m" dot.c "s"^(-1)$.
  - Rappel statistique : pour $N$ mesures de moyenne $overline(X)$ et d'écart-type expérimental $s_(n-1)$, l'incertitude-type de type A vaut $u(X) = (s_(n-1)) / (sqrt(N))$.
]

#bloc-custom(titre: "Protocole et sécurité", icone: "⚠️")[
  Aligner rigoureusement $E$, $R_1$ et $R_2$ sur le même axe horizontal afin d'éviter les réflexions parasites sur la table. Vérifier que le mode de déclenchement (*trigger*) de l'oscilloscope est calé sur la voie 1 (récepteur fixe $R_1$) pour garder la courbe de référence immobile.
]

#section-title("II", "Analyse et détermination expérimentale")

#bloc-questions[
  #question("1",
  [*(REA)* Exploiter l'oscillogramme A (document 1, base de temps $10,0 "µs/div"$) pour mesurer la durée de *4 périodes complètes*, puis en déduire la période temporelle $T$ et la fréquence $f$ de l'onde ultrasonore. Expliquer pourquoi on mesure 4 périodes plutôt qu'une seule.],
  reponse :[
    - Sur 10 divisions à $10,0 "µs/div"$, on compte exactement $4$ périodes complètes : $4 T = 100 "µs"$.
    - Période : $T = (100) / (4) = 25,0 "µs" = 25,0 times 10^(-6) "s"$.
    - Fréquence : $f = (1) / (T) = (1) / (25,0 times 10^(-6)) = 4,00 times 10^4 "Hz" = 40,0 "kHz"$.
    - Intérêt de mesurer plusieurs périodes : la demi-étendue de lecture restant identique, mesurer $n T$ puis diviser par $n$ divise l'incertitude-type (et donc l'incertitude relative) sur $T$ par $n = 4$.
  ], hauteur: 2.8cm)

  #question("2",
  [*(AN/RAI)* Justifier pourquoi la distance entre $R_1$ et $R_2$ vaut $k times lambda$ lors de la $k$-ième remise en phase (écran A). Que vaut cette distance lors de la première *opposition de phase* (écran B) ?],
  reponse :[
    Lorsque $R_2$ est éloigné d'une longueur d'onde $lambda$ par rapport à une position en phase, l'onde subit un retard supplémentaire exactement égal à une période $T$ ($tau = lambda / v = T$) : les deux signaux vibrent de nouveau en phase. À la $k$-ième remise en phase, $d = k times lambda$.
    Pour la première opposition de phase (écran B), les signaux sont décalés d'une demi-période $T / 2$, soit une distance $d = (lambda) / (2)$.
  ], hauteur: 2.4cm)

  #question("3",
  [*(REA)* À partir du résultat du premier groupe ($x_0 = 10,0 "cm"$ et $x_(10) = 18,6 "cm"$), calculer la longueur d'onde $lambda$ en $"mm"$ et en $"m"$, puis calculer la célérité $v$ de l'onde ultrasonore dans l'air.],
  reponse :[
    - Distance parcourue pour 10 périodes spatiales : $10 lambda = x_(10) - x_0 = 18,6 - 10,0 = 8,60 "cm"$.
    - Longueur d'onde : $lambda = (8,60) / (10) = 0,860 "cm" = 8,60 "mm" = 8,60 times 10^(-3) "m"$.
    - Célérité : $v = (lambda) / (T) = (8,60 times 10^(-3)) / (25,0 times 10^(-6)) = 344 "m" dot.c "s"^(-1)$.
  ], hauteur: 2.4cm)

  #question("4",
  [*(VAL)* Exploiter le tableau des 6 binômes (document 2) : la moyenne vaut $overline(d) = 8,53 "cm"$ et l'écart-type expérimental vaut $s_(n-1) = 0,103 "cm"$. Calculer l'incertitude-type $u_A(d)$ de type A, en déduire $lambda_"moy"$ et $v_"moy"$.],
  reponse :[
    - $u_A(d) = (s_(n-1)) / (sqrt(6)) = (0,103) / (sqrt(6)) approx 0,042 "cm"$, donc $d = (8,53 plus.minus 0,04) "cm"$ (arrondi cohérent).
    - Longueur d'onde moyenne : $lambda_"moy" = 0,853 "cm" = 8,53 times 10^(-3) "m"$.
    - Célérité moyenne : $v_"moy" = (8,53 times 10^(-3)) / (25,0 times 10^(-6)) = 341 "m" dot.c "s"^(-1)$.
  ], hauteur: 2.4cm)

  #question("5",
  [*(VAL)* Comparer qualitativement la célérité moyenne obtenue ($v_"moy" = 341 "m" dot.c "s"^(-1)$) à la valeur de référence $v_"ref" = 340 "m" dot.c "s"^(-1)$. Citer une source possible d'écart expérimental (et l'effet d'une hausse de température de la salle).],
  reponse :[
    L'écart entre $v_"moy" = 341 "m" dot.c "s"^(-1)$ et $v_"ref" = 340 "m" dot.c "s"^(-1)$ est de $1 "m" dot.c "s"^(-1)$ (soit environ $0,3 %$) : la valeur expérimentale est *en très bon accord* avec la valeur de référence. Une température de la salle légèrement supérieure à $20 "°C"$ explique une célérité légèrement plus élevée (l'agitation thermique facilite la propagation), et un léger défaut d'alignement des capteurs modifie la lecture de $d$.
  ], hauteur: 2.4cm)

  #question("6",
  [*(AN/RAI)* On place maintenant le même émetteur et les mêmes récepteurs dans une enceinte fermée remplie d'hélium ($v_"He" = 900 "m" dot.c "s"^(-1)$). Indiquer si $T$, $f$ et $lambda$ sont modifiées, et calculer la nouvelle valeur de $lambda_"He"$.],
  reponse :[
    - La fréquence $f = 40,0 "kHz"$ et la période $T = 25,0 "µs"$ sont imposées par le GBF (la source) : elles restent *inchangées*.
    - La célérité augmente dans l'hélium ; la longueur d'onde augmente donc également :
    $ lambda_"He" = (v_"He") / (f) = (900) / (40,0 times 10^3) = 2,25 times 10^(-2) "m" = 2,25 "cm" $
  ], hauteur: 2.4cm)
]
