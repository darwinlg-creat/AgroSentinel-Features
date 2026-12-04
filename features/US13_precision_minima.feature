# language: es
@US13 @EP02 @no_funcional
Característica: US13 - Precisión mínima de la IA (no funcional)
  Como agricultor de maíz
  quiero que la causa correcta aparezca entre las tres sugerencias de la IA en al menos 8 de cada 10 fotos de campo
  para confiar en la orientación

  Esquema del escenario: Prueba con fotos de campo
    Dado que el equipo tiene <fotos> fotos de campo de "<dano>" revisadas por un agrónomo
    Y la IA no usó esas fotos para aprender
    Cuando la IA analiza esas fotos
    Entonces la causa correcta aparece entre las tres sugerencias en al menos <minimo> fotos

    Ejemplos:
      | dano                     | fotos | minimo |
      | Gusano cogollero         | 100   | 80     |
      | Heliothis                | 100   | 80     |
      | Deficiencia de fósforo   | 100   | 80     |
      | Deficiencia de nitrógeno | 100   | 80     |
      | Mancha de asfalto        | 100   | 80     |
      | Roya común               | 100   | 80     |
      | Daño por herbicida       | 100   | 80     |

  Esquema del escenario: Daños que la IA no conoce
    Dado que la prueba incluye <fotos> fotos de "<dano>", que no está en la lista de la IA
    Cuando la IA analiza esas fotos
    Entonces al menos <minimo> fotos reciben el resultado "No reconocido"

    Ejemplos:
      | dano             | fotos | minimo |
      | Daño por granizo | 50    | 40     |
      | Daño por helada  | 50    | 40     |

  Esquema del escenario: Daño que no alcanza la meta
    Dado que en la prueba "<dano>" obtuvo <aciertos> aciertos de <fotos> fotos
    Cuando el equipo revisa los resultados
    Entonces "<dano>" queda marcado como "No aprobado"
    Y la IA no sugiere "<dano>" hasta que supere una nueva prueba

    Ejemplos:
      | dano               | fotos | aciertos |
      | Roya común         | 100   | 72       |
      | Daño por herbicida | 100   | 79       |
