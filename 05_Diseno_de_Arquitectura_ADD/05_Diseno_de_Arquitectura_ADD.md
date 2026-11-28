# 5. Diseño de arquitectura (ADD)

VIVO se diseña como sistema nuevo. El objetivo es una plataforma operable para una sola empresa transportadora, con recepción desacoplada del trámite oficial, extracción documental controlada y autorización verificable.

| Sección | Documento |
|---|---|
| 5.1 | [Drivers y entradas](5.1_Drivers_de_Arquitectura.md) |
| 5.2 | [Iteraciones ADD](5.2_Iteraciones_ADD.md) |
| 5.3 | [Conceptos y alternativas](5.3_Conceptos_de_Diseno.md) |
| 5.4 | [Arquitectura C4 refinada](5.4_Arquitectura_Refinada_C4/5.4_Arquitectura_Refinada_C4.md) |
| 5.5 | [Estados, interfaces y datos](5.5_Estados_Interfaces_y_Datos.md) |
| 5.6 | [Controles de arquitectura refinados](5.6_Controles_de_Arquitectura.md) |

Se propone monolito modular como aplicación principal y un ejecutable de fondo separado; ambos pueden compartir repositorio y librerías de dominio, sin afirmar que son un único despliegue. Cola durable y outbox permiten aislar trabajo; su uso se revisará contra trabajos persistidos en BD. La expedición oficial permanece desactivada hasta habilitación y validación. Diseño, no implementación probada.
