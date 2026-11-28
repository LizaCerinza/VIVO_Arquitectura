# C4 · Nivel 2 · Contenedores

Cada contenedor es una unidad ejecutable/desplegable o un almacén, no necesariamente un contenedor Docker. La aplicación principal y el worker se ejecutan por separado. El almacén documental es nuevo respecto del diseño original.

![C4 · Nivel 2 · Contenedores](imagenes/C2_Contenedores.svg)

## Elementos
| Nombre | Tipo | Responsabilidad |
|---|---|---|
| Conductor / propietario | Persona | Solicita, confirma y consulta operaciones autorizadas. |
| Operador VIVO | Persona | Revisa excepciones y seguimiento. |
| Responsable de cumplimiento / administrador | Persona | Configura reglas y permisos; controla habilitación. |
| WhatsApp Business Platform | Sistema externo | Canal externo de mensajes y medios. |
| RNDC | Sistema externo | Sistema oficial de registro de operaciones. |
| Extracción documental (opcional) | Sistema externo | OCR/IA de candidatos; sin autoridad ni credenciales RNDC. |
| Gateway | Gateway / proxy | Valida firma, entrada, TLS y límites. |
| API de recepción y gestión | Aplicación web | Monolito modular: identidad, vinculación, solicitud, validación y auditoría. |
| Consola operativa | SPA web | Revisión, seguimiento y configuración autorizada. |
| Procesador de fondo | Worker separado | Descarga/extracción, trámites, conciliación y notificaciones. |
| Base de datos | Relacional ACID | Estados, versiones, permisos, outbox, intentos y evidencias. |
| Almacén documental | Objetos privados | Archivos privados, cifrados y controlados. |
| Cola durable | Broker | Trabajos persistentes y DLQ; entrega al menos una vez. |
| Monitor y alertas | Observabilidad | Métricas, circuitos, trabajos y alertas sin datos personales. |

## Relaciones
| Origen | Destino | Interacción | Interfaz |
|---|---|---|---|
| Conductor / propietario | WhatsApp Business Platform | Solicita y confirma | Chat |
| Operador VIVO | Consola operativa | Revisa excepciones | HTTPS |
| Responsable de cumplimiento / administrador | Consola operativa | Administra reglas y permisos | HTTPS |
| WhatsApp Business Platform | Gateway | Envía eventos firmados | HTTPS |
| Consola operativa | Gateway | Consulta y modifica según permiso | HTTPS/JSON |
| Gateway | API de recepción y gestión | Enruta entrada verificada | HTTPS/JSON |
| API de recepción y gestión | Base de datos | Persiste estado, evidencia y outbox | SQL |
| API de recepción y gestión | Almacén documental | Consulta soportes autorizados | API privada |
| API de recepción y gestión | Cola durable | Publica trabajos del outbox | Mensajería |
| API de recepción y gestión | WhatsApp Business Platform | Responde estado de conversación | HTTPS |
| Procesador de fondo | Cola durable | Consume trabajos | Mensajería |
| Procesador de fondo | Base de datos | Reserva, revalida y actualiza estado | SQL |
| Procesador de fondo | Almacén documental | Guarda y obtiene soportes | API privada |
| Procesador de fondo | Extracción documental (opcional) | Extrae candidatos si está autorizado | Adaptador |
| Procesador de fondo | RNDC | Tramita y consulta solo con permiso | Servicio web autorizado |
| Procesador de fondo | WhatsApp Business Platform | Descarga medios y notifica | HTTPS |
| API de recepción y gestión | Monitor y alertas | Envía métricas y alertas | Telemetría |
| Procesador de fondo | Monitor y alertas | Reporta errores y pendientes | Telemetría |
| Monitor y alertas | Operador VIVO | Alerta incidencias | Canal operativo |
