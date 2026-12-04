# AgroSentinel – Pruebas de Aceptación (Gherkin / BDD)

Repositorio de pruebas de aceptación del proyecto **AgroSentinel**, correspondiente al curso **1ASI0786 – Ingeniería de Requisitos** (Universidad Peruana de Ciencias Aplicadas, Sección NRC 7003, Ciclo académico 2026-20).

## Descripción de la solución

**AgroSentinel** es una aplicación móvil centrada en casos para registrar, identificar y dar seguimiento a los daños en cultivos de maíz mediante inteligencia artificial (IA), con historial por lote, caso compartido con el ingeniero agrónomo y registro sin conexión con sincronización posterior.

## Integrantes del equipo (Grupo 6)

| Integrante | Código | Rol |
| :--- | :--- | :--- |
| Gonzales Rua, James Linnk | U202523519 | Analista de datos |
| Lule Gil, Darwin | U20251J994 | Arquitecto de infraestructura |
| Ochante Chate, Marco Antonio | U20251J570 | Desarrollador backend |
| Oro Crispin, Jackson Everton | U20251J696 | Analista funcional |
| Zapata Ramos, Jesús David | U20251K620 | Ingeniero de software (Scrum) |
| Zarate Chelqquetuma, Denis | U20251K283 | Investigador UX |

## Archivos `.feature` incluidos

Se incluyen las pruebas de aceptación de los dos epics de *core business* (**EP01** y **EP02**) y cuatro historias no funcionales (**US06**, **US12**, **US13** y **US25**): **14 archivos**, **42 escenarios** y **113 filas de datos**.

| User Story | Epic | Tipo | Escenarios | Filas de datos | Archivo |
| :--- | :--- | :--- | :---: | :---: | :--- |
| US01 | EP01 | Funcional | 3 | 7 | [US01_registrar_caso_con_foto.feature](features/US01_registrar_caso_con_foto.feature) |
| US02 | EP01 | Funcional | 3 | 7 | [US02_agregar_fotos_de_otras_partes.feature](features/US02_agregar_fotos_de_otras_partes.feature) |
| US03 | EP01 | Funcional | 3 | 6 | [US03_indicar_lote_y_sector.feature](features/US03_indicar_lote_y_sector.feature) |
| US04 | EP01 | Funcional | 3 | 7 | [US04_agregar_nota_de_voz_o_escrita.feature](features/US04_agregar_nota_de_voz_o_escrita.feature) |
| US05 | EP01 | Funcional | 3 | 11 | [US05_registrar_acciones_del_caso.feature](features/US05_registrar_acciones_del_caso.feature) |
| US06 | EP01 | No funcional | 3 | 8 | [US06_fotos_livianas.feature](features/US06_fotos_livianas.feature) |
| US07 | EP02 | Funcional | 3 | 8 | [US07_revision_de_la_calidad_de_la_foto.feature](features/US07_revision_de_la_calidad_de_la_foto.feature) |
| US08 | EP02 | Funcional | 3 | 11 | [US08_guia_para_tomar_la_foto.feature](features/US08_guia_para_tomar_la_foto.feature) |
| US09 | EP02 | Funcional | 3 | 9 | [US09_causas_probables_con_nivel_de_confianza.feature](features/US09_causas_probables_con_nivel_de_confianza.feature) |
| US10 | EP02 | Funcional | 3 | 7 | [US10_que_revisar_para_confirmar_la_causa.feature](features/US10_que_revisar_para_confirmar_la_causa.feature) |
| US11 | EP02 | Funcional | 3 | 6 | [US11_confirmacion_del_agronomo.feature](features/US11_confirmacion_del_agronomo.feature) |
| US12 | EP02 | No funcional | 3 | 6 | [US12_tiempo_de_respuesta.feature](features/US12_tiempo_de_respuesta.feature) |
| US13 | EP02 | No funcional | 3 | 11 | [US13_precision_minima.feature](features/US13_precision_minima.feature) |
| US25 | EP04 | No funcional | 3 | 9 | [US25_proteccion_de_los_datos.feature](features/US25_proteccion_de_los_datos.feature) |

## Etiquetas, idioma y visualización en Visual Studio Code

Cada archivo utiliza las etiquetas `@USxx`, `@EPxx` y `@funcional` o `@no_funcional` para filtrar las pruebas por historia, por epic o por tipo.

Los 14 archivos utilizan la directiva `# language: es` para redactar tanto las palabras clave (`Característica`, `Esquema del escenario`, `Escenario`, `Dado`, `Cuando`, `Entonces`, `Y`, `E`, `Ejemplos`) como los pasos y tablas de datos **100 % en español**.

Para visualizar la sintaxis y el formato de tablas en Visual Studio Code, se recomienda instalar la extensión **Cucumber (Gherkin) Full Support** (`alexkrechik.cucumberautocomplete`) de Alexander Krechik.
