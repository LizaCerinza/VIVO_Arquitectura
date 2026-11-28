# ADR-002 · Recepción persistente y procesamiento diferido

## Estado
Propuesto para el diseño objetivo académico (28 de noviembre de 2026). El replanteamiento general fue aprobado por el negocio en la conversación; la implementación, revisión del equipo y validación de controles quedan pendientes. No equivale a aceptación de riesgos ni autorización productiva.

## Contexto
D-01/D-03; EC-01. Eventos y archivos tienen tiempos distintos; confirmar antes de guardar puede perder trabajo.

## Decisión
Persistir evento y outbox en la misma transacción antes del ACK; descargar medios por worker y confirmar soporte solo cuando sea durable. Relay publica en cola con confirmación; consumidor idempotente. Comparar doble escritura directa (riesgo de pérdida), trabajo BD (menos infraestructura; alternativa) y outbox+cola (seleccionado, condicionado a VAL-08).

## Consecuencias
Recepción independiente y recuperación de tareas; entrega al menos una vez, posible duplicación interna y latencia eventual; requiere monitor y DLQ. Si BD falla no se acepta, si medio expira se pide reenvío.

## Cumplimiento
VAL-01/04/05/08: fallar antes/después de commit y publicar, recuperar, verificar 0 pérdidas de aceptados y 0 efectos duplicados locales.

## Notas
EC-01/02; R-04/05/08. No equivale a transacción distribuida. Consultar [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

**Refinamiento:** priorizar descarga de medios con expiración y controlar antigúedad por clase; confirmar al proveedor solo evento persistido, no archivo. Si se elige tabla BD, el registro transaccional de trabajo reemplaza publicación a broker, manteniendo reservas y recuperación. VAL-08/12/14.
