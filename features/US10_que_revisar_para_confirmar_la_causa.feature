# language: es
@US10 @EP02 @funcional
Característica: US10 - Qué revisar para confirmar la causa
  Como agricultor de maíz
  quiero recibir sugerencias de qué revisar en la planta
  para confirmar la causa antes de aplicar un producto

  Esquema del escenario: Sugerencias de revisión
    Dado que la IA mostró la causa probable "<causa>"
    Cuando el agricultor abre el detalle de la causa
    Entonces la aplicación indica la revisión "<que_revisar>"
    E indica cuándo compartir el caso con el agrónomo

    Ejemplos:
      | causa                  | que_revisar                                           |
      | Gusano cogollero       | Busca larvas o excremento dentro del cogollo          |
      | Heliothis              | Revisa la punta de la mazorca y los pelos del choclo  |
      | Deficiencia de fósforo | Observa si el color morado empieza en las hojas bajas |

  Esquema del escenario: Aviso sin receta
    Dado que el agricultor revisa las sugerencias de la causa "<causa>"
    Cuando lee el detalle
    Entonces la aplicación muestra el aviso "Confirma con tu agrónomo antes de aplicar un producto"
    Y el detalle no recomienda productos ni dosis

    Ejemplos:
      | causa             |
      | Gusano cogollero  |
      | Mancha de asfalto |

  Esquema del escenario: Resultado no reconocido
    Dado que el resultado de la IA es "No reconocido" con una confianza de <confianza> %
    Cuando el agricultor abre el resultado
    Entonces la aplicación muestra el botón "Compartir con mi agrónomo"
    Y no muestra sugerencias de revisión

    Ejemplos:
      | confianza |
      | 59        |
      | 30        |
