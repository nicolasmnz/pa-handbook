#import "/template.typ": destacar, margin-note, objetivos
#import "/utils.typ": ide, terminal



== De Python a C

#objetivos[
  + Comprender por qué `C` es la base técnica de sistemas operativos y software de alto rendimiento, distinguiendo cuándo es preferible frente a lenguajes como Python.

  + Entender que el programador tiene responsabilidad en el uso de los recursos y memoria del hardware, y las ventajas que otorga sobre la automatización y abstracción que ofrecen otros lenguajes.

  + Entender la compilación como un paso crítico para garantizar la eficiencia y la detección temprana de errores.
]

Aprender `C` no es solo manejar una nueva sintaxis.
No se trata solo de cambiar `print()` por `printf()`, ni de reemplazar `def` por funciones con tipo de retorno.

El cambio es más profundo: implica repensar la forma en que construimos programas. También implica entender una nueva manera de traducir nuestras instrucciones a código ejecutable y una forma distinta de ejecutar los programas.

En `Python`, muchas decisiones quedan ocultas para facilitar la escritura del código. En `C`, en cambio, varias de esas decisiones pasan a ser responsabilidad directa del programador. Por eso, aprender `C` no consiste solamente en aprender “otro

=== La filosofía detrás de cada lenguaje

Ningún lenguaje es una solución universal. Todo lenguaje de programación se diseña para reducir la brecha entre la idea humana y la ejecución en hardware, pero cada uno lo hace con prioridades distintas.
#margin-note[
  Pasar de Python a C implica cambiar el modelo mental:
  menos automatización, más control.

]

Algunos lenguajes buscan acercar la máquina al usuario priorizando la productividad, la legibilidad y la rapidez de desarrollo. Otros buscan acercar al usuario a la máquina, priorizando el control, la eficiencia y la cercanía con los recursos del sistema.

Esta priorización depende del tipo de problema que se busca resolver. Entender esta “filosofía” es fundamental, ya que permite comprender por qué un lenguaje ofrece facilidades en ciertos aspectos, mientras impone restricciones estrictas en otros.

#pagebreak()

- Python: Es un lenguaje diseñado para facilitar la escritura y lectura de código, y maximizar la velocidad de desarrollo. Se basa en que el programador se concentre en la lógica del problema y deja la gestión técnica como la memoria o el tipado dinámico. Esto lo hace un lenguaje interpretado donde los errores de tipo y lógica se detectan en tiempo de ejecución.

- C: Es un lenguaje diseñado para la creación de sistemas operativos y software crítico. Su objetivo es ofrecer control absoluto sobre el hardware, permitiendo la manipulación directa de la memoria mediante punteros y el acceso a los registros de la CPU. Al ser un lenguaje compilado, obliga al programador a gestionar los recursos de forma manual y explícita, llevando al programador a entender a la arquitectura de la maquina.


=== De objetos a tipos

Una de las principales diferencias entre `C` y `Python` es la forma en que cada lenguaje entiende las variables.

En `Python`, una variable se comporta como un nombre que referencia a un objeto. Ese objeto tiene un tipo, y ese tipo puede conocerse mientras el programa se está ejecutando.


#margin-note[
  En este caso, primero `x` referencia a un objeto de tipo entero, y luego referencia a un objeto de tipo texto. `Python` permite este cambio porque el tipo no está fijado directamente en el nombre `x`, sino en el objeto al que ese nombre apunta en un momento determinado.
]
#ide(nombre: "objetos.py")[
  ```python
  x = 10
  print(type(x))

  x = "hola"
  print(type(x))
  ```
]

#v(1em)
En `C`, la situación es distinta. Una variable se declara con un tipo específico, y ese tipo define cómo debe interpretarse el contenido almacenado en memoria.
#margin-note[
  Aquí `x` es una variable de tipo `int`. Eso significa que el compilador reservará espacio para guardar un entero y tratará el contenido de esa variable como un número entero.

  #v(3em)
  Esta instrucción no tiene sentido en `C`, porque `"hola"` no es un entero. El compilador puede detectar este problema antes de que el programa se ejecute.
]
#ide(nombre: "tipos.c")[
  ```c
  #include <stdio.h>

  int main() {
    int x = 10;

    // no podemos hacer esto:
    x = "hola";

    return 0;
  }
  ```
]
Esta diferencia es clave. En `Python`, muchas verificaciones ocurren mientras el programa corre. En `C`, muchas verificaciones ocurren antes, durante la compilación.

Por eso se dice que `Python` usa tipado dinámico, mientras que C usa tipado estático.

En `Python`, el tipo de un valor se determina durante la ejecución del programa. Esto permite escribir código en forma flexible y rápida, pero también significa que ciertos errores solo aparecerán cuando el programa llegue a la línea problemática.

En `C`, el tipo de cada variable debe conocerse antes de ejecutar el programa. El compilador usa esa información para revisar si las operaciones tienen sentido. La ventaja de este modelo es que ciertos errores pueden detectarse antes de ejecutar. La desventaja es que el programador debe ser más explícito desde el inicio.

Así podriamos escribir,
#margin-note[
  En `C`, el tipo no es un detalle secundario: es parte fundamental de cómo el programa se traduce y se ejecuta.

  #v(10em)
  En C no existe un tipo de dato llamado `string` de forma nativa. Las palabras se manejan como "cadenas" o arreglos de caracteres (`char[]`).
]
#table(
  columns: (1fr, 1fr),
  stroke: none,
  [
    #ide(nombre: "diff.c")[
      ```c
      #include <stdio.h>

      int main() {
        int edad = 20;

        float promedio = 54.5;

        char nombre[] = "Ana";


        return 0;
      }
      ```
    ]
  ],
  [
    #ide(nombre: "diff.py")[
      ```python
      edad = 20

      promedio = 5.8

      nombre = "Ana"








      ```
    ]
  ],
)

Esta diferencia no es solo estética. Cada tipo en `C` tiene un tamaño, una forma de representación y un conjunto de operaciones válidas.

Un `int` no se guarda igual que un `double`.
Un carácter no se interpreta igual que un número.
Un arreglo no se comporta igual que una lista de `Python`.

El tipado estático de `C` nos obliga a escribir más código y ser más cuidadosos, pero ganamos mayor control y, en muchos casos, mejor rendimiento.

=== ¿Qué demonios es compilar?

Compilar es uno de los procesos más importantes para el lenguaje `C`. Transforma nuestro código, que es legible para los humanos, en una serie de instrucciones específicas para tu arquitectura de hardware (para tu tipo de maquina).

Cuando programamos en `Python`, normalmente escribimos un archivo y lo ejecutamos directamente:

#terminal(
  "python3 programa.py",
)

Desde nuestra perspectiva, parece que el computador entiende Python. Pero eso no es realmente cierto. El procesador no entiende `print`, `if`, `for`, listas ni funciones de `Python`. El procesador solo ejecuta instrucciones de máquina(binario).

En `Python`, existe un programa intermedio llamado *Intérprete*. El intérprete es quien actúa como traductor en tiempo real: lee tu archivo `.py` y, línea a línea, le explica al procesador qué debe hacer. Es un "traductor simultáneo"

En `C`, antes de ejecutar el programa, debemos de traducirlo. Es a esta traducción la que llamamos *compilación*. Se toma tu código fuente y se traduce de una sola vez a un lenguaje que el procesador entiende directamente. El resultado es un archivo ejecutable (un binario) que ya no necesita más traducciones.

Para convertir nuestro código de `C` en ese binario ejecutable, usamos una herramienta llamada compilador. El más común en el mundo de Linux/Unix es *`gcc`*,

#margin-note[
  Compilar no es un escribir solo un comando, internamente ocurren varias etapas.

  No es nesario saberlas ahora, pero en cursos posteriores se verán estas etapas en detalle.
]

#terminal(
  ("gcc hola.c -o hola", "./hola"),
)

Con gcc estamos dando la orden de transformar nuestro archivo `.c` en un ejecutable llamado `hola`. Al ejecutar `./hola`, ya no hay intérprete, el procesador está leyendo directamente nuestro programa.

La ventaja de compilar los programas es que se gana en velocidad de ejecución, ya que cuando el programa se ejecuta está completamente traducido a código de máquina y se ahorra el proceso de "traducción simultánea" que conlleva interpretar un programa. Esto hace que los programas en `C` sean más rápido y que consuman menos memoria.

=== El cambio mental
Todas las diferencias que se han presentado entre `Python` y `C` apuntan a la misma idea.

#destacar[
  En `Python`, muchas decisiones son tomadas por el lenguaje o por el intérprete.

  En `C`, muchas de esas decisiones deben ser tomadas por el programador.
]

Esto se nota en los tipos, en la compilación, en el manejo de arreglos, en el uso de funciones y, más adelante, en la memoria.

#let tabla-comparacion-python-c = {
  let soft-blue = rgb("EAF3FA")
  let brand-blue = rgb("005587")
  show table.cell.where(y: 0): set text(fill: white, weight: "bold")

  table(
    columns: (1fr, 1fr),
    inset: 7pt,
    stroke: 0.4pt + luma(180),
    fill: (x, y) => if y == 0 {
      brand-blue
    } else if calc.rem(y, 2) == 0 {
      soft-blue
    } else {
      none
    },

    [Python], [C],

    [Prioriza productividad y facilidad de escritura.], [Prioriza control y cercanía con la máquina.],

    [Permite cambiar el tipo asociado a un nombre durante la ejecución.],
    [Cada variable se declara con un tipo específico.],

    [Usualmente se ejecuta mediante un intérprete.], [El código fuente se compila para generar un ejecutable.],

    [Administra memoria automáticamente.], [Exige entender mejor cómo se usa la memoria.],

    [Oculta muchos detalles internos.], [Hace visibles varios detalles que antes estaban ocultos.],
  )
}

#pagebreak()
#margin-note[
  #v(12em)
  La gestión automática de `Python` la realiza un componente del entorno de ejecución llamado *Garbage Collector* (Recolector de Basura). En `C`, no hay recolector: el responsable de limpiar la memoria eres tú
]

#tabla-comparacion-python-c

Por eso, aprender `C` después de `Python`, no debe verse como un paso atrás, sino que estas pasando de unicamente  expresar las soluciones en `Python` a entender como se representan en la arquitectura del procesador.

#v(1em)
