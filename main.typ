// entry: main.typ
#import "template.typ": libro, sears-outline

// Inicializamos el libro con su diseño estético
#show: libro.with(
  title: "Apunte de Programación Avanzada",
  subtitle: "Universidad Técnica Federico Santa María",
  authors: ("Nicolas Munoz", "Equipo de Ayudantes"),
)

// Índice sin numeración falsa de capítulo.
#sears-outline(indent: 2em)
#pagebreak()

// ==========================================
// SECCIONES DEL APUNTE (Módulos de Carpeta)
// ==========================================


#include "/docs/0_prefacio/mod.typ"
#include "/docs/1_introduccion/mod.typ"
#include "/docs/2_memoria/mod.typ"
#include "/docs/3_gestion_dinamica/mod.typ"
#include "/docs/4_clases_cpp/mod.typ"
#include "/docs/5_stl/mod.typ"
