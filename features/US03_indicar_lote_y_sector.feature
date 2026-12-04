# language: es
@US03 @EP01 @funcional
Característica: US03 - Indicar lote y sector del caso
  Como agricultor de maíz
  quiero indicar el lote y el sector donde encontré el daño
  para ubicar el foco cuando vuelva a revisarlo

  Esquema del escenario: Lote y sector con ubicación activada
    Dado que el agricultor registra un caso con la ubicación del celular activada
    Y el celular indica la latitud <latitud> y la longitud <longitud>
    Cuando elige el lote "<lote>", escribe el sector "<sector>" y selecciona "Guardar caso"
    Entonces el caso se guarda con el lote "<lote>" y el sector "<sector>"
    Y el caso muestra su punto en el mapa en <latitud>, <longitud>

    Ejemplos:
      | lote   | sector               | latitud | longitud |
      | Lote 4 | Parte baja del canal | -7.1617 | -78.5128 |
      | Lote 2 | Entrada norte        | -5.3483 | -80.7083 |

  Esquema del escenario: Ubicación desactivada
    Dado que la ubicación del celular está desactivada
    Cuando el agricultor guarda el caso con el lote "<lote>" y el sector "<sector>"
    Entonces la aplicación guarda el lote "<lote>" y el sector "<sector>"
    Y muestra el aviso "Ubicación no disponible"

    Ejemplos:
      | lote   | sector        |
      | Lote 1 | Junto al pozo |
      | Lote 3 | Ladera        |

  Esquema del escenario: Caso sin lote
    Dado que el agricultor tomó una foto del daño y escribió el sector "<sector>"
    Y no eligió el lote del caso
    Cuando selecciona "Guardar caso"
    Entonces la aplicación no guarda el caso
    Y muestra el mensaje "Elige el lote del caso"

    Ejemplos:
      | sector        |
      | Entrada norte |
      |               |
