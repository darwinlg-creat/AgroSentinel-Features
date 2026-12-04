# language: es
@US01 @EP01 @funcional
Característica: US01 - Registrar caso con foto
  Como agricultor de maíz
  quiero registrar un caso tomando una foto del daño
  para conservar la evidencia desde el primer hallazgo

  Esquema del escenario: Caso registrado con foto
    Dado que el agricultor está en la pantalla "Nuevo caso"
    Y tiene registrado el lote "<lote>"
    Cuando toma una foto del daño en la parte "<parte>"
    Y selecciona "Guardar caso"
    Entonces la aplicación crea el caso con la foto, la fecha y la hora actuales
    Y el caso se muestra en estado "Pendiente"

    Ejemplos:
      | lote   | parte   |
      | Lote 1 | hoja    |
      | Lote 4 | cogollo |
      | Lote 7 | mazorca |

  Esquema del escenario: Caso sin foto
    Dado que el agricultor está en la pantalla "Nuevo caso"
    Y eligió el lote "<lote>" y escribió la nota "<nota>" sin tomar ninguna foto
    Cuando selecciona "Guardar caso"
    Entonces la aplicación no crea el caso
    Y muestra el mensaje "Agrega al menos una foto del daño"

    Ejemplos:
      | lote   | nota                          |
      | Lote 1 | Hojas amarillas en la entrada |
      | Lote 4 |                               |

  Esquema del escenario: Agricultor sin lotes
    Dado que el agricultor no tiene lotes registrados porque <situacion>
    Cuando selecciona "Nuevo caso"
    Entonces la aplicación muestra el mensaje "Primero registra un lote para crear un caso"
    Y muestra el botón "Registrar lote"

    Ejemplos:
      | situacion                       |
      | es su primer ingreso            |
      | eliminó el único lote que tenía |
