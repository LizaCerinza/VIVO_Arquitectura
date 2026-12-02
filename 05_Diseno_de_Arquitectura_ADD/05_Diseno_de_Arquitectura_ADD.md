# 5. Diseño de arquitectura (ADD)

La arquitectura se construye de forma iterativa a partir de cinco drivers, funcionalidad primaria, restricciones y preocupaciones. VIVO adopta un monolito modular para la lógica principal y un procesador de fondo independiente. Se conservan transacciones locales, límites explícitos de módulos y adaptadores de integración.

| Sección | Documento |
| --- | --- |
| 5.1 | [Drivers y entradas](5.1_Drivers_de_Arquitectura.md) |
| 5.2 | [Iteraciones ADD](5.2_Iteraciones_ADD.md) |
| 5.3 | [Conceptos y alternativas](5.3_Conceptos_de_Diseno.md) |
| 5.4 | [Arquitectura C4](5.4_Arquitectura_Refinada_C4/5.4_Arquitectura_Refinada_C4.md) |
| 5.5 | [Estados, interfaces y datos](5.5_Estados_Interfaces_y_Datos.md) |
| 5.6 | [Controles de arquitectura](5.6_Controles_de_Arquitectura.md) |

![Contenedores VIVO](5.4_Arquitectura_Refinada_C4/imagenes/C2_Contenedores.svg)

[Ampliar diagrama](5.4_Arquitectura_Refinada_C4/imagenes/C2_Contenedores.svg)

Los trabajos pendientes se guardan en una **tabla de trabajos en la misma base de datos** que la solicitud, en una sola transacción, y el procesador de fondo los toma de ahí (ADR-002). No hay broker. La vista de despliegue propone la infraestructura en **AWS** con servicios administrados.

---
[Volver al índice general](../README.md)
