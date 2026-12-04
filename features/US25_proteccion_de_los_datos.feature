# language: es
@US25 @EP04 @no_funcional
Característica: US25 - Protección de los datos del caso (no funcional)
  Como agricultor de maíz
  quiero que mis casos se guarden y se envíen de forma protegida
  para que solo los vean las personas que autorizo

  Esquema del escenario: Envío protegido
    Dado que el agricultor tiene un caso listo para enviar
    Y la conexión con el servidor usa "<protocolo>"
    Cuando el caso se envía por internet
    Entonces la información viaja cifrada con "<protocolo>"

    Ejemplos:
      | protocolo |
      | TLS 1.3   |
      | TLS 1.2   |

  Esquema del escenario: Información guardada
    Dado que un caso está guardado en "<lugar>"
    Cuando alguien intenta leer el dato "<dato>" fuera de la aplicación
    Entonces el dato aparece cifrado con AES de 256 bits y no se puede leer

    Ejemplos:
      | lugar   | dato          |
      | celular | fotos         |
      | celular | notas de voz  |
      | nube    | fotos         |
      | nube    | ubicación GPS |

  Esquema del escenario: Conexión no segura
    Dado que la conexión disponible es "<conexion>"
    Cuando el caso se intenta enviar
    Entonces la aplicación no envía el caso y lo conserva en el celular
    Y muestra el aviso "No se pudo enviar de forma segura"

    Ejemplos:
      | conexion                           |
      | HTTP sin cifrar                    |
      | TLS 1.1                            |
      | certificado del servidor no válido |
