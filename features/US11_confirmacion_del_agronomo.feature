# language: es
@US11 @EP02 @funcional
Característica: US11 - Confirmación del agrónomo para mejorar la IA
  Como ingeniero agrónomo
  quiero que mi confirmación o corrección de la causa quede guardada junto con la foto
  para que la IA aprenda de casos reales de campo

  Esquema del escenario: Causa confirmada
    Dado que el agrónomo revisa un caso con la causa sugerida "<causa>"
    Cuando confirma la causa
    Entonces la aplicación guarda la foto con la causa "<causa>"
    Y el caso muestra "<causa>" como "Confirmada por el agrónomo"

    Ejemplos:
      | causa            |
      | Gusano cogollero |
      | Roya común       |

  Esquema del escenario: Causa corregida
    Dado que el agrónomo revisa un caso con la causa sugerida "<sugerida>"
    Cuando elige la causa "<corregida>" de la lista
    Entonces la aplicación guarda la foto con la causa "<corregida>"
    Y el caso muestra "<corregida>" como la causa elegida por el agrónomo

    Ejemplos:
      | sugerida               | corregida          |
      | Heliothis              | Gusano cogollero   |
      | Deficiencia de fósforo | Daño por herbicida |

  Esquema del escenario: Caso no reconocido
    Dado que el resultado de la IA para el caso "<caso>" fue "No reconocido"
    Cuando el agrónomo registra la causa "<causa>"
    Entonces la aplicación guarda la foto con la causa "<causa>" para mejorar el reconocimiento

    Ejemplos:
      | caso   | causa                    |
      | C-0021 | Deficiencia de nitrógeno |
      | C-0034 | Mancha de asfalto        |
