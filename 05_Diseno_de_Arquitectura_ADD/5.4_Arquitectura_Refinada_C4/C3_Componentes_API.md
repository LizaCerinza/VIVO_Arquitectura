# C4 · Nivel 3 · API de recepción y gestión

Los componentes dentro del contenedor son módulos lógicos, no servicios independientes. Se muestran solo dependencias directas relevantes. Las interfaces y controles de concurrencia se detallan en [5.5](../5.5_Estados_Interfaces_y_Datos.md).

![C4 · Nivel 3 · API de recepción y gestión](imagenes/C3_Componentes_API.svg)

## Elementos
| Nombre | Tipo | Responsabilidad |
|---|---|---|
| Gateway | Gateway / proxy | Valida firma, entrada, TLS y límites. |
| Base de datos | Relacional ACID | Estados, versiones, permisos, outbox, intentos y evidencias. |
| Almacén documental | Objetos privados | Archivos privados, cifrados y controlados. |
| Cola durable | Broker | Trabajos persistentes y DLQ; entrega al menos una vez. |
| Recepción y conversación | Componente | Verifica eventos únicos; conserva progreso. |
| Identidad y vinculación | Componente | Personas, vehículos, relaciones y vigencia. |
| Gestión documental | Componente | Metadatos, solicitudes de descarga y candidatos. |
| Validación y autorización | Componente | Reglas versionadas, permiso por operación y confirmación. |
| Gestión de solicitudes | Componente | Máquina de estados y seguimiento. |
| Auditoría | Componente | Registra decisiones y cambios protegidos. |
| Relay de outbox | Componente | Publica trabajo confirmado y tolera duplicados. |

## Relaciones
| Origen | Destino | Interacción | Interfaz |
|---|---|---|---|
| Gateway | Recepción y conversación | Enruta eventos y solicitudes | HTTPS |
| Recepción y conversación | Identidad y vinculación | Identifica solicitante | Llamada interna |
| Recepción y conversación | Gestión de solicitudes | Registra evento y captura | Llamada interna |
| Gestión de solicitudes | Gestión documental | Gestiona soportes | Llamada interna |
| Gestión de solicitudes | Validación y autorización | Evalúa versión y reglas | Llamada interna |
| Validación y autorización | Identidad y vinculación | Comprueba vigencia y permiso | Llamada interna |
| Gestión de solicitudes | Auditoría | Registra cambios | Llamada interna |
| Gestión de solicitudes | Base de datos | Persiste estado y outbox | SQL |
| Identidad y vinculación | Base de datos | Consulta identidades y vínculos | SQL |
| Gestión documental | Base de datos | Registra metadatos | SQL |
| Gestión documental | Almacén documental | Consulta archivos autorizados | API privada |
| Validación y autorización | Base de datos | Consulta reglas y guarda decisión | SQL |
| Auditoría | Base de datos | Agrega evidencia | SQL |
| Relay de outbox | Base de datos | Lee pendientes y marca confirmación | SQL |
| Relay de outbox | Cola durable | Publica trabajo | Mensajería |
