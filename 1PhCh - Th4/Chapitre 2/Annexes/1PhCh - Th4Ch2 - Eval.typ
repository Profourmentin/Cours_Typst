#import "/template-phch.typ": *
#show: doc => conf(
  doc,
  discipline: "Physique-Chimie",
  niveau: "1ère Spécialité",
  type-doc: "Évaluation",
  auteur: "M. FOURMENTIN",
  corrige: true,
)

#header-chapitre(
  "Évaluation : Ondes mécaniques",
  numero: "Devoir surveillé",
  sous-titre: "Thème 4 : Ondes et signaux",
  info-eleve: true,
  duree: "1 h 00",
)

#bloc-custom(titre: "Consignes et cadre d'évaluation", icone: "📋")[
  - Durée : *1 h 00* — Barème indicatif : *20 points*.
  - Raisonnement rédigé attendu : pour tout calcul, indiquer (1) l'expression littérale, (2) les conversions SI, (3) l'application numérique et (4) la phrase réponse avec unité et chiffres significatifs cohérents.
  - _Usage des outils d'IA :_ strictement interdit pendant l'évaluation sommative ; l'évaluation porte sur votre démarche scientifique personnelle.
]

#bloc-synthese(
  "Exercice 1 : Localisation de l'épicentre d'un séisme (10 points)",
  temps: "30 min",
  contexte: "Un séisme modéré se déclenche en région méditerranéenne. La rupture de la roche en profondeur génère deux types d'ondes sismiques mécaniques : des ondes P (primaires, compression-dilatation) et des ondes S (secondaires, cisaillement vertical), supposées se propager en ligne droite jusqu'à une station sismologique voisine.",
)[
  #align(center)[#image("/Chapitre 2/images/eval_localisation_seisme.svg", width: 96%)]

  #question("1", "Expliquer pourquoi les ondes sismiques sont des ondes mécaniques progressives et préciser ce qu'elles transportent (1,5 pt — APP).", reponse: [
    Les ondes sismiques nécessitent un *milieu matériel* (les roches terrestres) pour se propager : ce sont des ondes mécaniques progressives. Elles transportent de l'*énergie* (responsable des secousses et dégâts) *sans transport global de matière*.
  ], hauteur: 2.0cm)

  #question("2", "Qualifier chacune des ondes P et S de transversale ou de longitudinale en justifiant brièvement (1,5 pt — APP).", reponse: [
    - *Onde P :* compression-dilatation parallèle à la direction de propagation $arrow.r$ *onde longitudinale*.
    - *Onde S :* cisaillement vertical perpendiculaire à la direction de propagation $arrow.r$ *onde transversale*.
  ], hauteur: 1.8cm)

  #question("3", "En utilisant les données du graphique (v_P = 6,0 km·s⁻¹ et v_S = 4,0 km·s⁻¹), justifier quelle onde arrive en premier à la station. Lire les dates t_P et t_S d'arrivée des deux ondes et calculer le retard Δt (2 pts — REA).", reponse: [
    - Comme $v_"P" = 6,0 "km" dot.c "s"^(-1) > v_"S" = 4,0 "km" dot.c "s"^(-1)$, l'onde P est plus rapide : elle arrive en premier.
    - Lecture sur le sismogramme : $t_"P" = 12,0 "s"$ et $t_"S" = 17,0 "s"$.
    - Retard : $Delta t = t_"S" - t_"P" = 17,0 - 12,0 = 5,0 "s"$.
  ], hauteur: 2.2cm)

  #question("4", "Notons D la distance entre l'épicentre et la station, et t₀ la date de déclenchement du séisme. Exprimer t_P et t_S en fonction de t₀, D, v_P et v_S. En déduire la relation littérale donnant D en fonction de Δt, v_P et v_S (2,5 pts — AN/RAI).", reponse: [
    - $t_"P" = t_0 + (D) / (v_"P")$ et $t_"S" = t_0 + (D) / (v_"S")$.
    - Par soustraction (ce qui élimine $t_0$) :
    $ Delta t = t_"S" - t_"P" = D times ((1) / (v_"S") - (1) / (v_"P")) $
    - On isole la distance $D$ :
    $ D = (Delta t) / ((1) / (v_"S") - (1) / (v_"P")) = (v_"P" times v_"S" times Delta t) / (v_"P" - v_"S") $
  ], hauteur: 2.8cm)

  #question("5", "Calculer la distance D entre l'épicentre et la station (en km), puis déterminer la date t₀ de déclenchement du séisme (2 pts — REA).", reponse: [
    - *Calcul de $D$ (vérifiable sans calculatrice) :*
    $ D = (6,0 times 4,0 times 5,0) / (6,0 - 4,0) = (120) / (2,0) = 60 "km" $
    (2 chiffres significatifs : $60 "km"$).
    - *Calcul de $t_0$ :* $t_0 = t_"P" - (D) / (v_"P") = 12,0 - (60) / (6,0) = 12,0 - 10,0 = 2,0 "s"$.
    Le séisme s'est déclenché $2,0 "s"$ après l'origine des temps.
  ], hauteur: 2.6cm)

  #question("6", "Une seule station permet-elle de déterminer la position géographique exacte de l'épicentre ? Expliquer brièvement la méthode utilisée par les sismologues (0,5 pt — COM).", reponse: [
    Non : une seule station ne fournit que la distance $D$, ce qui place l'épicentre sur un *cercle* de rayon $D$ centré sur la station. Il faut au moins *trois stations* (triangulation) pour déterminer le point d'intersection unique correspondant à l'épicentre.
  ], hauteur: 1.8cm)
]

#bloc-synthese(
  "Exercice 2 : Calibration acoustique d'une salle de concert (10 points)",
  temps: "30 min",
  contexte: "Avant un concert de guitare électrique dans une salle à 20 °C (célérité du son dans l'air : v_air = 340 m·s⁻¹), un ingénieur du son diffuse un signal acoustique pur sinusoïdal via une enceinte sur scène et l'enregistre à l'aide d'un microphone fixe.",
)[
  #align(center)[#image("/Chapitre 2/images/eval_guitare_acoustique.svg", width: 96%)]

  #question("1", "Préciser si l'enregistrement ci-dessus traduit la périodicité temporelle ou spatiale de l'onde sonore. Justifier à partir de l'axe des abscisses (1 pt — APP).", reponse: [
    L'axe des abscisses représente le *temps $t$* (en $"ms"$), mesuré par un microphone immobile (position $x$ fixée) : cette courbe traduit la *périodicité temporelle* de l'onde.
  ], hauteur: 1.8cm)

  #question("2", "Déterminer l'amplitude U_max et la période temporelle T du signal en mesurant le plus grand nombre entier possible de périodes complètes. Calculer ensuite sa fréquence f (2,5 pts — REA).", reponse: [
    - *Amplitude :* $U_"max" = 2,0 "V"$.
    - *Période :* entre $t = 0,0 "ms"$ et $t = 20,0 "ms"$, on compte exactement $5$ périodes complètes : $5 T = 20,0 "ms"$, soit $T = (20,0) / (5) = 4,00 "ms" = 4,00 times 10^(-3) "s"$.
    - *Fréquence :* $f = (1) / (T) = (1) / (4,00 times 10^(-3)) = 250 "Hz"$.
  ], hauteur: 2.6cm)

  #question("3", "La demi-étendue de lecture sur la durée totale 5T est estimée à a = 0,5 ms. Calculer l'incertitude-type u(5T) (type B), puis u(T) = u(5T) / 5. Écrire le résultat de T avec son incertitude-type (1,5 pt — VAL).", reponse: [
    - $u(5 T) = (a) / (sqrt(3)) = (0,5) / (sqrt(3)) approx 0,29 "ms"$.
    - $u(T) = (u(5 T)) / (5) = (0,289) / (5) approx 0,058 "ms"$, arrondi par excès à $0,06 "ms"$.
    - Résultat : $T = (4,00 plus.minus 0,06) "ms"$.
  ], hauteur: 2.2cm)

  #question("4", "Calculer la longueur d'onde λ_air de ce son dans l'air (en m). Préciser la plus petite distance non nulle séparant deux points de la salle vibrant en phase (1,5 pt — REA).", reponse: [
    - *Expression littérale :* $lambda_"air" = (v_"air") / (f) = v_"air" times T$.
    - *Application numérique :* $lambda_"air" = (340) / (250) = 1,36 "m"$.
    - Deux points consécutifs vibrant en phase sont séparés d'une longueur d'onde, soit $d_"min" = 1,36 "m"$.
  ], hauteur: 2.2cm)

  #question("5", "Un premier spectateur est situé à d₁ = 3,0 m de l'enceinte, et un second au fond de la salle à d₂ = 54 m. Calculer le retard τ du son reçu par le second spectateur par rapport au premier (1,5 pt — AN/RAI).", reponse: [
    - Distance supplémentaire parcourue : $Delta d = d_2 - d_1 = 54 - 3,0 = 51 "m"$.
    - Retard : $tau = (Delta d) / (v_"air") = (51) / (340) = 0,15 "s" = 150 "ms"$.
    Le son parvient au spectateur du fond avec un retard de $0,15 "s"$.
  ], hauteur: 2.0cm)

  #question("6", "Esprit critique : un élève affirme : « Si l'on remplissait la salle d'hélium (v_He = 900 m·s⁻¹), le son émis par la même enceinte deviendrait plus grave et sa longueur d'onde diminuerait. » Corriger cette affirmation en justifiant et calculer la nouvelle longueur d'onde λ_He (2 pts — 1 pt VAL, 1 pt COM).", reponse: [
    Cette affirmation contient *deux erreurs* :
    + La *fréquence* $f = 250 "Hz"$ est imposée par la source (l'enceinte) : elle reste *inchangée* lors du changement de milieu (le son n'est ni plus grave ni plus aigu).
    + Comme $v_"He" = 900 "m" dot.c "s"^(-1) > v_"air"$, la longueur d'onde *augmente* (et ne diminue pas) :
    $ lambda_"He" = (v_"He") / (f) = (900) / (250) = 3,60 "m" $
  ], hauteur: 2.6cm)
]

== Grille récapitulative des compétences évaluées

#align(center)[
  #table(
    columns: (auto, auto, auto, auto),
    inset: 6pt,
    align: center,
    [*Compétence BO*], [*Questions mobilisées*], [*Points*], [*Maîtrise (MI / MF / MS / TBM)*],
    [*APP* (S'approprier)], [Ex1 Q1, Q2 ; Ex2 Q1], [$4,0$], [],
    [*AN/RAI* (Analyser / Raisonner)], [Ex1 Q4 ; Ex2 Q5], [$4,0$], [],
    [*REA* (Réaliser)], [Ex1 Q3, Q5 ; Ex2 Q2, Q4], [$8,0$], [],
    [*VAL* (Valider)], [Ex2 Q3, Q6], [$2,5$], [],
    [*COM* (Communiquer)], [Ex1 Q6 ; Ex2 Q6], [$1,5$], [],
  )
]
