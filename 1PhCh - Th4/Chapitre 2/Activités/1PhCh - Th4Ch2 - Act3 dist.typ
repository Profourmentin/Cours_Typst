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
  "Act3 : Visualiser et simuler une onde périodique (travail autonome)",
  numero: "Activité 3 — Classe inversée",
  sous-titre: "Th4Ch1 — Ondes mécaniques",
  info-eleve: false,
  duree: "45 à 55 min (à la maison)",
)

#bloc-custom(titre: "Feuille de route — Comment travailler cette activité chez soi ?", icone: "🏠")[
  Cette activité est conçue pour être réalisée *en autonomie à la maison*, sans matériel de laboratoire. Préparez un cahier de brouillon, une calculatrice et un accès à un ordinateur (ou une tablette) avec navigateur web.

  + *Étape 1 (5 min) :* lire la situation problème et observer les documents 1 et 2.
  + *Étape 2 (15 min) :* exploiter la chronophotographie de la cuve à ondes (questions 1 et 2). _Facultatif (5 min) :_ reproduire le phénomène dans un plat creux rempli d'eau chez soi.
  + *Étape 3 (20 min) :* traduire le modèle mathématique fourni en Python, l'exécuter sur *Basthon* ou *Capytale* (lien sur l'ENT), puis tester l'influence de `A` et `T` (questions 3 à 5).
  + *Étape 4 (10 min) :* relever le défi ouvert de fin d'activité et noter une question éventuelle pour la mise en commun en classe (question 6).
]

#section-title("I", "Situation problème et documents")

Une onde progressive devient *périodique* lorsque la source entretient une perturbation qui se répète identique à elle-même à intervalles réguliers. Pour comprendre sa double périodicité (dans le temps et dans l'espace) sans disposer d'une cuve à ondes au domicile, on combine l'exploitation d'une *séquence vidéo stroboscopée* et d'une *simulation numérique en Python*.

*Problématique :* Comment déterminer la célérité d'une onde périodique à la surface de l'eau et modéliser sa propagation par le calcul numérique ?

#bloc-document("1", "Séquence vidéo et chronophotographie d'une cuve à ondes")[
  #align(center)[#image("/Chapitre 2/images/act3_simulation_cuve_ondes.svg", width: 100%)]
  - *À gauche (vue de dessus figée en éclairage stroboscopique) :* une pointe reliée à un vibreur de fréquence $f = 20 "Hz"$ frappe périodiquement la surface de l'eau. Les cercles pleins représentent les *crêtes* ; les cercles en pointillés représentent les *creux*.
  - *Échelle spatiale relevée sur l'image :* la distance entre deux crêtes consécutives $A$ et $B$ (sur un même rayon issu de la source $S$) mesure $A B = 1,5 "cm"$.
  - *Pointage vidéo (mesure indépendante) :* on filme la propagation d'une même crête en mode ralenti (sans stroboscope) avec une règle posée sous la cuve. On relève qu'une crête parcourt la distance $d = 6,0 "cm"$ pendant une durée $Delta t_"video" = 0,20 "s"$.
  - *À droite :* graphique obtenu avec le script Python pour les instants $t = 0 "s"$ et $t = T / 4 = 0,125 "s"$ (avec les paramètres initiaux du document 3).
]

#bloc-document("2", "Modèle mathématique fourni (onde progressive sinusoïdale)")[
  Pour décrire une onde progressive sinusoïdale se propageant sans amortissement selon l'axe $(O x)$ positif, on admet le modèle mathématique suivant :
  $y(x, t) = A times sin(2 pi times ((t) / (T) - (x) / (lambda)))$
  Clé de lecture des termes du modèle :
  - $y(x, t)$ : élongation (hauteur de la perturbation) du point d'abscisse $x$ à l'instant $t$ ;
  - $A$ : *amplitude* maximale de l'onde (ici exprimée en $"cm"$) ;
  - $t / T$ : terme assurant la *périodicité temporelle* de période $T$ (en $"s"$) ;
  - $-x / lambda$ : terme assurant la *périodicité spatiale* de longueur d'onde $lambda$ (en $"m"$) ; le signe *moins* traduit une propagation dans le sens des $x$ croissants (vers la droite).
]

#bloc-document("3", "Environnement Python autonome (Basthon / Capytale / Jupyter)")[
  Ouvrez un éditeur Python en ligne (sans installation : _Basthon_ ou _Capytale_ via l'ENT), recopiez le squelette ci-dessous puis complétez la fonction `onde` :
```python
import numpy as np
import matplotlib.pyplot as plt

# Parametres de l'onde progressive sinusoidale
A = 1.0        # Amplitude (cm)
T = 0.50       # Periode temporelle (s)
lam = 2.0      # Longueur d'onde (m)

# Axe spatial x de 0 a 5,0 m (500 points)
x = np.linspace(0, 5.0, 500)

# Traduction du modele mathematique y(x, t) fourni (document 2)
def onde(x, t, A, T, lam):
    # A ECRIRE : retourner la valeur de y(x, t) avec np.sin et np.pi
    pass

y0 = onde(x, 0.0, A, T, lam)
y1 = onde(x, T / 4, A, T, lam)

plt.plot(x, y0, label="t = 0 s", color="#005b8e")
plt.plot(x, y1, "--", label="t = T/4", color="#d95d39")
plt.xlabel("Position x (m)")
plt.ylabel("Elongation y (cm)")
plt.legend()
plt.grid(True)
plt.show()
```
  _Rappel numérique :_ en Python, la fonction sinus s'écrit `np.sin(...)`, la constante $pi$ s'écrit `np.pi`, et la multiplication s'écrit `*`.
  _Contrat d'usage numérique :_ testez et modifiez le script vous-même avant de comparer avec une correction ou un pair ; n'utilisez pas une IA générative pour écrire le code à votre place.
]

#bloc-custom(titre: "Expérience facultative à la maison (5 min)", icone: "💧")[
  Versez environ $1 "cm"$ d'eau dans un plat creux large (ou une assiette à bord haut). Posez une règle graduée à côté et laissez tomber régulièrement une goutte d'eau (ou tapotez doucement le centre avec un doigt). Filmez la propagation circulaire vue du dessus avec un smartphone (mode ralenti) pour observer en réel la distance entre deux crêtes et l'absence de transport global de matière en posant un minuscule bout de papier flottant à la surface.
]

#section-title("II", "Analyse et simulation numérique")

#bloc-questions[
  #question("1",
  [*(APP)* Exploiter la cuve à ondes (document 1, à gauche) :
    - *a.* Calculer la période temporelle $T$ du vibreur de fréquence $f = 20 "Hz"$.
    - *b.* Identifier le nom de la grandeur physique représentée par la distance $A B$ entre deux crêtes consécutives.],
  reponse :[
    - *a.* $T = (1) / (f) = (1) / (20) = 0,050 "s" = 50 "ms"$.
    - *b.* La distance entre deux crêtes consécutives $A$ et $B$ est la *longueur d'onde* (période spatiale) : $lambda = 1,5 "cm" = 0,015 "m"$.
  ], hauteur: 2.2cm)

  #question("2",
  [*(AN/RAI)* Comparer l'état vibratoire des points $A$ et $B$, puis des points $A$ et $C$ ($C$ est situé sur un creux tandis que $A$ est sur une crête, avec $|S C - S A| = 0,5 lambda$). Exprimer puis calculer la célérité $v_"mod"$ prévue par le modèle périodique $v_"mod" = lambda times f$.],
  reponse :[
    - $A$ et $B$ sont sur deux crêtes consécutives (séparés de $lambda$ dans la direction de propagation) : ils vibrent *en phase*.
    - $A$ est sur une crête et $C$ sur un creux ($|S C - S A| = lambda / 2$) : ils vibrent *en opposition de phase*.
    - Célérité du modèle : $v_"mod" = lambda times f = 0,015 times 20 = 0,30 "m" dot.c "s"^(-1)$.
  ], hauteur: 2.6cm)

  #question("3",
  [*(VAL)* *Validation croisée (non circulaire) :* calculer la célérité expérimentale $v_"exp"$ à partir des données indépendantes du pointage vidéo (document 1), puis la comparer à $v_"mod"$. Conclure sur la validité de la relation $v = lambda times f$.],
  reponse :[
    - D'après le pointage vidéo (mesure indépendante de $f$ et $lambda$) :
    $ v_"exp" = (d) / (Delta t_"video") = (6,0 times 10^(-2)) / (0,20) = 0,30 "m" dot.c "s"^(-1) $
    - Comparaison : $v_"exp" = v_"mod" = 0,30 "m" dot.c "s"^(-1)$. La relation $v = lambda times f = lambda / T$ est donc *validée expérimentalement*.
  ], hauteur: 2.4cm)

  #question("4",
  [*(REA)* *Traduire et exécuter le modèle Python :*
    - *a.* Remplacer l'instruction `pass` du document 3 par la traduction en Python de $y(x, t) = A sin(2 pi (t / T - x / lambda))$.
    - *b.* Exécuter le programme et vérifier que les deux courbes obtenues sont identiques à celles du document 1 (à droite).
    - *c.* Modifier la valeur de `A` (essayer `A = 2.0`), exécuter, et décrire en une phrase l'effet observé.
    - *d.* Remettre `A = 1.0`, modifier `T` (essayer `T = 0.25` en gardant `lam = 2.0`), exécuter, et décrire l'effet observé sur le décalage entre les courbes à $t = 0$ et $t = T / 4$.],
  reponse :[
    - *a.* Instruction à écrire : `return A * np.sin(2 * np.pi * (t / T - x / lam))`.
    - *b.* Les deux courbes correspondent bien au tracé bleu (trait plein, $t = 0$) et orange (tirets, $t = T/4$).
    - *c.* Doubler `A` (`2.0`) double la hauteur maximale (les crêtes atteignent $+2,0 "cm"$ et les creux $-2,0 "cm"$) sans modifier les positions des crêtes ni $lambda$.
    - *d.* Diviser `T` par 2 (avec `lam` fixé) ne modifie pas la courbe spatiale à $t = 0$ ni le décalage relatif $lambda / 4$ à $t = T / 4$, mais signifie que la perturbation avance *deux fois plus vite* ($v = lambda / T = 8,0 "m" dot.c "s"^(-1)$).
  ], hauteur: 3.6cm)

  #question("5",
  [*(AN/RAI)* Exploiter le graphique de la simulation Python initiale ($A = 1,0 "cm"$, $T = 0,50 "s"$, $lambda = 2,0 "m"$) :
    - *a.* Lire graphiquement l'amplitude $A$.
    - *b.* Lire graphiquement la longueur d'onde $lambda$ (distance entre deux crêtes consécutives à $t = 0$).
    - *c.* Relever le déplacement $Delta x$ de la crête située en $x = 1,5 "m"$ à $t = 0$ vers sa nouvelle position à $t = T / 4 = 0,125 "s"$.
    - *d.* En déduire le sens de propagation de l'onde et vérifier que $v = Delta x / Delta t$ correspond à $lambda / T$.],
  reponse :[
    - *a.* $A = 1,0 "cm"$.
    - *b.* Deux crêtes consécutives à $t = 0$ (ex. $x = 1,5 "m"$ et $x = 3,5 "m"$) sont séparées de $lambda = 2,0 "m"$.
    - *c.* Entre $t = 0$ et $t = 0,125 "s"$, la crête passe de $x = 1,5 "m"$ à $x = 2,0 "m"$, soit $Delta x = +0,50 "m"$.
    - *d.* Comme $Delta x > 0$, l'onde se propage dans le sens des $x$ croissants (vers la droite). Sa célérité vaut $v = 0,50 / 0,125 = 4,0 "m" dot.c "s"^(-1) = 2,0 / 0,50 = lambda / T$.
  ], hauteur: 3.0cm)

  #question("6",
  [*(VAL / Tâche ouverte)* *Défi de retour en classe :* proposer une modification des paramètres `T`, `lam` et `x` dans votre script Python pour simuler fidèlement l'onde réelle de la cuve à ondes du document 1 ($v = 0,30 "m" dot.c "s"^(-1)$). Tester ensuite ce qui se passe lorsqu'on remplace le signe `-` par `+` dans la fonction `onde` et formuler une conjecture sur le sens de propagation.],
  reponse :[
    - Pour reproduire la cuve à ondes : `T = 0.050`, `lam = 0.015` (en $"m"$), et adapter la fenêtre spatiale `x = np.linspace(0, 0.06, 500)` (pour visualiser 4 longueurs d'onde).
    - En remplaçant `-` par `+` (`t / T + x / lam`), la courbe à $t = T / 4$ est décalée vers la *gauche* ($Delta x = -lambda / 4$) : le signe `+` modélise une onde se propageant dans le sens des $x$ *décroissants*.
  ], hauteur: 2.8cm)
]

#bloc-custom(titre: "Auto-vérification avant le retour en classe", icone: "✅")[
  Avant la séance en présentiel, cochez ce que vous savez faire seul(e) :
  - #checkbox Calculer $T$ à partir de $f$ (et inversement).
  - #checkbox Distinguer deux points en phase et en opposition de phase sur une vue de dessus.
  - #checkbox Expliquer la différence entre `v = Δx / Δt` (mesure cinématique) et `v = λ × f` (modèle périodique).
  - #checkbox Exécuter le script Python modifié et interpréter le signe `-` / `+` dans $y(x, t)$.

  _Question à noter pour la mise en commun :_ #lignes-reponse(3)
]
