#import "/template.typ": margin-note
#import "/utils.typ": ide, tabla-estilo, terminal

== Sintaxis, Tipos Estáticos y Operadores

#margin-note[
  #v(-1em)
  El procesador no ejecuta `C` o `Python` directamente; solo procesa instrucciones de máquina primitivas (como operaciones aritméticas o accesos a memoria).

  Todo lenguaje funciona como el puente necesario para traducir nuestra lógica al hardware.
]


Como vimos anteriormente, un programa en `C` no se ejecuta directamente desde el código fuente. Primero debe ser compilado, transformado a un ejecutable y luego correr este ejecutable.

Por otra parte, `Python` tiene muchos de los conceptos que maneja `C`, como variables, operaciones aritméticas,comparación de valores, bucles, funciones y salida por pantalla. Pero, en `C` estas ideas tienen reglas más estrictas.


En Python, podíamos escribir:

#ide(nombre: "variables.py")[
  ```python
  edad = 20
  promedio = 5.8
  nombre = "Ana"

  print(edad)
  print(promedio)
  print(nombre)
  ```
]
#pagebreak()
En C, el mismo programa requiere ser más explícito:

#ide(nombre: "variables.c")[
  ```c
    #include <stdio.h>

    int main() {
    int edad = 20;
    double promedio = 5.8;
    char nombre[] = "Ana";

    printf("%d\n", edad);
    printf("%f\n", promedio);
    printf("%s\n", nombre);

    return 0;
    }
  ```
]

La diferencia no es solo visual. En `C`, cada variable tiene un tipo declarado, y ese tipo determina cómo el compilador debe interpretar la información almacenada en memoria.

=== Traduciendo de Python a C, una guía rápida
Para desarrollar programas en `C`, no debemos olvidar lo que aprendimos en `Python`. Debemos aprender a traducir nuestros bloques de lógica conocidos a las reglas estrictas que nos exige el compilador.

Un programa sencillo presenta, generalmente, este aspecto:
#ide(nombre: "simple_program.c")[
  ```c
  #include <stdio.h>

  // Posiblemente otros #include

  int main() {

    // Programa principal

    return 0;
  }
  ```
]

#margin-note[
  #v(-1em)
  De ahora en adelante, todo texto comprendido entre llaves `{}` recibe el nombre de _bloque_.
]

En esta estructura se distinguen dos zonas: una inicia, donde cada linea comienza por `#include`, y una segunda que empieza con una linea `int main()` que comprende las instrucciones del programa principal más la linea `return 0;`, encerradas todas entre llaves `{}`.

- `#include <stdio.h>` : `C` no incorpora automáticamente todas las funciones de biblioteca en cada archivo.. Si vas a usar la pantalla (printf) o el teclado, debes incluir la librería estándar de entrada y salida (standard input/output). Es muy parecido a la instrucción `import` de `Python`.

- `int main() { ... }` : Es la puerta de entrada principal que el sistema operativo busca para ejecutar tu programa. Todo lo que deba correr tiene que estar entre sus llaves `{}`.

- `return 0;` : Le avisa al sistema operativo que el programa terminó de ejecutarse correctamente y sin errores.

#v(1em)


Al venir de `Python`, estás acostumbrado a dos hábitos de escritura disciplinados: cada instrucción ocupa una sola línea (delimitada por un salto de línea) y los bloques de código se determinan mediante la indentación.

Para poder indicar el término de una instrucción y un bloque de código en C, se deben seguir normas estrictas que el compilador (`gcc`) castigará si ignoras:

- El punto y coma (`;`) : Al compilador no le importan los saltos de línea ni los espacios en blanco. Para C, una instrucción termina únicamente cuando encuentra un `;`. Olvidarlo es el error más común tanto para principiantes como para los no tan principiantes.

- Las llaves (`{}`) :  La indentación es solo estética en C (sirve para que los humanos lean de mejor forma el código). Al compilador solo le importan las llaves `{} `para saber dónde empieza y dónde termina un bloque de lógica.

==== Variables

En `Python`, las variables son etiquetas dinamicas que apuntan a un objeto en memoria. En `C`, una variable es una *reserva explícita de espacio físico en la memoria*, lo que nos obliga a definir su tipo antes de poder usarla, para que el compilador, sepa que es lo que se guardo en memoria al momento de utilizarla después.

#margin-note[
  #v(8em)
  La declaración le avisa al compilador: "Reserva espacio en la memoria porque voy a guardar un dato aquí más adelante".

  Si te fijas, lo que en Python toma 2 líneas, en C requiere de 14 líneas. Aquí se hace evidente el propósito de cada diseño: Python prioriza la velocidad de escritura, mientras que C te entrega el control total de los recursos.
]

#table(
  columns: (1fr, 1fr),
  stroke: none,

  [#ide(nombre: "variables.py")[
    ```python
    edad = 20
    promedio = 67.1
    ```
  ]],
  [#ide(nombre: "variables.c")[
      ```c
      #include <stdio.h>

      int main() {
        // Declaracion
        int edad;
        double promedio;

        // Asignacion
        edad = 20;
        promedio = 67.1;

        return 0;
      }
      ```
    ]
  ],
)


Toda variable debe declararse antes de ser usada. La declaración de las variables consiste en escribir el nonmbre de su tipo (`int` para enteros y `double` para decimales) seguida del identificador (nombre) de la variable y un punto y coma.

La asignacion de C es similar a la asignacion de `Python`, a mano izquierda del simbolo (`=`) se indica la variable a la que se va asignar el valor de la expresion que hay a mano derecha.

También es posible declarar e inicializar la variable en la misma línea. De hecho, esta es la práctica más recomendada en `C`, ya que evita que la variable contenga "valores basura" (datos aleatorios remanentes en la memoria) antes de su uso.

#ide(nombre: "declaration-assignment.c")[
  ```c
  #include <stdio.h>

  int main() {
    int edad = 20;
    double promedio = 67.1;

    return 0;
  }
  ```
]

==== Salida de datos

En `Python`, mostrar información en pantalla es relativamente sencillo, solo es necesario ocupar la función `print()`. El intérprete se encargará de deducir el tipo de dato de la variable a imprimir y transformarlo en texto de forma automáticamente.
#ide(nombre: "out.py")[
  ```python
  var = 20125

  print("El codigo de la asignatura es", var)
  ```
]
#v(2em)
En cambio, en `C` la función de salida estándar `printf()` (*print f*\ormatted o impresión con formato) de la librería `<stdio.h>` (necesaria de incluir para poder ocupar esta y otras funciones), no analiza el tipo de dato en tiempo de ejecución. `C` *exige al programador que indique explícitamente cómo interpretar los bytes de la memoria* mediante el uso de especificadores de formato.

#pagebreak()
#margin-note[
  #v(8em)
  El símbolo `\n` representa un salto de línea en código ASCII. `Python` lo incluye de forma invisible al final de cada `print()`, pero en `C` se debe escribir de manera explícita si quieres que haya un salto de línea.
]
#ide(nombre: "out.c")[
  ```c
  #include <stdio.h>

  int main() {
    int var = 20125;

    printf("El codigo de la asignatura es %d\n", var);

    return 0;
  }
  ```
]

Como puedes observar, la estructura de `printf` se compone de un texto entre comillas que funciona como una plantilla. Dentro de esta plantilla, dejamos "anclajes" o marcadores de posición utilizando el símbolo `%` seguido de una letra que determina el tipo de dato.

Esto ayuda a `C`,  pues no deduce los tipos en el momento, sino que necesita que le indiques explícitamente con qué "lente" debe mirar los bytes de cada variable.

Aquí tienes la guía de referencia para saber qué marcador elegir según lo que necesites mostrar:

#tabla-estilo(
  columns: (1fr, 1fr, 2.5fr),
  [Tipo en C],
  [Marcador],
  [Cuándo ocuparlo],
  [`int`],
  [`%d`],
  [Para números enteros (positivos o negativos) sin decimales.],
  [`float`],
  [`%f`],
  [Para números reales con punto decimal (precisión simple).],
  [`char`],
  [`%c`],
  [Para representar un único carácter individual (ej. `'a'`).],
  [`char[]`],
  [`%s`],
  [Para texto completo o cadenas de caracteres (el símil de `str`).],
)

Es fundamental recordar que `printf` es estrictamente posicional. El primer marcador que coloques dentro de las comillas se reemplazará con la primera variable que listes después de la coma, el segundo con la segunda, y así sucesivamente. Si alteras el orden o equivocas el marcador, el compilador interpretará los bytes de forma errónea, mostrando datos completamente distorsionados en la pantalla.

#pagebreak()

Si necesitas imprimir múltiples variables en una misma línea, simplemente añade los marcadores en el orden correspondiente dentro del texto y pasa las variables separadas por comas al final de la función:
#margin-note[
  #v(5em)
  Al escribir `%.2f`, le estás ordenando a printf que limite la representación visual del número flotante a únicamente dos dígitos decimales, redondeando el último valor de ser necesario.

  El dato original en la variable no se altera.
]
#ide(nombre: "format.c")[
  ```c
  #include <stdio.h>

  int main() {
      int edad = 20;
      double promedio = 67.153;

      // Impresión múltiple en una sola línea
      printf("Edad: %d | Promedio: %f\n", edad, promedio);

      // Controlando la cantidad de decimales a mostrar
      printf("Promedio redondeado: %.2f\n", promedio);

      return 0;
  }
  ```
]
#terminal(
  ("gcc format.c -o format", "./format"),
  salida: ("Edad: 20 | Promedio: 67.153", "Promedio redondeado: 67.15"),
)

#pagebreak()
==== Operadores en C

`C` comparte muchos de los símbolos que representan a los operadores de `Python`. Aunque existen algunos operadores que probablemente no conoces como operadores de bits, el operador condicional (ternario) o los de incremento/decremento.

- *Operadores aritméticos*: `C` respeta los niveles de precedencia y asociatividad dictados por el cuerpo de los números reales, al igual que `Python`.

#margin-note[
  La suma y resta también operan con direcciones de memoria (aritmética de punteros), concepto clave que estudiaremos más adelante.
]
#tabla-estilo(
  columns: (0.45fr, 1.65fr, 0.75fr),
  [Operador],
  [Significado],
  [Ejemplo],
  [`+`],
  [Suma],
  [`a + b`],
  [`-`],
  [Resta],
  [`a - b`],
  [`*`],
  [Multiplicación],
  [`a * b`],
  [`/`],
  [División],
  [`a / b`],
  [`%`],
  [Módulo o resto de una división],
  [`a % b`],
)

Los operadores aritméticos solo funcionan con datos numéricos. No es posible, por ejemplo, concatenar cadenas con el operador (cosa que sí podíamos hacer en `Python`).  Aunque, en `C` sí es posible utilizar la suma o la resta con variables o valores de tipo `char`. Esto ocurre porque, la máquina procesa los caracteres utilizando sus valores numéricos en la tabla ASCII. Por ejemplo, la expresión `'a' + 1` dará como resultado el carácter `'b'`.
Ojo: escribir `"a" + 1` (con comillas dobles) sí compila, pero no concatena; realiza una operación avanzada con la dirección de memoria que romperá la lógica de tu programa.

#margin-note[
  #v(-2em)
  En `C`, `int / int` ejecuta una división entera. Para obtener decimales, al menos un operando debe ser real (`float` o `double`) (ej. `5.0 / 2`).
]
Uno de los errores más comunes al venir desde Python es olvidar que en `C` la división entre enteros descarta por completo la parte decimal, sin importar que guardes el resultado en una variable de tipo `double`.

==== Condicionales

==== Conversión de tipos (_Casting_)

==== Entrada de datos

==== Bucles

==== Librerías

==== Comentarios
