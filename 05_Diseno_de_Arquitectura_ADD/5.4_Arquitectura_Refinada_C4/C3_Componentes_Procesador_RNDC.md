# C4 · Nivel 3 · Procesador de fondo

Los componentes dentro del contenedor son módulos lógicos, no servicios independientes. Se muestran solo dependencias directas relevantes. Las interfaces y controles de concurrencia se detallan en [5.5](../5.5_Estados_Interfaces_y_Datos.md).

![C4 · Nivel 3 · Procesador de fondo](imagenes/C3_Componentes_Procesador_RNDC.svg)

## Elementos
| Nombre | Tipo | Responsabilidad |
|---|---|---|
| WhatsApp Business Platform | Sistema externo | Canal externo de mensajes y medios. |
| RNDC | Sistema externo | Sistema oficial de registro de operaciones. |
| Extracción documental (opcional) | Sistema externo | OCR/IA de candidatos; sin autoridad ni credenciales RNDC. |
| Base de datos | Relacional ACID | Estados, versiones, permisos, outbox, intentos y evidencias. |
| Almacén documental | Objetos privados | Archivos privados, cifrados y controlados. |
| Cola durable | Broker | Trabajos persistentes y DLQ; entrega al menos una vez. |
| Consumidor y reserva | Componente | Deduplica y reserva atómicamente el trabajo. |
| Procesamiento documental | Componente | Descarga, analiza y extrae candidatos, nunca autoriza. |
| Orquestador de trámite | Componente | Valida permiso, habilitación y versión antes de cada paso. |
| Adaptador RNDC | Componente | Traduce contrato; timeouts, circuito y límites. |
| Conciliador | Componente | Consulta segura y revisión de resultados inciertos. |
| Notificador | Componente | Entrega estado/documento al destinatario verificado. |

## Relaciones
| Origen | Destino | Interacción | Interfaz |
|---|---|---|---|
| Consumidor y reserva | Cola durable | Consume y confirma tras persistir | Mensajería |
| Consumidor y reserva | Base de datos | Reserva y verifica versión | SQL |
| Consumidor y reserva | Procesamiento documental | Asigna trabajo documental | Interna |
| Consumidor y reserva | Orquestador de trámite | Asigna trámite | Interna |
| Consumidor y reserva | Notificador | Asigna notificación | Interna |
| Procesamiento documental | WhatsApp Business Platform | Descarga medio | HTTPS |
| Procesamiento documental | Almacén documental | Guarda archivo analizado | API privada |
| Procesamiento documental | Extracción documental (opcional) | Solicita candidatos | Adaptador |
| Procesamiento documental | Base de datos | Guarda candidatos y estado documental | SQL |
| Orquestador de trámite | Base de datos | Revalida permiso y persiste intento/resultado | SQL |
| Orquestador de trámite | Adaptador RNDC | Ejecuta comando autorizado | Interna |
| Orquestador de trámite | Conciliador | Deriva resultado incierto | Interna |
| Conciliador | Base de datos | Consulta y registra evidencia | SQL |
| Conciliador | Adaptador RNDC | Consulta oficial segura | Interna |
| Adaptador RNDC | RNDC | Registra o consulta según autorización | Servicio web |
| Notificador | Base de datos | Verifica destinatario y guarda entrega | SQL |
| Notificador | Almacén documental | Lee documento autorizado | API privada |
| Notificador | WhatsApp Business Platform | Entrega estado/documento | HTTPS |
