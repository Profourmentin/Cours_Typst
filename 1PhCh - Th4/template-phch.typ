// =============================================================================
// FICHIER : template-phch.typ
// Identité graphique : Physique-Chimie (Bleu pétrole, cyan doux & encadrés jaunes)
// Conforme à la spécification unifiée SPEC_ET_GUIDE_TYPST
// =============================================================================

// --- PALETTE DE COULEURS PHYSIQUE-CHIMIE ---
#let bleu-fonce = rgb("#005b8e")
#let bleu-clair = rgb("#e0f2f1")
#let bleu-bordure = rgb("#b2dfdb")
#let jaune-surligne = rgb("#fff9c4")
#let orange-accents = rgb("#ff9800")
#let orange-clair = rgb("#fff3e0")
#let violet-methode = rgb("#4527a0")
#let violet-clair = rgb("#ede7f6")
#let gris-placeholder = rgb("#f5f5f5")
#let gris-bordure = rgb("#cbd5e1")
#let noir-numerique = rgb("#000000")
#let vert-correction = rgb("#2e7d32")

// --- ÉTAT GLOBAL DU CORRIGÉ ---
#let state-corrige = state("corrige", false)

// --- 1. CONFIGURATION GLOBALE ---
#let conf(
  doc,
  discipline: "Physique-Chimie",
  niveau: "1ère Spécialité",
  type-doc: "Cours",
  auteur: "M. FOURMENTIN",
  corrige: false,
) = {
  state-corrige.update(corrige)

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
        align(left)[
          #text(size: 9pt, style: "italic")[#niveau — #discipline]
        ],
        align(center)[
          #text(size: 9pt, style: "italic")[#auteur]
        ],
        align(right)[
          #text(size: 9pt)[Page #counter(page).display("1 / 1", both: true)]
        ]
      )
    ]
  )

  set text(
    font: ("Roboto", "Liberation Sans", "DejaVu Sans"),
    size: 11pt,
    fill: noir-numerique,
    lang: "fr",
  )

  set par(
    justify: true,
    leading: 0.8em,
  )

  doc
}

// --- 2. EN-TÊTE & STRUCTURATION ---

#let header-chapitre(
  titre,
  numero: "",
  sous-titre: "",
  discipline: auto,
  niveau: auto,
  classe: "",
  info-eleve: false,
  duree: "",
) = {
  let disc = if discipline == auto { "Physique-Chimie" } else { discipline }
  let niv = if niveau == auto { "1ère Spécialité" } else { niveau }
  let meta = if numero != "" {
    upper(disc + " • " + niv + " — " + numero)
  } else {
    upper(disc + " • " + niv)
  }

// Titre de niveau 1 invisible visuellement mais capturé par #outline()
  {
    show heading: none
    heading(level: 1, offset: 0, outlined: true)[#titre]
    heading(level: 2, offset: 0, outlined: true)[Leçon]
  }

  block(
    width: 100%,
    fill: bleu-clair,
    inset: 12pt,
    radius: (top-right: 10pt, bottom-right: 10pt),
    stroke: (left: 4pt + bleu-fonce),
    below: 8pt,
  )[
    #grid(
      columns: (1fr, auto),
      align(left)[#text(fill: bleu-fonce, weight: "bold", size: 9pt)[#meta]],
      align(right)[
        #if classe != "" [
          #box(fill: bleu-fonce, inset: (x: 6pt, y: 2pt), radius: 3pt)[
            #text(fill: white, weight: "bold", size: 8pt)[#classe]
          ]
        ]
        #if duree != "" [
          #h(4pt)
          #box(fill: white, stroke: 0.8pt + bleu-fonce, inset: (x: 6pt, y: 2pt), radius: 3pt)[
            #text(fill: bleu-fonce, weight: "bold", size: 8pt)[⏱️ #duree]
          ]
        ]
      ]
    )
    #v(-10pt)
    #text(fill: bleu-fonce, weight: "bold", size: 18pt)[#titre]
    #if sous-titre != "" [
            #v(-5pt)
      #text(fill: black, style: "italic", size: 12pt)[#sous-titre]
    ]
  ]

  if info-eleve [
    #block(
      width: 100%,
      stroke: 1pt + bleu-fonce,
      fill: white,
      inset: 8pt,
      radius: 4pt,
      below: 10pt,
    )[
      #if duree != "" [
        #grid(
          columns: (2fr, 2fr, 1fr, 1fr),
          column-gutter: 12pt,
          text(size: 9.5pt)[*Nom :* #box(width: 100%, stroke: (bottom: 0.5pt + gray))],
          text(size: 9.5pt)[*Prénom :* #box(width: 100%, stroke: (bottom: 0.5pt + gray))],
          text(size: 9.5pt)[*Classe :* #box(width: 100%, stroke: (bottom: 0.5pt + gray))],
          text(size: 9.5pt)[*Note :* #box(width: 100%, stroke: (bottom: 0.5pt + gray))],
        )
      ] else [
        #grid(
          columns: (2fr, 2fr, 1fr),
          column-gutter: 14pt,
          text(size: 9.5pt)[*Nom :* #box(width: 100%, stroke: (bottom: 0.5pt + gray))],
          text(size: 9.5pt)[*Prénom :* #box(width: 100%, stroke: (bottom: 0.5pt + gray))],
          text(size: 9.5pt)[*Classe :* #box(width: 100%, stroke: (bottom: 0.5pt + gray))],
        )
      ]
    ]
  ]
}

#let header-partie(
  titre,
  numero: "",
  sous-titre: "",
  discipline: auto,
  niveau: auto,
  classe: "",
  info-eleve: false,
  duree: "",
) = {
  let disc = if discipline == auto { "Physique-Chimie" } else { discipline }
  let niv = if niveau == auto { "1ère Spécialité" } else { niveau }
  let meta = if numero != "" {
    upper(disc + " • " + niv + " — " + numero)
  } else {
    upper(disc + " • " + niv)
  }

// Titre de niveau 2 invisible visuellement mais capturé par #outline()
  {
    show heading: none
    heading(level: 2, offset: 0, outlined: true)[#titre]
  }
  
  block(
    width: 100%,
    fill: bleu-clair,
    inset: 12pt,
    radius: (top-right: 10pt, bottom-right: 10pt),
    stroke: (left: 4pt + bleu-fonce),
    below: 8pt,
  )[
    #grid(
      columns: (1fr, auto),
      align(left)[#text(fill: bleu-fonce, weight: "bold", size: 9pt)[#meta]],
      align(right)[
        #if classe != "" [
          #box(fill: bleu-fonce, inset: (x: 6pt, y: 2pt), radius: 3pt)[
            #text(fill: white, weight: "bold", size: 8pt)[#classe]
          ]
        ]
        #if duree != "" [
          #h(4pt)
          #box(fill: white, stroke: 0.8pt + bleu-fonce, inset: (x: 6pt, y: 2pt), radius: 3pt)[
            #text(fill: bleu-fonce, weight: "bold", size: 8pt)[⏱️ #duree]
          ]
        ]
      ]
    )
    #v(-10pt)
    #text(fill: bleu-fonce, weight: "bold", size: 18pt)[#titre]
    #if sous-titre != "" [
            #v(-5pt)
      #text(fill: black, style: "italic", size: 12pt)[#sous-titre]
    ]
  ]

  if info-eleve [
    #block(
      width: 100%,
      stroke: 1pt + bleu-fonce,
      fill: white,
      inset: 8pt,
      radius: 4pt,
      below: 10pt,
    )[
      #if duree != "" [
        #grid(
          columns: (2fr, 2fr, 1fr, 1fr),
          column-gutter: 12pt,
          text(size: 9.5pt)[*Nom :* #box(width: 100%, stroke: (bottom: 0.5pt + gray))],
          text(size: 9.5pt)[*Prénom :* #box(width: 100%, stroke: (bottom: 0.5pt + gray))],
          text(size: 9.5pt)[*Classe :* #box(width: 100%, stroke: (bottom: 0.5pt + gray))],
          text(size: 9.5pt)[*Note :* #box(width: 100%, stroke: (bottom: 0.5pt + gray))],
        )
      ] else [
        #grid(
          columns: (2fr, 2fr, 1fr),
          column-gutter: 14pt,
          text(size: 9.5pt)[*Nom :* #box(width: 100%, stroke: (bottom: 0.5pt + gray))],
          text(size: 9.5pt)[*Prénom :* #box(width: 100%, stroke: (bottom: 0.5pt + gray))],
          text(size: 9.5pt)[*Classe :* #box(width: 100%, stroke: (bottom: 0.5pt + gray))],
        )
      ]
    ]
  ]
}

#let checkbox = box(width: 8pt, height: 8pt, stroke: 1pt + black, radius: 1pt)

#let bloc-objectifs(items, titre: "Objectifs d'apprentissage") = block(
  width: 100%,
  stroke: 1pt + bleu-fonce,
  fill: white,
  inset: 10pt,
  radius: 4pt,
  below: 10pt,
)[
  #text(fill: bleu-fonce, weight: "bold", size: 10pt)[🎯 #upper(titre)]
  #v(4pt)
  #grid(
    columns: (1fr, 1fr),
    row-gutter: 8pt,
    column-gutter: 10pt,
    ..items.map(item => box[#checkbox #h(6pt) #text(size: 10pt)[#item]])
  )
]

#let section-title(numero, titre) = block(
  width: 100%,
  below: 10pt,
  above: 10pt,
)[
  #text(fill: bleu-fonce, weight: "bold", size: 14pt)[#numero. #titre]
  #v(-10pt)
  #line(length: 100%, stroke: 1pt + bleu-fonce)
]

#let image-placeholder(nom, prompt, hauteur: 5cm) = block(
  width: 100%,
  height: hauteur,
  fill: luma(240),
  stroke: (dash: "dashed", paint: gray),
  radius: 5pt,
  inset: 20pt,
  align(center + horizon)[
    *IMAGE : #nom* \     _Prompt Nano Banana :_     "#prompt"
  ]
)

// --- 3. BLOCS PÉDAGOGIQUES DE COURS ---

#let bloc-vocabulaire(terme, body) = block(
  width: 100%,
  stroke: 1pt + bleu-fonce,
  fill: jaune-surligne,
  inset: 10pt,
  radius: 4pt,
  breakable: false,
  above: 6pt,
  below: 10pt,
)[
  #text(fill: bleu-fonce, weight: "bold")[📖 #terme]   #body
]

#let bloc-notion(titre: "Définition", body) = block(
  width: 100%,
  stroke: (left: 4pt + bleu-fonce, rest: 1pt + bleu-fonce),
  fill: jaune-surligne,
  inset: 10pt,
  radius: 4pt,
  breakable: true,
  above: 8pt,
  below: 10pt,
)[
  #text(fill: bleu-fonce, weight: "bold")[#titre]   #v(2pt)
  #body
]

#let bloc-methode(titre: "Méthode", body) = block(
  width: 100%,
  stroke: (left: 4pt + violet-methode, rest: 1pt + rgb("#b39ddb")),
  fill: violet-clair,
  inset: 10pt,
  radius: 4pt,
  breakable: true,
  above: 8pt,
  below: 10pt,
)[
  #text(fill: violet-methode, weight: "bold")[📐 #titre]   #v(2pt)
  #body
]

#let bloc-retenir(titre: "À retenir", body) = block(
  width: 100%,
  stroke: 2pt + bleu-fonce,
  fill: white,
  inset: 12pt,
  radius: 6pt,
  breakable: true,
  above: 1.5em,
  below: 10pt,
)[
  #place(
    top + left,
    dy: -22pt,
    dx: 10pt,
    rect(fill: bleu-fonce, inset: 5pt, radius: 2pt)[
      #text(fill: white, size: 9pt, weight: "bold")[💡 #upper(titre)]
    ]
  )
  #body
]

#let bloc-document(id, titre, source: "", body) = block(
  width: 100%,
  stroke: 0.5pt + gray,
  fill: luma(252),
  inset: 10pt,
  radius: 2pt,
  above: 1.2em,
  below: 10pt,
)[
  #text(fill: bleu-fonce, weight: "bold", size: 10pt)[Doc. #id : #titre]
  #line(length: 100%, stroke: 0.5pt + bleu-fonce)
  #set text(size: 10pt)
  #body
  #if source != "" [
    #v(4pt)
    #align(right)[#text(size: 8.5pt, style: "italic", fill: gray)[Source : #source]]
  ]
]

#let bloc-activite(titre, duree: "", body) = {
  let label = if duree != "" { titre + " (" + duree + ")" } else { titre }
  block(
    width: 100%,
    stroke: 1pt + orange-accents,
    fill: orange-clair,
    inset: (top: 15pt, rest: 10pt),
    radius: 4pt,
    breakable: true,
    above: 15pt,
    below: 10pt,
  )[
    #place(
      top + center,
      dy: -23pt,
      rect(fill: orange-accents, inset: 4pt, radius: 2pt)[
        #text(fill: white, size: 9pt, weight: "bold")[#label]
      ]
    )
    #body
  ]
}

#let bloc-questions(body) = block(
  width: 100%,
  inset: (left: 15pt),
  stroke: (left: 2pt + orange-accents),
  above: 1em,
  below: 1em,
)[
  #text(fill: orange-accents, weight: "bold", size: 10pt)[📝 QUESTIONS]   #set enum(indent: 5pt, numbering: "1.a.")
  #body
]

// --- 4. ENTRAÎNEMENT, MÉMORISATION & ÉVALUATION ---

#let bloc-memoriser(chapitre: "", titre: "Mémoriser", body) = block(
  width: 100%,
  fill: white,
  stroke: (left: 4pt + vert-correction),
  inset: (left: 12pt, top: 8pt, bottom: 8pt),
  above: 1.5em,
  below: 10pt,
)[
  #text(fill: vert-correction, weight: "bold", size: 12pt)[🎓 #upper(titre)]
  #if chapitre != "" [
    #h(5pt) #text(style: "italic", size: 10pt, fill: gray)[#chapitre]
  ]
  #v(4pt)
  #body
]

#let bloc-appliquer(chapitre: "", titre: "Appliquer", body) = block(
  width: 100%,
  fill: white,
  stroke: (left: 4pt + vert-correction),
  inset: (left: 12pt, top: 8pt, bottom: 8pt),
  above: 1.5em,
  below: 10pt,
)[
  #text(fill: vert-correction, weight: "bold", size: 12pt)[✏️ #upper(titre)]
  #if chapitre != "" [
    #h(5pt) #text(style: "italic", size: 10pt, fill: gray)[#chapitre]
  ]
  #v(4pt)
  #body
]

#let bloc-exos(chapitre: "", titre: "Exercices d'application", body) = block(
  width: 100%,
  fill: white,
  stroke: (left: 4pt + vert-correction),
  inset: (left: 12pt, top: 8pt, bottom: 8pt),
  above: 1.5em,
  below: 10pt,
)[
  #text(fill: vert-correction, weight: "bold", size: 12pt)[📚 #upper(titre)]
  #if chapitre != "" [
    #h(5pt) #text(style: "italic", size: 10pt, fill: gray)[#chapitre]
  ]
  #v(4pt)
  #body
]

#let bloc-synthese(titre, temps: "20 min", contexte: "", body) = block(
  width: 100%,
  stroke: 1pt + bleu-fonce,
  inset: 14pt,
  radius: 4pt,
  breakable: false,
  fill: white,
  above: 12pt,
  below: 12pt,
)[
  #grid(
    columns: (1fr, auto),
    text(fill: bleu-fonce, weight: "bold", size: 12pt)[#titre],
    text(style: "italic", size: 10pt, weight: "bold")[⏱️ #temps]
  )
  #if contexte != "" [
    #v(6pt)
    #block(fill: gris-placeholder, inset: 10pt, radius: 4pt, width: 100%)[
      #text(weight: "bold", size: 10pt)[Contexte : ]
      #text(style: "italic", size: 10pt)[#contexte]
    ]
  ]
  #v(6pt)
  #body
]

// --- 5. BLOC POLYVALENT CONFIGURABLE ---

#let bloc-custom(
  titre: "",
  icone: "💡",
  couleur-fond: auto,
  couleur-bordure: auto,
  couleur-texte: auto,
  style-titre: "badge",
  breakable: true,
  body,
) = {
  let c-bord = if couleur-bordure == auto { bleu-fonce } else { couleur-bordure }
  let c-fond = if couleur-fond == auto { bleu-clair } else { couleur-fond }
  let c-txt = if couleur-texte == auto { c-bord } else { couleur-texte }
  let top-inset = if titre != "" and style-titre == "badge" { 15pt } else { 10pt }

  v(if titre != "" and style-titre == "badge" { 10pt } else { 6pt })
  block(
    width: 100%,
    stroke: 1pt + c-bord,
    radius: 4pt,
    inset: (x: 10pt, top: top-inset, bottom: 10pt),
    fill: c-fond,
    breakable: breakable,
    below: 10pt,
  )[
    #if titre != "" [
      #if style-titre == "badge" [
        #place(
          top + left,
          dy: -22pt,
          dx: 10pt,
          rect(fill: c-bord, inset: 4pt, radius: 2pt)[
            #text(fill: white, size: 9pt, weight: "bold")[#icone #upper(titre)]
          ]
        )
      ] else [
        #text(fill: c-txt, weight: "bold", size: 10.5pt)[#icone #titre]
        #v(3pt)
      ]
    ]
    #body
  ]
}

// --- 6. PRIMITIVES DE QUESTIONS & RÉPONSES ---

#let lignes-reponse(n) = {
  for i in range(n) [
    #v(3.5mm)
    #line(length: 100%, stroke: (dash: "dotted", paint: gray))
  ]
}

#let reponse(contenu, longueur: 3cm, visible: auto) = context {
  let vis = if visible == auto { state-corrige.get() } else { visible }
  if vis {
    text(fill: vert-correction, weight: "bold")[#contenu]
  } else {
    h(longueur)
  }
}

#let bloc-reponse(contenu, hauteur: 2cm, lignes: false, visible: auto) = context {
  let vis = if visible == auto { state-corrige.get() } else { visible }
  v(-6pt)
  block(
    height: if vis { auto } else { hauteur },
    width: 100%,
    inset: 4pt,
    {
      if vis {
        align(left + horizon)[
          #text(fill: vert-correction, weight: "bold")[#contenu]
        ]
      } else if lignes {
        let nb = if type(hauteur) == length { calc.max(1, int(hauteur / 7mm)) } else { 3 }
        lignes-reponse(nb)
      } else {
        none
      }
    }
  )
  v(-4pt)
}

#let question(num, texte, reponse: "", hauteur: auto, visible: auto) = context {
  let vis = if visible == auto { state-corrige.get() } else { visible }
  block(width: 100%, above: 6pt, below: 6pt)[
    #h(1em) *#num.* #texte
    #if vis and reponse != "" [
      #block(
        width: 100%,
        radius: 2pt,
        inset: 4pt,
      )[
        #align(left + horizon)[
          #text(fill: vert-correction, weight: "bold")[#reponse]
        ]
      ]
    ] else if not vis and hauteur != auto [
      #block(height: hauteur, width: 100%)[]
    ]
  ]
}
