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
  "Act1 : Ondes mécaniques progressives",
  numero: "Activité 1",
  sous-titre: "Th4Ch1 — Ondes mécaniques",
)

#section-title("I", "Situation problème et documents")

Dans la vie quotidienne comme en laboratoire, de nombreuses perturbations se propagent : un choc dans un solide, une vague humaine dans un stade ou les secousses produites lors d'un séisme.

*Problématique :* Comment définir et caractériser une onde mécanique progressive, sa direction de déformation et sa vitesse de propagation ?

#bloc-document("1", "Trois situations de propagation mécanique")[
  #align(center)[#image("/Chapitre 2/images/act1_types_ondes.svg", width: 100%)]
  - *Expérience A (double pendule et barre métallique) :* on écarte la bille 1 puis on la lâche. Au moment du choc sur la barre, la bille 2 se met en mouvement quelques fractions de milliseconde plus tard, sans que la barre ne se déplace globalement.
  - *Situation B (ola dans un stade) :* 10 spectateurs alignés et espacés de $0,60 "m"$ se lèvent puis se rassoient successivement. La déformation parcourt la rangée du premier au dixième spectateur en $tau = 1,8 "s"$.
  - *Situation C (ondes sismiques P et S) :* lors d'un séisme, la roche subit deux types de perturbations. Les ondes *P* (primaires, $v_"P" = 6,0 "km" dot.c "s"^(-1)$) provoquent une compression-dilatation parallèle à la propagation ; les ondes *S* (secondaires, $v_"S" = 4,0 "km" dot.c "s"^(-1)$) provoquent un cisaillement perpendiculaire à la propagation.
]

#bloc-document("2", "Propagation d'une perturbation le long d'une corde")[
  On filme à grande vitesse une corde tendue horizontalement après avoir imprimé une brève secousse verticale à l'une de ses extrémités. On repère un point $A$ situé à $x_A = 0,40 "m"$ de la source et un point $B$ situé à $x_B = 1,90 "m"$ de la source.
  - Le sommet de la perturbation passe au point $A$ à la date $t_A = 0,10 "s"$.
  - Le même sommet passe au point $B$ à la date $t_B = 0,40 "s"$.
  - Un petit ruban adhésif rouge collé au point $A$ monte puis redescend à sa position initiale.
]

#bloc-custom(titre: "Sécurité au laboratoire", icone: "⚠️")[
  Lors de la manipulation d'une corde élastique ou d'un grand ressort métallique (_Slinky_), ne jamais lâcher brusquement une extrémité tendue vers un camarade afin d'éviter tout risque de projection ou de pincement.
]

#section-title("II", "Analyse et modélisation")

#bloc-questions[
  #question("1",
  [*(APP)* À partir des situations A, B et C du document 1, indiquer ce qui est transporté de proche en proche et préciser si la matière elle-même subit un déplacement global.],
  reponse :[
    Dans les trois situations, c'est une *perturbation mécanique* (et donc de l'*énergie*) qui se propage de proche en proche. La matière (barre métallique, spectateurs, roche terrestre) ne subit *aucun transport global* : chaque élément oscille puis revient à sa position d'équilibre initiale.
  ], hauteur: 2.2cm)

  #question("2",
  [*(APP)* Classer les quatre perturbations suivantes en *ondes transversales* ou *ondes longitudinales* en justifiant par les directions de perturbation et de propagation : barre métallique frappée, ola, onde P, onde S.],
  reponse :[
    - *Barre métallique (A)* et *onde sismique P (C)* : la déformation (compression-dilatation) est *parallèle* à la direction de propagation $arrow.r$ *ondes longitudinales*.
    - *Ola (B)* et *onde sismique S (C)* : la déformation (verticale / cisaillement) est *perpendiculaire* à la direction de propagation $arrow.r$ *ondes transversales*.
  ], hauteur: 2.6cm)

  #question("3",
  [*(AN/RAI)* Calculer la célérité $v_"ola"$ de la ola décrite dans le document 1. _(Attention au nombre d'intervalles entre 10 spectateurs !)_],
  reponse :[
    Entre 10 spectateurs espacés de $0,60 "m"$, il y a $9$ intervalles, donc la distance parcourue vaut :
    $d = 9 times 0,60 = 5,40 "m"$.
    Le retard vaut $tau = 1,8 "s"$.
    Ainsi : $v_"ola" = (d) / (tau) = (5,40) / (1,8) = 3,0 "m" dot.c "s"^(-1)$.
  ], hauteur: 2.2cm)

  #question("4",
  [*(REA)* Exploiter le document 2 pour déterminer le retard $tau$ de la perturbation en $B$ par rapport à $A$, puis calculer la célérité $v$ de l'onde le long de la corde.],
  reponse :[
    - Distance entre $A$ et $B$ : $d = x_B - x_A = 1,90 - 0,40 = 1,50 "m"$.
    - Retard : $tau = t_B - t_A = 0,40 - 0,10 = 0,30 "s"$.
    - Célérité : $v = (d) / (tau) = (1,50) / (0,30) = 5,0 "m" dot.c "s"^(-1)$.
  ], hauteur: 2.4cm)

  #question("5",
  [*(AN/RAI)* Un ruban rouge est collé en $A$ (document 2). Décrire son mouvement et expliquer pourquoi une explosion spatiale dans le vide ne produit aucun son audible pour un astronaute.],
  reponse :[
    - Le ruban rouge effectue un mouvement vertical (monte puis redescend) avant de retrouver sa position initiale : il ne se déplace pas horizontalement vers $B$.
    - Une onde sonore est une *onde mécanique* : elle a besoin d'un *milieu matériel* (air, eau, solide) pour se propager de proche en proche. Dans le vide, il n'y a pas de matière : le son ne s'y propage pas.
  ], hauteur: 2.4cm)

  #question("6",
  [*(COM)* Proposer en deux phrases une définition synthétique d'une *onde mécanique progressive* en intégrant les mots clés : _perturbation_, _milieu matériel_, _énergie_, _matière_.],
  reponse :[
    Une onde mécanique progressive est la propagation d'une *perturbation* dans un *milieu matériel*, de proche en proche, à une célérité $v$ dépendant des propriétés du milieu. Elle s'accompagne d'un transport d'*énergie*, sans transport global de *matière*.
  ], hauteur: 2.0cm)
]

#bloc-custom(titre: "Coup de pouce — Calcul du retard et de la distance", icone: "💡")[
  Si $N$ objets régulièrement espacés d'une distance $ell$ sont alignés, la distance entre le premier et le dernier est $(N - 1) times ell$. Pensez à vérifier les dates $t_B > t_A$ pour obtenir un retard positif $tau = t_B - t_A$.
]
