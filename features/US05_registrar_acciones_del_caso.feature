# language: es
@US05 @EP01 @funcional
Característica: US05 - Registrar acciones del caso
  Como agricultor de maíz
  quiero registrar las acciones que realizo en el caso
  para recordar qué hice y cuándo

  Esquema del escenario: Acción registrada
    Dado que el agricultor tiene un caso abierto
    Cuando registra una acción de tipo "<tipo>" con fecha "<fecha>" y descripción "<descripcion>"
    Entonces la aplicación muestra la acción en el historial del caso con la fecha "<fecha>"

    Ejemplos:
      | tipo        | fecha      | descripcion                    |
      | Observación | 12/06/2026 | Marcó 10 plantas con cinta     |
      | Aplicación  | 14/06/2026 | Aplicó el producto recomendado |
      | Muestra     | 15/06/2026 | Guardó una planta en una bolsa |

  Esquema del escenario: Acción sin descripción
    Dado que el agricultor está registrando una acción de tipo "<tipo>" con fecha "<fecha>"
    Cuando deja vacía la descripción y selecciona "Guardar"
    Entonces la aplicación no guarda la acción
    Y muestra el mensaje "Describe la acción realizada"

    Ejemplos:
      | tipo        | fecha      |
      | Observación | 12/06/2026 |
      | Aplicación  | 14/06/2026 |

  Escenario: Historial de acciones
    Dado que el caso tiene registradas las siguientes acciones
      | tipo        | fecha      | descripcion                    |
      | Observación | 12/06/2026 | Marcó 10 plantas con cinta     |
      | Aplicación  | 14/06/2026 | Aplicó el producto recomendado |
      | Muestra     | 15/06/2026 | Guardó una planta en una bolsa |
    Cuando el agricultor abre el historial del caso
    Entonces la aplicación muestra las acciones en este orden
      | fecha      | tipo        |
      | 15/06/2026 | Muestra     |
      | 14/06/2026 | Aplicación  |
      | 12/06/2026 | Observación |
