# ADR-002 · Recepción persistente y procesamiento diferido

## Estado
Decisión del diseño objetivo académico. Su verificación corresponde a la implementación y no autoriza por sí sola la puesta en servicio.

## Contexto
D-01/D-03; EC-03. Confirmar antes de persistir puede perder trabajo; la referencia de medio puede expirar.

## Decisión
Guardar evento y trabajo en la misma transacción antes del ACK. Descargar medios con prioridad y confirmar archivo solo durable. Comparar doble escritura (pérdidas), tabla BD (menos infraestructura) y broker con outbox (mayor aislamiento). Si se usa broker, relay con confirmación y consumidor idempotente.

## Consecuencias
Recepción independiente y recuperación de trabajo; posible duplicación de entrega, latencia eventual y DLQ cuando aplique. Si BD falla no se acepta; si expira medio, pedir reenvío.

## Cumplimiento
VAL-01/04/05/08/12/14: fallas antes/después de commit y publicación, 0 pérdidas de aceptados, 0 efectos duplicados locales y confirmación diferenciada de archivos.

## Notas
EC-01/03; R-04/05/08/17. No es transacción distribuida. Ver [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
