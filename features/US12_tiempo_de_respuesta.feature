# language: es
@US12 @EP02 @no_funcional
Característica: US12 - Tiempo de respuesta de la IA (no funcional)
  Como agricultor de maíz
  quiero recibir el resultado de la IA en pocos segundos
  para no esperar en el campo

  Esquema del escenario: Respuesta con buena señal
    Dado que el celular tiene buena señal de datos (4G)
    Y la foto del caso pesa <peso_kb> KB
    Cuando el agricultor pide el análisis de la foto
    Entonces la aplicación muestra el resultado en 5 segundos o menos

    Ejemplos:
      | peso_kb |
      | 900     |
      | 300     |

  Esquema del escenario: Respuesta con señal débil
    Dado que el celular tiene señal débil (3G)
    Y la foto del caso pesa <peso_kb> KB
    Cuando el agricultor pide el análisis de la foto
    Entonces la aplicación muestra el resultado en 10 segundos o menos

    Ejemplos:
      | peso_kb |
      | 900     |
      | 300     |

  Esquema del escenario: Análisis demorado
    Dado que el análisis de la foto tarda <tiempo_s> segundos
    Cuando el agricultor espera el resultado
    Entonces la aplicación guarda el caso
    Y muestra el aviso "Te avisaremos cuando el resultado esté listo"

    Ejemplos:
      | tiempo_s |
      | 11       |
      | 30       |
