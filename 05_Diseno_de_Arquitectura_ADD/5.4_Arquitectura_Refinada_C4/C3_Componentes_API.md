# C4 · Nivel 3 · API de recepción y gestión

Los módulos lógicos no son servicios independientes. Validación y autorización comparte biblioteca de reglas versionadas con el worker. Relay se instancia solo si se elige broker; de otro modo se persiste el trabajo en BD.

![C4 · Nivel 3 · API de recepción y gestión](imagenes/C3_Componentes_API.svg)

[Ampliar diagrama SVG](imagenes/C3_Componentes_API.svg)

## Elementos
| Nombre | Tipo | Responsabilidad |
| --- | --- | --- |
| Recepción y conversación | Sistema / aplicación / módulo | Verifica eventos únicos y conserva progreso. |
| Identidad y vinculación | Control / módulo | Personas, vehículos, relaciones y vigencia. |
| Gestión documental | Sistema / aplicación / módulo | Metadatos, descargas y candidatos. |
| Validación y autorización | Control / módulo | Reglas compartidas, versión, permiso y confirmación. |
| Gestión de solicitudes | Sistema / aplicación / módulo | Estado, identidad de negocio y seguimiento. |
| Auditoría | Control / módulo | Decisiones y cambios protegidos. |
| Relay de outbox | Sistema / aplicación / módulo | Publicación confirmada si se usa broker. |
| Gateway | Control / módulo | Firma, TLS, validación y límites. |
| Base de datos | Almacén / trabajos | Relacional ACID; estado, intentos, versiones y trabajo. |
| Almacén documental | Almacén / trabajos | Objetos privados, cifrados y verificados. |
| Trabajos persistentes | Almacén / trabajos | Tabla BD o broker con outbox, según VAL-08/12. |

## Relaciones
| Origen | Destino | Interacción | Interfaz |
| --- | --- | --- | --- |
| Gateway | Recepción y conversación | Enruta eventos | HTTPS |
| Recepción y conversación | Identidad y vinculación | Identifica solicitante | Interna |
| Recepción y conversación | Gestión de solicitudes | Registra evento y captura | Interna |
| Gestión de solicitudes | Gestión documental | Gestiona soportes | Interna |
| Gestión de solicitudes | Validación y autorización | Evalúa versión y reglas | Interna |
| Validación y autorización | Identidad y vinculación | Comprueba vigencia | Interna |
| Gestión de solicitudes | Auditoría | Registra cambios | Interna |
| Gestión de solicitudes | Base de datos | Persiste estado y trabajo | SQL |
| Identidad y vinculación | Base de datos | Consulta vínculos | SQL |
| Gestión documental | Base de datos | Registra metadatos | SQL |
| Gestión documental | Almacén documental | Consulta archivos | API privada |
| Validación y autorización | Base de datos | Consulta reglas y guarda decisión | SQL |
| Auditoría | Base de datos | Agrega evidencia | SQL |
| Relay de outbox | Base de datos | Lee pendientes / confirma | SQL |
| Relay de outbox | Trabajos persistentes | Publica si broker | Mensajería |

Ver [estados e interfaces](../5.5_Estados_Interfaces_y_Datos.md) y [controles](../5.6_Controles_de_Arquitectura.md).

---
[Volver al índice general](../../README.md)
