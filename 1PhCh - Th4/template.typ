// =============================================================================
// FICHIER: template.typ
// =============================================================================



// --- PALETTE DE COULEURS (Définies en dehors pour être accessibles partout) ---
#let bleu-fonce = rgb("#005b8e")
#let bleu-clair = rgb("#e0f2f1")
#let jaune-surligne = rgb("#fff9c4")
#let orange-accents = rgb("#ff9800")
#let gris-placeholder = rgb("#f5f5f5")
#let noir-numerique = rgb("#000000")
#let vert-correction = rgb("#2e7d32")

// --- FONCTION DE CONFIGURATION PRINCIPALE ---
// C'est ici que la magie opère. Cette fonction applique les styles au document.
#let conf(doc) = {
  
  // 1. Configuration de la page
  set page(
    paper: "a4",
    margin: (x: 1cm, y: 1cm),
    flipped: false,
    footer: context [
      #v(-5pt)
      #line(length: 100%, stroke: 0.5pt + gray)
      #v(-5pt)
      #grid(
        columns: (1fr, 1fr, 1fr),
        // Partie Gauche
        align(left)[
          #text(size: 9pt, style: "italic")[1ere - Spécialité]
        ],
        // Partie centre
        align(center)[
          #text(size: 9pt, style: "italic")[M. FOURMENTIN]
        ],
        // Partie Droite
        align(right)[
          #text(size: 9pt)[Page #counter(page).display("1 / 1")]
        ]
      )
    ]
  )

  // 2. Configuration du texte global
  set text(
    font: "Roboto",
    size: 11pt,
    lang: "fr"
  )

  // 3. Configuration des paragraphes
  set par(
    justify: true,
    leading: 0.8em
  )

  // 4. Affiche le contenu du document avec ces règles
  doc
}

// --- COMPOSANTS GRAPHIQUES (Restent accessibles individuellement) ---

#let header-chapitre(titre, sous-titre, couleur-fond: bleu-clair, couleur-texte: bleu-fonce) = block(
  width: 100%,
  fill: bleu-clair,
  inset: 12pt,
  radius: (top-right: 10pt, bottom-right: 10pt),
  stroke: (left: 4pt + couleur-texte)
)[
  #text(fill: couleur-texte, weight: "bold", size: 18pt)[#titre] \
  #v(2pt)
  #text(fill: black, style: "italic", size: 12pt)[#sous-titre]
]
#let checkbox = box(width: 8pt, height: 8pt, stroke: 1pt + black, radius: 1pt)
#let bloc-objectifs(items) = block(
  width: 100%,
  stroke: 1pt + bleu-fonce,
  fill: white,
  inset: 10pt,
  radius: 4pt
)[
  #text(fill: bleu-fonce, weight: "bold", size: 10pt)[🎯 OBJECTIFS D'APPRENTISSAGE]
  #grid(
    columns: (1fr, 1fr),
    row-gutter: 8pt, column-gutter: 10pt,
    ..items.map(item =>box[#checkbox #h(6pt) #text(size: 10pt)[#item]])
  )
]

#let section-title(number, title, color: bleu-fonce) = block(
  width: 100%,
  below: 10pt,
  above: 10pt
)[
  #text(fill: color, weight: "bold", size: 14pt)[#number. #title]
  #v(-10pt)
  #line(length: 100%, stroke: 1pt + color)
]

#let bloc-activite(titre, content) = block(
  width: 100%,
  stroke: 1pt + orange-accents,
  fill: rgb("#fff3e0"),
  inset: (top: 15pt, rest: 10pt),
  radius: 4pt,
  breakable: true,
  above: 15pt,
  below: 10pt
)[
  #place(
    top + center,
    dy: -23pt,
    rect(fill: orange-accents, inset: 4pt, radius: 2pt)[
      #text(fill: white, size: 9pt, weight: "bold")[#titre]
    ]
  )
  #content
]

#let vocab-box(titre, content) = block(
  width: 100%,
  stroke: 1pt + bleu-fonce,
  fill: jaune-surligne,
  inset: 10pt,
  radius: 4pt,
  breakable: false,
  below: 10pt
)[
  #text(fill: bleu-fonce, weight: "bold")[#titre] \
  #content
]

#let image-placeholder(nom, prompt) = block(
  width: 100%, height: 5cm, fill: luma(240), stroke: (dash: "dashed", paint: gray), radius: 5pt, inset: 20pt,
  align(center + horizon)[
    *IMAGE : #nom* \ \
    _Prompt Nano Banana :_ \
    "#prompt"
  ]
)

// --- NOUVEAUX COMPOSANTS ENRICHIS ---

// Bloc "À RETENIR" - Pour les définitions et lois de physique importantes
#let bloc-retenir(content) = block(
  width: 100%,
  stroke: 2pt + bleu-fonce,
  fill: white,
  inset: 12pt,
  radius: 6pt,
  breakable: true,
  above: 1.5em
)[
  #place(
    top + left,
    dy: -22pt,
    dx: 10pt,
    rect(fill: bleu-fonce, inset: 5pt, radius: 2pt)[
      #text(fill: white, size: 9pt, weight: "bold")[💡 À RETENIR]
    ]
  )
  #content
]

// Bloc "DOCUMENT" - Pour les textes, données ou graphiques à analyser
#let bloc-document(id, titre, content) = block(
  width: 100%,
  stroke: 0.5pt + gray,
  fill: luma(252),
  inset: 10pt,
  radius: 2pt,
  above: 1.5em
)[
  #text(fill: bleu-fonce, weight: "bold", size: 10pt)[Doc. #id : #titre]
  #line(length: 100%, stroke: 0.5pt + bleu-fonce)
  #set text(size: 10pt)
  #content
]

// Bloc "QUESTIONS" - Mise en forme spécifique pour l'analyse de documents
#let bloc-questions(content) = block(
  width: 100%,
  inset: (left: 15pt),
  stroke: (left: 2pt + orange-accents),
  above: 1em,
  below: 1em
)[
  #text(fill: orange-accents, weight: "bold", size: 10pt)[📝 QUESTIONS] \
  #set enum(indent: 5pt, numbering: "1.a.")
  #content
]

// Bloc "EXERCICES" - Référençant un paragraphe
#let bloc-exos(titre-paragraphe, content) = block(
  width: 100%,
  fill: white,
  stroke: (left: 4pt + vert-correction),
  inset: (left: 12pt, top: 8pt, bottom: 8pt),
  above: 2em
)[
  #text(fill: vert-correction, weight: "bold", size: 12pt)[📚​ EXERCICES D'APPLICATION]
  #h(5pt) #text(style: "italic", size: 10pt, fill: gray)[#titre-paragraphe]
  
  #content
]

// Bloc "Appliquer" - Référençant un paragraphe
#let bloc-appliquer(titre-paragraphe, content) = block(
  width: 100%,
  fill: white,
  stroke: (left: 4pt + vert-correction),
  inset: (left: 12pt, top: 8pt, bottom: 8pt),
  above: 2em
)[
  #text(fill: vert-correction, weight: "bold", size: 12pt)[✏️ APPLIQUER]
  #h(5pt) #text(style: "italic", size: 10pt, fill: gray)[#titre-paragraphe]
  
  #content
]

// Bloc "Mémoriser" - Référençant un paragraphe
#let bloc-mémorisation(titre-paragraphe, content) = block(
  width: 100%,
  fill: white,
  stroke: (left: 4pt + vert-correction),
  inset: (left: 12pt, top: 8pt, bottom: 8pt),
  above: 2em
)[
  #text(fill: vert-correction, weight: "bold", size: 12pt)[🎓 MÉMORISER]
  #h(5pt) #text(style: "italic", size: 10pt, fill: gray)[#titre-paragraphe]
  
  #content
]

#let bloc-synthese(titre, temps, contexte, questions) = block(
  width: 100%,
  stroke: 1pt + bleu-fonce,
  inset: 14pt,
  radius: 4pt,
  breakable: false,
  fill: white
)[
  #grid(
    columns: (1fr, auto),
    text(fill: bleu-fonce, weight: "bold", size: 12pt)[#titre],
    text(style: "italic", size: 10pt, weight: "bold")[⏱️ #temps]
  )
  #block(fill: gris-placeholder, inset: 10pt, radius: 4pt, width: 100%)[
    #text(weight: "bold", size: 10pt)[Contexte :] 
    #text(style: "italic", size: 10pt)[#contexte]
  ]
  #questions
]


// --- GESTION DE L'AFFICHAGE (PROF vs ÉLÈVE) ---
// Mettez cette variable à 'true' pour générer le corrigé

// Fonction pour cacher ou montrer du contenu
#let reponse(contenu, longueur, visible) = {
  if visible {
    // Si mode prof : on affiche la réponse en vert

    text(fill: vert-correction, weight: "bold")[#contenu]
  } else {
    h(longueur)
  }
}

// Fonction pour créer une zone de réponse à hauteur fixe
// content : La réponse (texte, formule...)
// hauteur : La hauteur réservée (ex: 3cm, 10%)
#let Bloc-reponse(content, hauteur, visible) = {
  v(-10pt)
  block(
    height: hauteur,
//    stroke: gray,
    
    width: 100%,          // Prend toute la largeur de la page
    {
      if visible {
        // En mode prof : on affiche la réponse en vert (ou autre couleur définie)
        if (hauteur == auto){
            v(8pt)
          }
        align(left + horizon)[ // On centre la réponse dans la boîte
           #text(fill: vert-correction, weight: "bold")[#content]
        ]
        if (hauteur == auto){
            v(8pt)
          }
        
      } else {
        // En mode élève : le contenu est vide, mais le bloc garde sa hauteur.
        // On ne met rien ici, le paramètre 'height' du bloc assure l'espace.
        none
      }
    }  
  )
  v(-5pt)
}

#let question(num, texte, reponse, visible, hauteur : auto) = {
  text()[#h(1em) *#num.* #texte] 
  block(
    height: hauteur,
    width: 100%,
    radius: 2pt,
    inset: 4pt,
    {
      if visible {
        align(left + horizon)[
          #text(fill: vert-correction, weight: "bold")[#reponse]
        ]
      } else {
        none
      }
    }
  )
}