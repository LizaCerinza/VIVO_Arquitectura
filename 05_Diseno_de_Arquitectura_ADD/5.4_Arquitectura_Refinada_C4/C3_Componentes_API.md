# C4 · Nivel 3 · API de recepción y gestión

Los componentes son **módulos** del monolito, no servicios. La API valida y autoriza por recurso (ADR-004), guarda la solicitud y su trabajo pendiente en la misma transacción (ADR-002) y responde sin llamar al RNDC ni al extractor.

![C4 · Nivel 3 · API de recepción y gestión](imagenes/C3_Componentes_API.svg)

[Ampliar diagrama](imagenes/C3_Componentes_API.svg)

## Elementos
Cada componente es un **módulo de Spring Modulith** (Java 21 + Spring Boot 3), con límites verificados por una prueba automática ([ADR-010](../../06_Decisiones_de_Arquitectura_ADR/ADR-010_Stack_tecnologico.md)).

| Nombre | Tipo | Responsabilidad |
| --- | --- | --- |
| Recepción y conversación | Módulo | Recibe eventos de WhatsApp, descarta duplicados y conserva el progreso de la conversación. |
| Identidad y vinculación | Módulo de control | Personas, vehículos, vínculos y vigencia; MFA en la consola. |
| Validación y autorización | Módulo de control | Autorización por recurso y reglas versionadas compartidas con el worker. |
| Gestión de solicitudes | Módulo | Estado de la solicitud, identidad de la operación y registro del trabajo pendiente. |
| Gestión documental | Módulo | Metadatos, candidatos y enlaces temporales a documentos. |
| Auditoría | Módulo de control | Bitácora de solo agregado de decisiones y cambios. |

## Relaciones
| Origen | Destino | Interacción | Interfaz |
| --- | --- | --- | --- |
| Gateway | Recepción y conversación | Enruta eventos | HTTPS |
| Gateway | Identidad y vinculación | Enruta acciones de la consola | HTTPS |
| Recepción y conversación | Identidad y vinculación | Identifica al solicitante | Interna |
| Recepción y conversación | Gestión de solicitudes | Registra evento y captura | Interna |
| Gestión de solicitudes | Validación y autorización | Autoriza por recurso y valida reglas | Interna |
| Validación y autorización | Identidad y vinculación | Comprueba vínculo y vigencia | Interna |
| Gestión de solicitudes | Gestión documental | Asocia soportes | Interna |
| Gestión de solicitudes | Auditoría | Registra decisiones | Interna |
| Gestión de solicitudes | Base de datos | Guarda solicitud y trabajo (misma transacción) | SQL |
| Identidad y vinculación | Base de datos | Consulta vínculos | SQL |
| Validación y autorización | Base de datos | Consulta reglas vigentes | SQL |
| Gestión documental | Base de datos | Registra metadatos | SQL |
| Gestión documental | Almacén documental | Genera enlaces temporales | API privada |
| Auditoría | Base de datos | Agrega a la bitácora | SQL |

Ver [estados e interfaces](../5.5_Estados_Interfaces_y_Datos.md) y [controles](../5.6_Controles_de_Arquitectura.md).

---
[Volver al índice general](../../README.md)
