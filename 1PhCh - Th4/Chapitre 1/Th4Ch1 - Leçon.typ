#import "../template.typ": *
#show : conf
#let prof = true

// =============================================================================
// EN-TÊTE ET OBJECTIFS DU CHAPITRE
// =============================================================================

#header-chapitre(
  [Interaction Lumière-Matière],
  [Thème : Ondes et signaux — 1ère SPE]
)

#bloc-objectifs((
  [Citer les domaines du spectre électromagnétique ainsi leurs ordres de grandeur.],
  [Expliquer la complémentarité entre le modèle ondulatoire et le modèle particulaire.],
  [Utiliser les relations $c = lambda times nu$ et $E = h times nu$],
  [Exploiter un diagramme de niveaux d'énergie.]
))

// =============================================================================
// SECTION I : LE MODÈLE ONDULATOIRE ET LE SPECTRE ÉLECTROMAGNÉTIQUE
// =============================================================================

#section-title("I", [Le modèle ondulatoire et le spectre électromagnétique])

La lumière se propage dans le vide et dans les milieux matériels transparents sous la forme d'une onde électromagnétique (EM). Dans le vide, toutes les ondes électromagnétiques se propagent à la vitesse fondamentale $c = 3,00 times 10^8 "m" dot.c "s"^(-1)$. Une onde électromagnétique est caractérisée par sa fréquence $nu$ (en hertz) qui ne dépend que de la source, et par sa longueur d'onde dans le vide $lambda$ (en mètres) qui traduit sa périodicité spatiale. La fenêtre de la lumière visible par l'œil humain ne représente qu'une infime partie du spectre électromagnétique global.

#vocab-box([Notions clés du domaine ondulatoire], [
  - *Onde électromagnétique* : Signal périodique résultant de la propagation d'une perturbation couplée des champs électrique et magnétique, transportant de l'énergie sans transport de matière.
  - *Célérité ($c$)* : Vitesse de propagation de la lumière dans le vide, fixée à $c = 3,00 times 10^8 "m" dot.c "s"^(-1)$.
  - *Longueur d'onde ($lambda$)* : Distance parcourue par l'onde pendant une période temporelle $T$. S'exprime en mètres ($"m"$).
  - *Fréquence ($nu$)* : Nombre d'oscillations accomplies par l'onde par seconde, mesurée en hertz ($"Hz"$).
  - *Domaine visible* : Radiations perçues par l'œil humain, comprises entre $400 "nm"$ (violet) et $750 "nm"$ (rouge).
])

#align(center)[#image("Images/Ondes EM.png", width: 70%)]
#bloc-retenir([
  - La longueur d'onde dans le vide $lambda$ et la fréquence $nu$ d'une radiation sont liées à la célérité $c$ par la relation :
    $ lambda = c / nu quad <=> quad nu = c / lambda quad <=> quad c = lambda times nu $
    avec $lambda$ en mètres ($"m"$), $nu$ en hertz ($"Hz"$) et $c = 3,00 times 10^8 "m" dot.c "s"^(-1)$.
  - *Piège récurrent à éviter* : Toujours convertir la longueur d'onde $lambda$ de nanomètres ($"nm"$) en mètres ($"m"$) avant tout calcul : $1 "nm" = 10^(-9) "m"$.
  - *Domaine du visible* : $400 "nm" <= lambda <= 750 "nm"$.
  - Les domaines spectraux sont ordonnés par fréquence décroissante (ou longueur d'onde croissante) : Rayons $gamma$ > Rayons X > UV > Visible > Infrarouges (IR) > Micro-ondes > Ondes radio.
])

#bloc-appliquer([Exercice 1 : Caractérisation d'un laser Hélium-Néon], [
  Un laser Hélium-Néon utilisé en TP émet dans le vide une radiation lumineuse monochromatique rouge de longueur d'onde $lambda = 633 "nm"$.
  
  + Convertir la longueur d'onde $lambda$ en mètres ($"m"$) sous forme d'écriture scientifique.
    #Bloc-reponse([
      $1 "nm" = 10^(-9) "m"$, donc :
      $ lambda = 633 "nm" = 633 times 10^(-9) "m" = 6,33 times 10^(-7) "m" $
    ], 2.0cm, prof)
    
  + Déterminer la fréquence $nu$ de la radiation émise par ce laser.
    #Bloc-reponse([
      On utilise la relation $nu = c / lambda$ :
      $ nu = (3,00 times 10^8 "m" dot.c "s"^(-1)) / (6,33 times 10^(-7) "m") = 4,74 times 10^(14) "Hz" $
      La fréquence de la radiation est $4,74 times 10^(14) "Hz"$ (avec 3 chiffres significatifs).
    ], 2.5cm, prof)
    
  + Justifier pourquoi cette radiation appartient bien au domaine visible.
    #Bloc-reponse([
      La longueur d'onde $lambda = 633 "nm"$ est strictement comprise entre $400 "nm"$ et $750 "nm"$, ce qui correspond bien au domaine visible (couleur rouge).
    ], 1.5cm, prof)
])

// =============================================================================
// SECTION II : LE MODÈLE PARTICULAIRE ET LE CONCEPT DE PHOTON
// =============================================================================

#section-title("II", [Le modèle particulaire de la lumière et le concept de photon])

Si le modèle ondulatoire explique parfaitement la propagation de la lumière (diffraction, interférences), il est incapable d'expliquer l'émission et l'absorption localisées d'énergie par la matière. Au début du XXᵉ siècle, Max Planck et Albert Einstein ont introduit le *modèle particulaire* : la lumière est décrite comme un flux de quanta d'énergie indivisibles appelés *photons*. La lumière possède ainsi une dualité onde-particule : elle se propage comme une onde et échange de l'énergie comme un ensemble de particules.

#vocab-box([Concepts du modèle particulaire], [
  - *Photon* : Particule élémentaire de masse nulle et de charge électrique nulle, se déplaçant à la vitesse $c$ dans le vide, transportant un quantum d'énergie.
  - *Quantum d'énergie* : Quantité minimale et indivisible d'énergie échangée par un système microscopique.
  - *Constante de Planck ($h$)* : Constante fondamentale de la physique quantique : $h = 6,63 times 10^(-34) "J" dot.c "s"$.
  - *Électronvolt ($"eV"$*) : Unité d'énergie adaptée à l'échelle atomique : $1 "eV" = 1,60 times 10^(-19) "J"$.
])



#bloc-retenir([
  - L'énergie $E$ d'un photon associé à une onde électromagnétique de fréquence $nu$ et de longueur d'onde dans le vide $lambda$ est donnée par la relation de Planck-Einstein :
    $ E = h times nu = (h times c) / lambda $
    avec :
    - $E$ : énergie du photon en joules ($"J"$)
    - $h = 6,63 times 10^(-34) "J" dot.c "s"$ : constante de Planck
    - $nu$ : fréquence en hertz ($"Hz"$)
    - $lambda$ : longueur d'onde dans le vide en mètres ($"m"$)
  - *Conseil de calcul* : La formule donne l'énergie $E$ en Joules ($"J"$). Pour convertir cette énergie en électronvolts ($"eV"$), on divise par $1,60 times 10^(-19) "J" dot.c "eV"^(-1)$.
  - *Proportionnalité* : L'énergie d'un photon est proportionnelle à sa fréquence $nu$ et inversement proportionnelle à sa longueur d'onde $lambda$. Un photon UV est plus énergétique qu'un photon IR.
])

#bloc-appliquer([Exercice 2 : Énergie d'un photon de rayonnement ultraviolet], [
  Un équipement de stérilisation émet un rayonnement ultraviolet de fréquence $nu = 1,20 times 10^(15) "Hz"$.
  
  + Calculer l'énergie $E$ d'un photon associé à cette radiation en Joules ($"J"$).
    #Bloc-reponse([
      D'après la relation de Planck-Einstein $E = h times nu$ :
      $ E = (6,63 times 10^(-34) "J" dot.c "s") times (1,20 times 10^(15) "Hz") = 7,96 times 10^(-19) "J" $
    ], 2.5cm, prof)
    
  + Convertir cette énergie en électronvolts ($"eV"$).
    #Bloc-reponse([
      En divisant par la charge élémentaire $1,60 times 10^(-19) "J" dot.c "eV"^(-1)$ :
      $ E = (7,96 times 10^(-19) "J") / (1,60 times 10^(-19) "J" dot.c "eV"^(-1)) = 4,98 "eV" $
    ], 2.0cm, prof)
    
  + Déterminer la longueur d'onde $lambda$ associée et confirmer son appartenance au domaine UV.
    #Bloc-reponse([
      $ lambda = c / nu = (3,00 times 10^8) / (1,20 times 10^(15)) = 2,50 times 10^(-7) "m" = 250 "nm" $
      La longueur d'onde $lambda = 250 "nm"$ est inférieure à $400 "nm"$ : elle appartient bien au domaine des ultraviolets (UV).
    ], 2.5cm, prof)
])

// =============================================================================
// SECTION III : QUANTIFICATION DES NIVEAUX D'ÉNERGIE ET TRANSITIONS QUANTIQUES
// =============================================================================

#section-title("III", [Quantification des niveaux d'énergie et transitions quantiques])

À l'échelle atomique, l'énergie d'un atome ne varie pas de manière continue : elle est *quantifiée*. Un atome ne peut exister que dans des états d'énergie discrets représentés par des paliers sur un diagramme de niveaux d'énergie. Les interactions entre la lumière et la matière se traduisent par des saut d'énergie (transitions quantiques) accompagnés de l'absorption ou de l'émission d'un photon d'énergie bien déterminée.

#vocab-box([Vocabulaire de la physique quantique], [
  - *État fondamental* : Niveau d'énergie le plus bas de l'atome ($E_1$), le plus stable.
  - *État excité* : Tout niveau d'énergie supérieur à l'état fondamental ($E_2, E_3, ...$). L'atome y est instable.
  - *Seuil d'ionisation ($E_infinity = 0 "eV"*$)* : État où l'électron est totalement arraché du noyau (électron libre au repos).
  - *Absorption* : Transition d'un niveau inférieur $E_("inf")$ vers un niveau supérieur $E_("sup")$ en captant un photon incident.
  - *Émission* : Transition d'un niveau supérieur $E_("sup")$ vers un niveau inférieur $E_("inf")$ en libérant un photon.
])

#image("Images/Niveau énergie.PNG")

#bloc-retenir([
  - *Origine des énergies négatives* : Par convention, l'état d'ionisation correspond à $E_infinity = 0 "eV"$. Les états liés de l'atome étant plus stables, leurs niveaux d'énergie sont tous *négatifs* ($E_n < 0 "eV"$).
  - *Condition de Bohr* : Une transition entre deux niveaux $E_1$ et $E_2$ n'a lieu que si l'énergie du photon impliqué vérifie la conservation de l'énergie :
    $ Delta E = |E_("final") - E_("initial")| = E_("photon") = h times nu = (h times c) / lambda $
  - *Règle essentielle* : La variation d'énergie $Delta E$ et l'énergie du photon $E_("photon")$ sont *toujours strictement positives*.
  - Un atome est transparent à toute radiation dont l'énergie du photon ne correspond pas exactement à un écart $Delta E$ entre deux de ses niveaux d'énergie.
])

#bloc-appliquer([Exercice 3 : Transitions dans l'atome d'hydrogène], [
  On considère deux niveaux d'énergie très simplifiés de l'atome d'hydrogène :\ $E_1 = -3,40 "eV"$ et $E_2 = -1,51 "eV"$.
  
  + Expliquer pourquoi les niveaux d'énergie $E_1$ et $E_2$ de l'atome possèdent des valeurs négatives.
    #Bloc-reponse([
      Par convention, le niveau zéro ($E = 0 "eV"$) correspond à l'électron libre et éloigné (ionisation). L'atome étant un système lié par l'attraction électrostatique, ses états liés possèdent une énergie inférieure à l'état libre, d'où des valeurs négatives.
    ], 2.0cm, prof)
    
  + L'atome effectue une transition du niveau $E_2$ vers le niveau $E_1$. S'agit-il d'une émission ou d'une absorption ? Justifier.
    #Bloc-reponse([
      L'atome passe d'un niveau d'énergie supérieur $E_2 = -1,51 "eV"$ à un niveau inférieur $E_1 = -3,40 "eV"$. L'atome perd de l'énergie : il s'agit d'une *émission* de photon.
    ], 1.5cm, prof)
    
  + Calculer la variation d'énergie $Delta E$ associée en $"eV"$, puis la convertir en Joules ($"J"$).
    #Bloc-reponse([
      $ Delta E = |E_2 - E_1| = |-1,51 - (-3,40)| = 1,89 "eV" $
      En Joules : $ Delta E = 1,89 times 1,60 times 10^(-19) "J" dot.c "eV"^(-1) = 3,02 times 10^(-19) "J" $
    ], 2.5cm, prof)
    
  + Calculer la longueur d'onde $lambda$ du photon émis dans le vide et préciser la couleur de la raie associée.
    #Bloc-reponse([
      D'après la condition de Bohr, $lambda = (h times c) / (Delta E)$ :
      $ lambda = (6,63 times 10^(-34) times 3,00 times 10^8) / (3,02 times 10^(-19)) = 6,58 times 10^(-7) "m" = 658 "nm" $
      Cette longueur d'onde appartient au domaine visible et correspond à la raie rouge $H_alpha$ de l'hydrogène.
    ], 3.0cm, prof)
])

#v(0.5cm)

// =============================================================================
// SECTION IV : SPECTRES ATOMIQUES ET APPLICATIONS ASTROPHYSIQUES
// =============================================================================

#section-title("IV", [Spectres atomiques de raies et applications astrophysiques])

Chaque élément chimique possède un jeu de niveaux d'énergie unique dicté par sa structure électronique. Par conséquent, les longueurs d'onde des photons que cet élément peut émettre ou absorber forment une signature spectrale caractéristique ("empreinte digitale" optique de l'atome). Cette propriété est la base de la spectroscopie, utilisée pour déterminer la composition chimique des sources lumineuses lointaines telles que les étoiles.

#vocab-box([Typologie des spectres d'origine atomique], [
  - *Spectre continu d'origine thermique* : Spectre contenant toutes les longueurs d'onde d'un domaine sans interruption, émis par un corps dense et chaud (ex : filament, cœur d'une étoile).
  - *Spectre d'émission de raies* : Raies brillantes colorées sur fond noir, émises par un gaz chaud dilué lors de la déexcitation de ses atomes.
  - *Spectre d'absorption de raies* : Raies noires d'absorption se détachant sur le fond coloré d'un spectre continu, obtenues lorsqu'une lumière blanche traverse un gaz froid.
  - *Propriété d'invariance* : Un atome ne peut absorber que les radiations lumineuses qu'il est capable d'émettre.
])

#v(10pt)
#grid( columns: (1fr, 2fr), column-gutter: 10pt, align: (center + horizon, left),
  [
    #image("Images/Spectre Abs-Em.png", width: 90%)
    *A* : Spectre d'absorption \
    *B* : Spectre d'émission
  ],
  [
    #bloc-retenir([
      - Le spectre de raies (d'émission ou d'absorption) est la *signature spectrale unique* d'un atome.
      - Dans le spectre d'une étoile, le cœur chaud émet un spectre continu, tandis que les atomes de son atmosphère plus froide absorbent des radiations spécifiques.
      - Les raies sombres d'absorption (raies de Fraunhofer) permettent d'identifier les éléments chimiques présents dans la chromosphère des étoiles.
])    
  ]
)


#bloc-appliquer([Exercice 4 : Analyse spectrale de l'atmosphère d'une étoile], [
  Lors de l'observation du spectre d'une étoile, des astronomes repèrent une raie sombre d'absorption nette à la longueur d'onde $lambda = 486 "nm"$.
  
  + Expliquer pourquoi cette raie apparaît sous forme d'une bande sombre sur le spectre continu de l'étoile.
    #Bloc-reponse([
      La lumière continue émise par le cœur chaud de l'étoile traverse les gaz plus froids de son atmosphère. Les atomes du gaz absorbent les photons dont l'énergie correspond à leurs transitions quantiques, formant ainsi des raies sombres dans la direction de l'observation.
    ], 2.5cm, prof)
    
  + Calculer l'énergie $E_("photon")$ (en Joules puis en $"eV"$) associée à cette raie d'absorption.
    #Bloc-reponse([
      $lambda = 486 "nm" = 4,86 times 10^(-7) "m"$.
      $ E_("photon") = (h times c) / lambda = (6,63 times 10^(-34) times 3,00 times 10^8) / (4,86 times 10^(-7)) = 4,09 times 10^(-19) "J" $
      En électronvolts : $ E_("photon") = (4,09 times 10^(-19)) / (1,60 times 10^(-19)) = 2,56 "eV" $
    ], 4.5cm, prof)
    
  + L'atome d'hydrogène présente une transition d'énergie $Delta E = 2,55 "eV"$. Conclure quant à la présence d'hydrogène dans l'atmosphère de cette étoile.
    #Bloc-reponse([
      L'énergie mesurée de $2,56 "eV"$ coïncide (aux incertitudes de mesure près) avec l'écart d'énergie de $2,55 "eV"$ de l'atome d'hydrogène (raie $H_beta$). On en conclut que l'atmosphère de cette étoile contient de l'hydrogène.
    ], 2.0cm, prof)
])