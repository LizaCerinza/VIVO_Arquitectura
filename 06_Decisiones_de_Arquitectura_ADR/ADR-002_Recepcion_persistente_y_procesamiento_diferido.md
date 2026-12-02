# ADR-002 · Recepción persistente y procesamiento diferido

## Estado
**Aprobado** · 2026-12-01.

## Contexto
El ADR-001 definió un **monolito modular**. Falta decidir **cómo se ejecuta el trabajo lento o que depende de terceros**: descargar documentos, extraer datos, tramitar ante el RNDC, conciliar y notificar. Para cumplir EC-03 (disponibilidad) y EC-01 (integridad), VIVO debe confirmar al usuario que recibió su solicitud **sin esperar al RNDC**, y nunca puede perder algo que ya confirmó. Hay tres riesgos concretos:

- **Recepción bloqueada.** Si la recepción espera al RNDC (que es intermitente) o a la extracción (lenta y variable), una falla externa deja a VIVO sin recibir solicitudes.
- **Perder un evento confirmado.** Si VIVO responde «recibido» y luego falla antes de guardar la solicitud o su trabajo pendiente, la solicitud desaparece aunque el usuario cree que quedó registrada.
- **Perder un documento.** WhatsApp entrega los archivos como **enlaces temporales que vencen**. Si VIVO no los descarga a tiempo, el soporte se pierde y hay que pedirlo de nuevo.

Además, el equipo tiene **pocas manos en operación** (ADR-001), así que cada componente nuevo de infraestructura tiene un costo alto.

Este ADR toma **dos decisiones encadenadas**: dónde se ejecuta el trabajo y dónde se guarda el trabajo pendiente.

### Alternativas evaluadas · 1. Dónde se ejecuta el trabajo lento

| Alternativa | Patrón / táctica relacionada | A favor | En contra | Resultado |
|---|---|---|---|---|
| (a) Síncrono dentro de la API: la API llama al RNDC y responde al final | *Request-Reply* síncrono (Hohpe & Woolf) | La más simple: un solo flujo, el usuario recibe el resultado en la misma respuesta. | La recepción depende del RNDC y de la extracción: si el RNDC cae o tarda, VIVO deja de recibir (incumple D-03). Los tiempos de espera largos agotan los hilos de la API. | Descartada |
| (b) Hilos en segundo plano dentro de la API (tareas en memoria) | Tarea asíncrona *fire-and-forget* | No necesita otro proceso; la API responde rápido. | El trabajo vive en memoria: si la API se reinicia o se despliega, se pierde. La extracción compite por CPU y memoria con la recepción. | Descartada |
| (c) **Procesador de fondo (*worker*) como proceso separado** que toma trabajos persistidos | *Background Jobs* y *Asynchronous Request-Reply* (Microsoft); *Queue-Based Load Leveling* (Microsoft); *Competing Consumers* y *Polling Consumer* (Hohpe & Woolf); tácticas de Bass: **degradación controlada**, **introducir concurrencia** y **planificar recursos** | La recepción no depende del RNDC; el trabajo sobrevive a reinicios porque está en la BD; la carga se nivela (las ráfagas esperan en la tabla); varios hilos procesan en paralelo. | Un proceso más que desplegar y monitorear; consistencia eventual: el usuario ve «pendiente» antes del resultado. | **Elegida** |

### Alternativas evaluadas · 2. Dónde se guarda el trabajo pendiente

| Alternativa | Patrón / táctica relacionada | A favor | En contra | Resultado |
|---|---|---|---|---|
| (a) Doble escritura: guardar en la BD y publicar en un broker por separado | Antipatrón *dual write* (Richardson) | Simple de programar. | Si falla entre las dos escrituras, queda un evento sin trabajo o un trabajo sin evento: se pierde información. | Descartada |
| (b) **Tabla de trabajos en la misma base de datos** | Variante del *Transactional Outbox* sin broker (Richardson) + *Polling Consumer* (Hohpe & Woolf); táctica de Bass: **transacciones** | Evento y trabajo se guardan en **una sola transacción**, sin infraestructura nueva. El procesador toma trabajos con bloqueo de filas (`SELECT … FOR UPDATE SKIP LOCKED`), así dos hilos nunca toman el mismo. Suficiente para la carga de diseño (unas 1.500 solicitudes al día, ráfagas de 50). | Menos rendimiento que un broker con cargas muy altas; la consulta periódica (*polling*) agrega algo de carga a la BD. | **Elegida** |
| (c) Broker durable + *Transactional Outbox* | *Transactional Outbox* + *Message Relay* (Richardson); *Guaranteed Delivery* y *Dead Letter Channel* (Hohpe & Woolf) | Mejor aislamiento y escalado de consumidores; cola de mensajes fallidos incluida. | Un componente más que operar y monitorear, más el relay del outbox. Es costo que el equipo no necesita asumir con el volumen actual. | Descartada por ahora |

## Decisión
**1. Procesador de fondo.** Del mismo código del monolito modular salen **dos procesos**:

- **API:** recibe los mensajes de WhatsApp y las acciones de la consola, valida, guarda y **responde de inmediato** («recibido, en proceso»). Nunca llama al RNDC ni al extractor.
- **Procesador de fondo (*worker*):** proceso separado, sin acceso de usuarios, que toma los trabajos pendientes y hace lo lento o lo que depende de terceros. Usa los mismos módulos de dominio que la API: no es un servicio con su propio dominio.

**2. Tabla de trabajos.** VIVO guarda el **evento y su trabajo pendiente en la misma transacción** de la base de datos, y **solo después** confirma la recepción (ACK). Un archivo se confirma como recibido únicamente cuando quedó guardado de forma durable en el almacén documental. Las descargas de documentos tienen prioridad para no perder enlaces que vencen (ADR-009).

**Flujo de un trabajo:**

1. La API guarda la solicitud y su trabajo (estado «pendiente») en una transacción y responde al usuario.
2. El procesador consulta la tabla y toma un trabajo con bloqueo de fila; lo marca «en curso».
3. Ejecuta la tarea: descarga, extracción, trámite RNDC, conciliación o notificación.
4. Si termina bien, marca el trabajo «hecho» y guarda el resultado y la evidencia en la misma transacción. Si falla por una causa temporal (p. ej., RNDC caído), lo deja «pendiente» con la hora del siguiente intento (ADR-003). Si se agotan los intentos o el resultado es incierto, lo pasa a conciliación o a revisión (ADR-005).
5. El usuario recibe el resultado por WhatsApp cuando el trabajo termina.

**Por qué:** separar la recepción del procesamiento es lo que permite seguir recibiendo con el RNDC caído (EC-03), y guardar el trabajo en la misma transacción que la solicitud garantiza que no se pierde nada confirmado (EC-01). La tabla de trabajos logra ambas cosas con **una sola transacción local** y **sin agregar infraestructura**, lo que puede operar un equipo pequeño. Las tareas en memoria perderían trabajo en cada reinicio, y un broker resolvería problemas de volumen que VIVO no tiene hoy.

**Cuándo se revisa:** se cambiará a broker + outbox, en un nuevo ADR que reemplace la parte 2 de este, si en el piloto se cumple alguna de estas condiciones:
- la consulta de trabajos afecta el p95 de recepción (más de 3 s);
- se necesitan varios consumidores independientes para el mismo evento;
- la carga sostenida supera la capacidad medida de la BD.

## Consecuencias
- (+) **La recepción sigue funcionando con el RNDC caído**: solo se frena el procesador de fondo.
- (+) **0 eventos confirmados perdidos**: si la BD no guarda, VIVO no confirma; un reinicio no borra trabajos.
- (+) Sin infraestructura nueva; las ráfagas esperan en la tabla en lugar de saturar la API.
- (+) Un trabajo puede reintentarse sin duplicar efectos, gracias a la idempotencia (ADR-005).
- (−) Un proceso más que desplegar; API y procesador deben usar versiones compatibles de contratos y reglas.
- (−) Si la base de datos falla, VIVO **no acepta** nuevas solicitudes: es una dependencia crítica (riesgo R-04).
- (−) Consistencia eventual: el usuario ve «pendiente» hasta que el procesador termina.
- (−) Entrega al menos una vez: un trabajo puede ejecutarse dos veces tras una caída, por eso se exige idempotencia.
- (−) Si un enlace de WhatsApp vence antes de descargarlo, hay que pedir el documento de nuevo.

## Cumplimiento
- **Prueba de recepción con el RNDC simulado caído** (VAL-01): la API confirma sin esperar al trámite.
- **Pruebas de falla** antes y después del *commit* y reinicio del procesador a mitad de un trabajo (VAL-04/05): ningún evento confirmado se pierde y ningún efecto se duplica.
- **Prueba de carga** con ráfagas de 50 eventos (VAL-08/12/14): el p95 de recepción se mantiene en 3 s o menos con la tabla de trabajos.
- **Prueba de documentos:** un archivo solo figura como recibido después de guardarse; un enlace vencido genera una solicitud de reenvío.
- **Prueba de arquitectura:** el código de la API no puede llamar al adaptador RNDC ni al extractor.

## Notas
- **Autoras:** Liza Cerinza, Valentina Luna.
- **Aprobado:** 2026-12-01.
- **Fuentes de patrones:** Hohpe & Woolf (2003), *Enterprise Integration Patterns*; Richardson (2018), *Microservices Patterns*; Microsoft, *Cloud Design Patterns*; Bass, Clements & Kazman, tácticas de disponibilidad y desempeño.
- **Relacionado con:** ADR-001 (estilo), ADR-003 (adaptador RNDC y reintentos), ADR-005 (idempotencia y conciliación), ADR-007 (almacén documental), ADR-009 (prioridad de trabajos); escenarios EC-01 y EC-03; riesgos R-04, R-05, R-08 y R-17.
- No es una transacción distribuida: todo ocurre en la misma base de datos. Ver [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
