# Especificación · Recepción de solicitud

**Trazabilidad:** RF-04/05/07/16; EC-03; ADR-001/002/009.

## Objetivo
Recibir evento firmado, deduplicar, guardar la solicitud y su trabajo en la tabla de trabajos en una sola transacción antes del ACK, sin llamar al RNDC; el procesador de fondo toma el trabajo con bloqueo de fila (SKIP LOCKED). Confirmar un soporte solo tras guardarlo en el almacén documental; las descargas tienen prioridad.

## Criterio de aceptación
Superar las pruebas de RNDC caído, falla de BD o almacén, duplicados y concurrencia y enlace vencido. Datos sintéticos, sin llamadas reales RNDC durante pruebas.

---
[Volver al índice general](../../README.md)
