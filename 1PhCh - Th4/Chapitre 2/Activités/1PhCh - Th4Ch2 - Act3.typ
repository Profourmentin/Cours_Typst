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
  "Act3 : Visualiser et simuler une onde périodique",
  numero: "Activité 3",
  sous-titre: "Th4Ch1 — Ondes mécaniques",
)

#section-title("I", "Situation problème et documents")

Une onde progressive devient *périodique* lorsque la source entretient une perturbation qui se répète identique à elle-même à intervalles réguliers. Pour étudier simultanément son évolution dans le temps et dans l'espace, on combine une expérience de laboratoire (cuve à ondes) et une simulation numérique en Python.

*Problématique :* Comment visualiser et modéliser numériquement la double périodicité (temporelle et spatiale) d'une onde progressive sinusoïdale ?

#bloc-document("1", "Observation à la cuve à ondes et simulation Python")[
  #align(center)[#image("/Chapitre 2/images/act3_simulation_cuve_ondes.svg", width: 100%)]
  - *À gauche (cuve à ondes) :* une pointe reliée à un vibreur de fréquence $f = 20 "Hz"$ frappe périodiquement la surface de l'eau. En éclairage stroboscopique, les rides circulaires paraissent immobiles. La distance entre deux crêtes consécutives (points $A$ et $B$) est $lambda = 1,5 "cm"$.
  - *À droite (simulation Python) :* on modélise une onde progressive sinusoïdale se propageant selon l'axe $(O x)$ positif par la fonction mathématique :
  $y(x, t) = A times sin(2 pi times ((t) / (T) - (x) / (lambda)))$
  avec $A = 1,0 "cm"$, $T = 0,50 "s"$ et $lambda = 2,0 "m"$.
]

#bloc-document("2", "Programme Python à compléter (simulation d'une onde progressive)")[
```python
import numpy as np
import matplotlib.pyplot as plt

# Parametres de l'onde progressive sinusoidale
A = 1.0        # Amplitude (cm)
T = 0.50       # Periode temporelle (s)
lam = 2.0      # Longueur d'onde (m)

# Axe spatial x de 0 a 5,0 m
x = np.linspace(0, 5.0, 500)

# Calcul de l'elongation y(x, t) aux instants t = 0 et t = T / 4
def onde(x, t, A, T, lam):
    return A * np.sin(2 * np.pi * (____ - ____))   # A COMPLETER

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
  _Contrat d'usage numérique :_ le code doit être compris, complété et testé sans recourir à une IA générative pour produire une réponse non vérifiée.
]

#section-title("II", "Analyse expérimentale et simulation numérique")

#bloc-questions[
  #question("1",
  [*(APP)* À partir de la cuve à ondes (document 1, à gauche), calculer la période temporelle $T$ du vibreur. Identifier la grandeur représentée par la distance $A B$.],
  reponse :[
    - Période temporelle : $T = (1) / (f) = (1) / (20) = 0,050 "s" = 50 "ms"$.
    - La distance entre deux crêtes consécutives $A$ et $B$ est la *longueur d'onde* (période spatiale) : $lambda = 1,5 "cm" = 0,015 "m"$.
  ], hauteur: 2.0cm)

  #question("2",
  [*(AN/RAI)* Sur la cuve à ondes, comparer l'état vibratoire des points $A$ et $B$, puis des points $A$ et $C$ ($C$ est sur un creux tandis que $A$ est sur une crête). Exprimer la célérité $v$ des ondes à la surface de l'eau en fonction de $lambda$ et $f$, puis calculer $v$.],
  reponse :[
    - $A$ et $B$ sont tous deux sur une crête (séparés de $lambda$) : ils vibrent *en phase*.
    - $A$ est sur une crête et $C$ sur un creux : ils vibrent *en opposition de phase* (leurs distances à la source diffèrent de $(2k + 1) lambda / 2$, ici $S C - S A = 0,5 lambda = lambda / 2$).
    - Célérité : $v = (lambda) / (T) = lambda times f = 0,015 times 20 = 0,30 "m" dot.c "s"^(-1)$.
  ], hauteur: 2.6cm)

  #question("3",
  [*(REA)* Compléter la ligne `return` du programme Python (document 2) pour simuler correctement la fonction $y(x, t) = A sin(2 pi (t / T - x / lambda))$.],
  reponse :[
    ```python
    return A * np.sin(2 * np.pi * (t / T - x / lam))
    ```
  ], hauteur: 1.6cm)

  #question("4",
  [*(AN/RAI)* Observer le graphe de la simulation Python (document 1, à droite) :
    - Vérifier graphiquement les valeurs de $A$ et de $lambda$.
    - De quelle distance $Delta x$ la crête située en $x = 1,5 "m"$ à $t = 0$ s'est-elle déplacée à $t = T / 4 = 0,125 "s"$ ? Dans quel sens l'onde se propage-t-elle ?],
  reponse :[
    - *Lecture graphique :* l'élongation maximale vaut $A = 1,0 "cm"$. Deux crêtes consécutives (ex. $x = 1,5 "m"$ et $x = 3,5 "m"$ à $t = 0$) sont espacées de $lambda = 2,0 "m"$.
    - *Déplacement de la crête :* à $t = T / 4 = 0,125 "s"$, la crête est passée de $x = 1,5 "m"$ à $x = 2,0 "m"$, soit $Delta x = +0,50 "m" = lambda / 4$. L'onde se propage donc dans le sens des $x$ *croissants* (vers la droite).
  ], hauteur: 2.8cm)

  #question("5",
  [*(VAL)* Calculer la célérité $v$ de l'onde simulée à partir de $v = Delta x / Delta t$, puis vérifier la cohérence avec la relation $v = lambda / T$.],
  reponse :[
    - À partir du déplacement observé : $v = (Delta x) / (Delta t) = (0,50) / (0,125) = 4,0 "m" dot.c "s"^(-1)$.
    - À partir de la relation fondamentale : $v = (lambda) / (T) = (2,0) / (0,50) = 4,0 "m" dot.c "s"^(-1)$.
    Les deux méthodes donnent exactement le même résultat : le modèle Python est cohérent.
  ], hauteur: 2.2cm)

  #question("6",
  [*(AN/RAI)* On modifie le script Python pour fixer `T = 0.25` sans changer le milieu (célérité inchangée à $v = 4,0 "m" dot.c "s"^(-1)$). Prévoir la nouvelle valeur de la variable `lam` à saisir dans le script pour rester physiquement réaliste.],
  reponse :[
    À célérité constante ($v = 4,0 "m" dot.c "s"^(-1)$), si $T$ est divisée par 2 ($T' = 0,25 "s"$), la longueur d'onde est également divisée par 2 :
    $lambda' = v times T' = 4,0 times 0,25 = 1,0 "m"$.
    Il faut donc modifier `lam = 1.0`.
  ], hauteur: 2.2cm)
]
