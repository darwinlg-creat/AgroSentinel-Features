# language: es
@US04 @EP01 @funcional
Característica: US04 - Agregar nota de voz o escrita
  Como agricultor de maíz
  quiero agregar una nota de voz o escrita al caso
  para describir lo que observo sin escribir mucho

  Esquema del escenario: Nota de voz
    Dado que el agricultor tiene un caso abierto
    Cuando graba una nota de voz de <duracion> segundos
    Entonces la aplicación guarda el audio en el caso con una duración de <duracion> segundos
    Y el audio muestra la fecha actual

    Ejemplos:
      | duracion |
      | 5        |
      | 30       |
      | 60       |

  Esquema del escenario: Nota de voz muy larga
    Dado que el agricultor está grabando una nota de voz
    Cuando sigue hablando hasta los <intento> segundos
    Entonces la aplicación detiene la grabación a los 60 segundos
    Y guarda en el caso un audio de 60 segundos

    Ejemplos:
      | intento |
      | 61      |
      | 90      |

  Esquema del escenario: Nota escrita
    Dado que el agricultor tiene un caso abierto
    Cuando escribe la nota "<nota>" y selecciona "Guardar"
    Entonces la aplicación muestra la nota "<nota>" en el caso con la fecha del día

    Ejemplos:
      | nota                                    |
      | Hojas amarillas y moradas en 10 plantas |
      | Larvas en el cogollo                    |
