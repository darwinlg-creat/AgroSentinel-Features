# language: es
@US02 @EP01 @funcional
Característica: US02 - Agregar fotos de otras partes de la planta
  Como agricultor de maíz
  quiero agregar al caso fotos de distintas partes de la planta
  para enviar la evidencia que suele pedir el agrónomo

  Esquema del escenario: Foto de otra parte de la planta
    Dado que el agricultor tiene un caso abierto con <fotos_actuales> fotos
    Cuando agrega una foto y elige la parte "<parte>"
    Entonces el caso muestra <fotos_finales> fotos
    Y la nueva foto aparece con el nombre de la parte "<parte>"

    Ejemplos:
      | fotos_actuales | parte           | fotos_finales |
      | 1              | planta completa | 2             |
      | 2              | tallo           | 3             |
      | 4              | mazorca         | 5             |

  Esquema del escenario: Límite de fotos
    Dado que el caso ya tiene 5 fotos
    Cuando el agricultor intenta agregar una foto de la parte "<parte>"
    Entonces la aplicación no agrega la foto
    Y muestra el mensaje "El caso admite hasta cinco fotos"
    Y el caso mantiene 5 fotos

    Ejemplos:
      | parte |
      | hoja  |
      | tallo |

  Esquema del escenario: Eliminación de una foto
    Dado que el caso tiene <fotos_actuales> fotos
    Cuando el agricultor elimina la foto de la parte "<parte>" y confirma la acción
    Entonces el caso muestra <fotos_finales> fotos
    Y conserva las demás fotos sin cambios

    Ejemplos:
      | fotos_actuales | parte   | fotos_finales |
      | 2              | hoja    | 1             |
      | 5              | mazorca | 4             |
