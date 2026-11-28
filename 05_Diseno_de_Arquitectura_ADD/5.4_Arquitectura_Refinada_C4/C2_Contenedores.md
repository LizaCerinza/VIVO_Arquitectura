# C4 · Nivel 2 · Contenedores

Cada contenedor es una unidad ejecutable/desplegable o un almacén, no necesariamente Docker. API y worker se ejecutan por separado. El trabajo se guarda de forma transaccional; la tabla BD y el broker son alternativas. El ACK no espera llamadas externas.

![C4 · Nivel 2 · Contenedores](imagenes/C2_Contenedores.svg)

[Ampliar diagrama SVG](imagenes/C2_Contenedores.svg)

## Elementos
| Nombre | Tipo | Responsabilidad |
| --- | --- | --- |
| Conductor / propietario | Persona | Solicita, confirma y consulta sus operaciones. |
| Operador VIVO | Persona | Revisa excepciones y seguimiento. |
| Cumplimiento / administración | Persona | Configura reglas, permisos y habilitación. |
| WhatsApp Business Platform | Sistema externo | Canal de mensajes y medios. |
| RNDC | Sistema externo | Fuente oficial de resultados. |
| Extracción documental | Sistema externo | OCR/IA de candidatos, opcional, sin autoridad. |
| Gateway | Control / módulo | Firma, TLS, validación y límites. |
| API de recepción y gestión | Sistema / aplicación / módulo | Monolito modular; identidad, reglas, solicitudes. |
| Consola operativa | Sistema / aplicación / módulo | Revisión, seguimiento y configuración. |
| Procesador de fondo | Sistema / aplicación / módulo | Descarga, extracción, trámite, conciliación y avisos. |
| Base de datos | Almacén / trabajos | Relacional ACID; estado, intentos, versiones y trabajo. |
| Almacén documental | Almacén / trabajos | Objetos privados, cifrados y verificados. |
| Trabajos persistentes | Almacén / trabajos | Tabla BD o broker con outbox, según VAL-08/12. |
| Monitor y alertas | Control / módulo | Métricas y alertas sin datos personales. |

## Relaciones
| Origen | Destino | Interacción | Interfaz |
| --- | --- | --- | --- |
| Conductor / propietario | WhatsApp Business Platform | Solicita y confirma | Chat |
| Operador VIVO | Consola operativa | Revisa excepciones | HTTPS |
| Cumplimiento / administración | Consola operativa | Controla reglas y permisos | HTTPS |
| WhatsApp Business Platform | Gateway | Eventos firmados | HTTPS |
| Consola operativa | Gateway | Consulta y modifica | HTTPS/JSON |
| Gateway | API de recepción y gestión | Entrada verificada | HTTPS/JSON |
| API de recepción y gestión | Base de datos | Persiste evento, estado y trabajo | SQL |
| API de recepción y gestión | Almacén documental | Consulta soportes autorizados | API privada |
| API de recepción y gestión | Trabajos persistentes | Registra trabajo / relay | SQL o mensajería |
| Procesador de fondo | Trabajos persistentes | Consume y confirma | SQL o mensajería |
| Procesador de fondo | Base de datos | Reserva, revalida, actualiza | SQL |
| Procesador de fondo | Almacén documental | Guarda y obtiene soportes | API privada |
| Procesador de fondo | Extracción documental | Extrae candidatos | Adaptador opcional |
| Procesador de fondo | RNDC | Tramita y consulta | Servicio autorizado |
| Procesador de fondo | WhatsApp Business Platform | Descarga medios y notifica | HTTPS |
| API de recepción y gestión | Monitor y alertas | Métricas y alertas | Telemetría |
| Procesador de fondo | Monitor y alertas | Errores, trabajos y circuitos | Telemetría |
| Monitor y alertas | Operador VIVO | Alerta incidencias | Canal operativo |

Ver [estados e interfaces](../5.5_Estados_Interfaces_y_Datos.md) y [controles](../5.6_Controles_de_Arquitectura.md).

---
[Volver al índice general](../../README.md)
