# language: es
@US06 @EP01 @no_funcional
Característica: US06 - Fotos livianas para ahorrar datos (no funcional)
  Como agricultor de maíz
  quiero que las fotos del caso se envíen en un tamaño reducido
  para gastar pocos datos móviles

  Esquema del escenario: Foto pesada
    Dado que el agricultor guardó un caso con una foto de <peso_original_kb> KB
    Cuando el caso se envía con datos móviles
    Entonces la aplicación envía una copia de la foto de menos de 1024 KB
    Y conserva en el celular la foto original de <peso_original_kb> KB

    Ejemplos:
      | peso_original_kb |
      | 4200             |
      | 2500             |
      | 1100             |

  Esquema del escenario: Foto liviana
    Dado que la foto del caso pesa <peso_kb> KB
    Cuando el caso se envía
    Entonces la aplicación envía la foto de <peso_kb> KB sin cambiarla

    Ejemplos:
      | peso_kb |
      | 900     |
      | 350     |

  Esquema del escenario: Caso con cinco fotos
    Dado que el caso tiene 5 fotos que pesan en total <peso_total_kb> KB en el celular
    Cuando el agricultor envía el caso con datos móviles
    Entonces el envío del caso completo usa menos de 5120 KB de datos

    Ejemplos:
      | peso_total_kb |
      | 21000         |
      | 8000          |
      | 4000          |
