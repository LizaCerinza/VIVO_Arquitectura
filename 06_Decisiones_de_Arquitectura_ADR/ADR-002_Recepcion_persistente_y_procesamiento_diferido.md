# ADR-002 · Recepción persistente y procesamiento diferido

## Estado
**Aprobado** · 2026-12-01.

## Contexto
Para cumplir EC-03 (disponibilidad) y EC-01 (integridad), VIVO debe confirmar al usuario que recibió su solicitud **sin esperar al RNDC**, y nunca puede perder algo que ya confirmó. Hay dos riesgos concretos:

- **Perder un evento confirmado.** Si VIVO responde «recibido» y luego falla antes de guardar la solicitud o su trabajo pendiente, la solicitud desaparece aunque el usuario cree que quedó registrada.
- **Perder un documento.** WhatsApp entrega los archivos como **enlaces temporales que vencen**. Si VIVO no los descarga a tiempo, el soporte se pierde y hay que pedirlo de nuevo.

Además, el ADR-001 fijó un equipo con **pocas manos en operación**, así que cada componente nuevo de infraestructura tiene un costo alto de operación.

**Alternativas evaluadas** para guardar el trabajo pendiente:

| Alternativa | A favor | En contra | Resultado |
|---|---|---|---|
| (a) Doble escritura: guardar en la BD y publicar en un broker por separado | Simple de programar. | Si falla entre las dos escrituras, queda un evento sin trabajo o un trabajo sin evento: se pierde información. | Descartada |
| (b) **Tabla de trabajos en la misma base de datos** | Evento y trabajo se guardan en **una sola transacción**, sin infraestructura nueva. El worker toma trabajos con bloqueo de filas (`SELECT … FOR UPDATE SKIP LOCKED`). Suficiente para la carga de diseño (unas 1.500 solicitudes al día, ráfagas de 50). | Menos rendimiento que un broker con cargas muy altas; la consulta periódica (*polling*) agrega algo de carga a la BD. | **Elegida** |
| (c) Broker durable + Transactional Outbox | Mejor aislamiento y escalado de consumidores; cola de mensajes fallidos (DLQ) incluida. | Un componente más que operar y monitorear, más el relay del outbox y consumidores idempotentes. Es costo que el equipo no necesita asumir con el volumen actual. | Descartada por ahora |

## Decisión
VIVO guarda el **evento y su trabajo pendiente en la misma transacción** de la base de datos, en una **tabla de trabajos**, y **solo después** confirma la recepción (ACK). Un archivo se confirma como recibido únicamente cuando quedó guardado de forma durable en el almacén documental. Las descargas de documentos tienen prioridad para no perder enlaces que vencen.

**Por qué:** la tabla de trabajos garantiza que no se pierde nada confirmado, con **una sola transacción local** y **sin agregar infraestructura**. Esto es lo que necesitan EC-01 y EC-03, y lo que puede operar un equipo pequeño (ADR-001). Un broker resolvería problemas de volumen que VIVO no tiene hoy.

**Cuándo se revisa:** se cambiará a broker + outbox, en un nuevo ADR que reemplace a este, si en el piloto se cumple alguna de estas condiciones:
- la consulta de trabajos afecta el p95 de recepción (más de 3 s);
- se necesitan varios consumidores independientes para el mismo evento;
- la carga sostenida supera la capacidad medida de la BD.

## Consecuencias
- (+) **0 eventos confirmados perdidos**: si la BD no guarda, VIVO no confirma.
- (+) Sin infraestructura nueva; la recuperación de trabajos pendientes es parte de la BD.
- (+) Un trabajo puede reintentarse sin duplicar efectos, gracias a la idempotencia (ADR-005).
- (−) Si la base de datos falla, VIVO **no acepta** nuevas solicitudes: es una dependencia crítica (riesgo R-04).
- (−) Consistencia eventual: el usuario ve «pendiente» hasta que el worker procesa.
- (−) Si un enlace de WhatsApp vence antes de descargarlo, hay que pedir el documento de nuevo.

## Cumplimiento
- **Pruebas de falla** antes y después del *commit* (VAL-04/05): ningún evento confirmado se pierde y ningún efecto se duplica.
- **Prueba de carga** con ráfagas de 50 eventos (VAL-08/12/14): el p95 de recepción se mantiene en 3 s o menos con la tabla de trabajos.
- **Prueba de documentos**: un archivo solo figura como recibido después de guardarse; un enlace vencido genera una solicitud de reenvío.

## Notas
- **Autoras:** Liza Cerinza, Valentina Luna.
- **Aprobado:** 2026-12-01.
- **Relacionado con:** ADR-001 (estilo), ADR-005 (idempotencia y conciliación), ADR-007 (almacén documental), ADR-009 (prioridad de trabajos); escenarios EC-01 y EC-03; riesgos R-04, R-05, R-08 y R-17.
- No es una transacción distribuida: todo ocurre en la misma base de datos. Ver [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
