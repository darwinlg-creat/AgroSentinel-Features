# language: es
@US09 @EP02 @funcional
Característica: US09 - Causas probables con nivel de confianza
  Como agricultor de maíz
  quiero ver las causas probables del daño con su nivel de confianza
  para saber qué podría tener mi maíz

  Esquema del escenario: Daño reconocido
    Dado que la foto del caso es válida
    Y la IA obtiene "<causa_1>" con <conf_1> %, "<causa_2>" con <conf_2> % y "<causa_3>" con <conf_3> %
    Cuando la IA termina el análisis
    Entonces la aplicación muestra "<causa_1>" en primer lugar con <conf_1> %
    Y muestra "<causa_2>" en segundo lugar con <conf_2> %
    Y muestra "<causa_3>" en tercer lugar con <conf_3> %

    Ejemplos:
      | causa_1                | conf_1 | causa_2            | conf_2 | causa_3       | conf_3 |
      | Gusano cogollero       | 86     | Heliothis          | 9      | Daño mecánico | 5      |
      | Deficiencia de fósforo | 71     | Daño por herbicida | 18     | Roya común    | 11     |
      | Mancha de asfalto      | 60     | Roya común         | 28     | Heliothis     | 12     |

  Esquema del escenario: Daño no reconocido
    Dado que la foto del caso es válida
    Y la confianza más alta del análisis es de <confianza> %
    Cuando la IA termina el análisis
    Entonces la aplicación muestra el resultado "No reconocido"
    Y sugiere compartir el caso con el agrónomo

    Ejemplos:
      | confianza |
      | 59        |
      | 42        |
      | 15        |

  Esquema del escenario: Detalle de una causa
    Dado que la aplicación muestra la causa probable "<causa>"
    Cuando el agricultor selecciona la causa "<causa>"
    Entonces la aplicación muestra una foto de referencia de "<causa>"
    Y muestra la explicación "<explicacion>"

    Ejemplos:
      | causa                  | explicacion                                                             |
      | Gusano cogollero       | Larva que come las hojas nuevas y deja agujeros y aserrín en el cogollo |
      | Deficiencia de fósforo | Falta de fósforo en el suelo que vuelve moradas las hojas bajas         |
      | Roya común             | Hongo que forma pústulas de color café rojizo en ambas caras de la hoja |
