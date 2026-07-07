#import "@preview/codly:1.3.0": *
#import "@preview/showybox:2.0.3": showybox

#let outer-note-dx = 4.3cm
#let running-head-y = 1.5cm
#let outer-note-width = 3.8cm

#let outer-note-left-inset = 0.35cm
#let outer-note-right-inset = 0.25cm

#let running-head-width = 10.5cm

#let title-page-number-dx = 0cm

// Página impar: margen exterior derecho
#let running-head-right-dx = outer-note-dx - outer-note-right-inset

// Página par: margen exterior izquierdo
#let running-head-left-dx = outer-note-dx - outer-note-left-inset

// Paleta inspirada en textos tipo Sears-Zemansky:
// número/cabeceras en azul + títulos principales
#let brand-blue = rgb("005587")
#let chapter = rgb("000")
#let soft-blue = rgb("EAF3FA")

#let warning-red = rgb("8F2D2D")
#let warning-fill = rgb("F7EAEA")

// Función principal que envuelve a todo el libro
#let libro(
  title: "Apunte de Programación Avanzada",
  subtitle: "Estructuras de Datos, C y Gestión de Memoria",
  authors: (),
  body,
) = {
  // Configuración de página.
  // Clave: dejamos una columna exterior amplia para notas, pero NO movemos
  // los números de página con dx en header/footer. Eso era lo que los mandaba
  // casi al borde físico de la hoja.
  set page(
    paper: "a4",
    margin: (inside: 2.0cm, outside: 5.0cm, top: 2.6cm, bottom: 2.5cm),

    header: context {
      let page-num = counter(page).get().first()
      let is-odd = calc.odd(page-num)

      // Ocultar encabezado si es inicio de capítulo.
      let chaps-aqui = query(heading.where(level: 1)).filter(h => h.location().page() == here().page())
      if chaps-aqui.len() > 0 { return none }

      let chaps = query(selector(heading.where(level: 1)).before(here()))
      let chap = if chaps.len() > 0 { chaps.last() } else { none }

      // Primero buscamos una sección en la misma página.
      // Esto ayuda cuando la página comienza con un heading level 2.
      let secs-aqui = query(heading.where(level: 2)).filter(s => s.location().page() == here().page())

      // Si no hay sección en la misma página, usamos la última sección anterior.
      let secs-antes = query(selector(heading.where(level: 2)).before(here()))

      let sec = if secs-aqui.len() > 0 {
        secs-aqui.first()
      } else if secs-antes.len() > 0 {
        secs-antes.last()
      } else {
        none
      }
      if not is-odd {
        // Página par: número + capítulo, alineado al margen exterior izquierdo.
        place(top + left, dx: -running-head-left-dx, dy: running-head-y)[
          #block(width: running-head-width)[
            #align(left)[
              #text(
                weight: "bold",
                size: 10pt,
                fill: brand-blue,
                font: "Linux Biolinum O",
              )[#counter(page).display("1")]
              #h(1.2em)
              #text(
                fill: luma(140),
                size: 8.5pt,
                font: "Linux Biolinum O",
              )[
                #if chap != none [
                  CAPÍTULO #counter(heading).at(chap.location()).first()
                  #h(0.5em)
                  #text(fill: brand-blue)[#chap.body]
                ]
              ]
            ]
          ]
        ]
      } else {
        // Página impar: sección + número, alineado hacia el margen exterior.
        place(top + right, dx: running-head-right-dx, dy: running-head-y)[
          #block(width: running-head-width)[
            #align(right)[
              #text(
                fill: luma(140),
                size: 8.5pt,
                font: "Linux Biolinum O",
              )[
                #if sec != none {
                  let nums = counter(heading).at(sec.location())
                  [#nums.map(str).join(".")]
                  h(0.5em)
                  text(fill: luma(140))[#sec.body]
                } else if chap != none {
                  [CAPÍTULO #counter(heading).at(chap.location()).first()]
                  h(0.5em)
                  text(fill: brand-blue)[#chap.body]
                }
              ]
              #h(1.2em)
              #text(
                weight: "bold",
                size: 10pt,
                fill: brand-blue,
              )[
                #counter(page).display("1")
              ]
            ]
          ]
        ]
      }
    },

    footer: context {
      let chaps-aqui = query(heading.where(level: 1)).filter(h => h.location().page() == here().page())

      if chaps-aqui.len() > 0 {
        align(center)[
          #text(
            size: 11pt,
            weight: "bold",
            font: "Linux Biolinum O",
            fill: brand-blue,
          )[
            #counter(page).display("1")
          ]
        ]
      }
    },
  )

  set text(font: "Linux Libertine O", size: 11pt, lang: "es")
  set par(justify: true, leading: 0.68em, spacing: 1.1em)

  show heading: set text(font: "Linux Biolinum O", fill: brand-blue)
  set heading(numbering: "1.1.")

  // titulos de capitulo
  show heading.where(level: 1): it => context {
    pagebreak(weak: true)

    // Altura del título desde arriba.
    // Baja el número si aumentas este valor.
    v(2.3cm)

    // Desplazamiento horizontal del bloque completo.
    // Más negativo = más a la izquierda.
    move(dx: -3.2cm)[
      #grid(
        columns: (auto, 1fr),
        column-gutter: 1.9cm,
        align: (right + horizon, left + horizon),

        text(
          size: 76pt,
          fill: brand-blue,
          weight: "regular",
          font: "Linux Biolinum O",
        )[
          #counter(heading).display("1")
        ],

        text(
          size: 30pt,
          weight: "bold",
          fill: chapter,
          font: "Linux Biolinum O",
        )[
          #par(leading: 0.82em)[#it.body]
        ],
      )
    ]

    v(1.4cm)
  }

  show heading.where(level: 2): it => {
    v(0.6em)
    text(size: 15pt, weight: "bold", fill: brand-blue, font: "Linux Biolinum O")[#it]
    v(0.2em)
  }

  show heading.where(level: 3): it => {
    v(0.6em)
    text(
      size: 15pt,
      weight: "bold",
      fill: brand-blue,
      font: "Linux Biolinum O",
    )[
      #it.body
    ]
    v(0.2em)
  }
  show heading.where(level: 4): it => {
    v(0.45em)
    text(
      size: 13pt,
      weight: "bold",
      fill: brand-blue,
      font: "Linux Biolinum O",
    )[
      #it.body
    ]
    v(0.15em)
  }

  // Configuración de Codly
  show: codly-init.with()
  codly(
    stroke: 0.5pt + brand-blue.lighten(60%),
    fill: rgb("F8FAFC"),
    number-format: sml => text(fill: luma(140), size: 8.5pt)[#sml],
    annotation-format: ann => text(size: 8pt, fill: brand-blue)[#ann],
    display-name: false,
    display-icon: false,
  )

  body
}


// Título de índice sin usar heading: evita que aparezca "0 Índice".
#let sears-outline(indent: 2em) = {
  v(2.7cm)
  grid(
    columns: (auto, 1fr),
    column-gutter: 1.1cm,
    align: (left + horizon, left + horizon),
    text(size: 76pt, fill: brand-blue, weight: "regular", font: "Linux Biolinum O")[ ],
    text(size: 30pt, fill: rgb("333333"), weight: "bold", font: "Linux Biolinum O")[Índice],
  )
  v(1.2cm)
  outline(title: none, indent: indent)
}

// Notas flotantes en el margen exterior.
// El dx se mantiene solo para notas, no para números de página.
#let margin-note(content) = context {
  let page-num = counter(page).get().first()
  let is-odd = calc.odd(page-num)
  let alineacion = if is-odd { right } else { left }
  let desplazamiento = if is-odd { outer-note-dx } else { -outer-note-dx }

  place(alineacion, dx: desplazamiento)[
    #block(
      width: outer-note-width,
      inset: (
        left: outer-note-left-inset,
        right: outer-note-right-inset,
        top: 0.25cm,
        bottom: 0.25cm,
      ),
    )[
      #set text(
        size: 8.5pt,
        fill: luma(90),
        font: "Linux Biolinum O",
      )

      #set par(
        justify: false,
        leading: 0.75em,
        spacing: 1.8em,
      )

      #align(left)[
        #content
      ]
    ]
  ]
}

// Caja lateral tipo "Objetivos de aprendizaje".
#let objetivos(body) = block(
  width: 100%,
  stroke: 0.8pt + brand-blue,
  radius: 3pt,
  inset: 0.35cm,
)[
  #text(size: 9pt, weight: "bold", fill: brand-blue, font: "Linux Biolinum O")[OBJETIVOS DE APRENDIZAJE]
  #v(0.25cm)
  #text(size: 8.8pt, font: "Linux Biolinum O")[#body]
]

// bloque que destaca una idea
#let destacar(content) = block(
  width: 100%,
  fill: soft-blue,
  stroke: 0.6pt + brand-blue,
  radius: 3pt,
  inset: 0.35cm,
)[
  #text(size: 8.8pt, font: "Linux Biolinum O")[#content]
]

#let interludio(title: "", body) = {
  pagebreak()
  set page(fill: rgb("F8F9FA"), margin: 2.5cm)

  block(
    width: 100%,
    fill: brand-blue,
    inset: 1.5cm,
    radius: 0.5cm,
    text(fill: white, size: 16pt, font: "Linux Biolinum O", weight: "bold")[
      Caja de Herramientas: #title
    ],
  )
  v(1cm)
  columns(2, gutter: 1cm)[
    #set text(size: 10pt)
    #body
  ]
  pagebreak()
}

#let advertencia(title: "Advertencia", icon: "/assets/triangle-alert.svg", content) = block(
  width: 100%,
  fill: warning-fill,
  stroke: 0.8pt + warning-red,
  radius: 3pt,
  inset: 0.35cm,
)[
  #grid(
    columns: (auto, 1fr),
    gutter: 0.25cm,
    align: horizon,

    box(
      width: 1.2em,
      height: 1.2em,
    )[
      #colored-svg(icon, warning-red)
    ],

    text(
      size: 9.2pt,
      weight: "bold",
      fill: warning-red,
      font: "Linux Biolinum O",
    )[
      #title
    ],
  )

  #v(0.25cm)

  #set par(
    justify: false,
    leading: 0.8em,
    spacing: 0.6em,
  )

  #text(
    size: 8.8pt,
    font: "Linux Biolinum O",
    fill: luma(65),
  )[
    #content
  ]
]
