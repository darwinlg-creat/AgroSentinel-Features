# language: es
@US08 @EP02 @funcional
Característica: US08 - Guía para tomar la foto
  Como agricultor de maíz
  quiero una guía que me indique qué parte de la planta fotografiar
  para tomar fotos útiles

  Escenario: Consulta de la guía
    Dado que el agricultor abrió la cámara del caso
    Cuando selecciona "Ver guía"
    Entonces la aplicación muestra fotos de ejemplo de las siguientes partes
      | parte de la planta |
      | planta completa    |
      | hoja por el haz    |
      | hoja por el envés  |
      | tallo              |
      | cogollo            |
      | mazorca            |

  Esquema del escenario: Guía después de un rechazo
    Dado que la IA rechazó una foto porque no muestra la parte "<parte>"
    Cuando el agricultor vuelve a la cámara
    Entonces la guía resalta el ejemplo de foto de la parte "<parte>"

    Ejemplos:
      | parte   |
      | cogollo |
      | mazorca |
      | tallo   |

  Esquema del escenario: Guía sin señal
    Dado que el celular no tiene señal
    Cuando el agricultor selecciona "Ver guía" desde "<pantalla>"
    Entonces la aplicación muestra la guía completa guardada en el celular

    Ejemplos:
      | pantalla                 |
      | la cámara del caso       |
      | el aviso de foto no útil |
