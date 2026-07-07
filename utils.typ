// funciona para hacer los componentes que reutilizare en todo el libro
#import "@preview/showybox:2.0.3": showybox

#let brand-blue = rgb("005587")
#let chapter = rgb("000")
#let soft-blue = rgb("EAF3FA")

#let warning-red = rgb("8F2D2D")
#let warning-fill = rgb("F7EAEA")
#let advice-green = rgb("2F7D5C")
#let advice-fill = rgb("EAF7F0")


// Función para cambiar el color de un SVG (adaptada para Lucide/currentColor)
#let colored-svg(path, color) = {
  let svg-data = read(path)
  // Reemplazamos "currentColor" por el color hexadecimal
  let new-svg = svg-data.replace("currentColor", color.to-hex())

  image(bytes(new-svg))
}

// Función auxiliar para alinear iconos con texto
#let icon-title(path, text-content, icon-color: white) = grid(
  columns: 2,
  gutter: 8pt,
  align: horizon,
  // Fuerza el centro vertical perfecto automático
  box(
    height: 1.3em,
    colored-svg(path, icon-color),
  ),
  text-content,
)

// COMPONENTE 1: LA TERMINAL LINUX
#let terminal(comandos, salida: none, output: none) = {
  // Permite usar tanto `salida:` como `output:`
  let real-output = if output != none { output } else { salida }

  // Si viene un solo comando, lo convertimos en lista.
  let cmd-list = if type(comandos) == array {
    comandos
  } else {
    (comandos,)
  }

  // Si no hay salida, usamos lista vacía.
  // Si viene una sola salida, la convertimos en lista.
  let out-list = if real-output == none or real-output == "" {
    ()
  } else if type(real-output) == array {
    real-output
  } else {
    (real-output,)
  }

  showybox(
    frame: (
      border-color: rgb("#5b5b5b"),
      title-color: rgb("#5b5b5b"),
      body-color: rgb("#1E1E1E"),
      radius: 4pt,
      body-inset: 10pt,
      title-inset: 7pt,
      thickness: 2pt,
    ),
    title: icon-title(
      "/assets/terminal.svg",
      text(
        fill: white,
        size: 9pt,
        font: "DejaVu Sans Mono",
        weight: "bold",
      )[bash],
      icon-color: white,
    ),
    [
      #set par(justify: false, leading: 0.7em, spacing: 0em)
      #set text(font: "DejaVu Sans Mono", size: 9pt)

      #for cmd in cmd-list [
        #text(fill: rgb("#50FA7B"))[\$ #cmd]
        #linebreak()
      ]

      #if out-list.len() > 0 [
        #v(0.7em)
      ]


      #for out in out-list [
        #text(fill: rgb("#F8F8F2"))[#out]
        #linebreak()
      ]
    ],
  )
}

// COMPONENTE 2: VENTANA DE ARCHIVO (IDE)
#let ide(nombre: "main.c", contenido) = showybox(
  frame: (
    border-color: rgb("005587"),
    title-color: rgb("005587"),
    body-color: rgb("FAFAFA"),
    radius: 4pt,
    body-inset: 10pt,
    title-inset: 7pt,
    thickness: 2pt,
  ),
  title: icon-title(
    "/assets/file-code.svg",
    text(fill: white, weight: "bold", font: "DejaVu Sans Mono", size: 9pt)[#nombre],
    icon-color: white,
  ),
  contenido,
)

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

#let advice-box(title: [Consejo], icon: "/assets/lightbulb.svg", content) = block(
  width: 100%,
  fill: advice-fill,
  stroke: 0.8pt + advice-green,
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
      #colored-svg(icon, advice-green)
    ],

    text(
      size: 9.2pt,
      weight: "bold",
      fill: advice-green,
      font: "Linux Biolinum O",
    )[
      #title
    ],
  )

  #v(0.25cm)

  #set par(
    justify: false,
    leading: 0.85em,
    spacing: 0.65em,
  )

  #text(
    size: 8.8pt,
    font: "Linux Biolinum O",
    fill: luma(65),
  )[
    #content
  ]
]

#let tabla-estilo(columns: 2, ..cells) = {
  show table.cell.where(y: 0): set text(
    fill: white,
    weight: "bold",
    font: "Linux Biolinum O",
  )

  table(
    columns: columns,
    inset: 7pt,
    stroke: 0.4pt + luma(180),

    fill: (x, y) => {
      if y == 0 {
        brand-blue
      } else if calc.rem(y, 2) == 0 {
        soft-blue
      } else {
        none
      }
    },

    ..cells,
  )
}
