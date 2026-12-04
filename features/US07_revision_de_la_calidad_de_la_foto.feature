# language: es
@US07 @EP02 @funcional
Característica: US07 - Revisión de la calidad de la foto
  Como agricultor de maíz
  quiero que la IA me avise si la foto no sirve
  para tomar otra antes de consultar

  Esquema del escenario: Foto útil
    Dado que el agricultor tomó una foto de la parte "<parte>" con enfoque "<enfoque>" y luz "<luz>"
    Cuando la IA revisa la foto
    Entonces la aplicación marca la foto como "Foto válida"
    Y continúa con el reconocimiento del daño

    Ejemplos:
      | parte   | enfoque | luz      |
      | hoja    | nítido  | adecuada |
      | cogollo | nítido  | adecuada |
      | mazorca | nítido  | adecuada |

  Esquema del escenario: Foto borrosa u oscura
    Dado que el agricultor tomó una foto con el problema "<problema>"
    Cuando la IA revisa la foto
    Entonces la aplicación muestra el motivo "<motivo>"
    Y pide tomar otra foto

    Ejemplos:
      | problema                   | motivo                        |
      | desenfocada                | La foto está borrosa          |
      | con poca luz               | La foto está oscura           |
      | desenfocada y con poca luz | La foto está borrosa y oscura |

  Esquema del escenario: Foto tomada de lejos
    Dado que la foto muestra la planta a <distancia_m> metros y no se ve el daño
    Cuando la IA revisa la foto
    Entonces la aplicación muestra el mensaje "Acércate a la parte dañada"
    Y pide tomar otra foto

    Ejemplos:
      | distancia_m |
      | 2           |
      | 5           |
