# Diagrama de secuencia · Recepción de una solicitud y trámite ante el RNDC

Flujo principal de VIVO, de punta a punta. Los pasos numerados son los mismos de la vista dinámica `Secuencia_Recepcion_Tramite` de [workspace.dsl](workspace.dsl).

![Diagrama de secuencia de recepción y trámite](imagenes/Secuencia_Recepcion_Tramite.svg)

[Ampliar diagrama](imagenes/Secuencia_Recepcion_Tramite.svg)

**Recepción (EC-03, ADR-002).**
1. El conductor envía la solicitud y los documentos por WhatsApp.
2. WhatsApp entrega el evento firmado al **gateway**, que verifica la firma y los límites de uso.
3. El gateway pasa la entrada verificada a la **API**.
4. La API guarda la **solicitud y su trabajo pendiente en una sola transacción**. Solo después del *commit* responde «recibido, en proceso». La API **nunca llama al RNDC**, así que la recepción sigue aunque el RNDC esté caído.

**Procesamiento diferido (procesador de fondo).**

5. El **procesador de fondo** toma el trabajo con bloqueo de fila (`SKIP LOCKED`), así dos hilos nunca toman el mismo (ADR-002, ADR-009).
6. Descarga los documentos antes de que venza el enlace temporal de WhatsApp.
7. Los guarda cifrados en el **almacén documental** (ADR-007).
8. Pide a la **extracción** candidatos de datos; los candidatos no autorizan nada por sí solos (ADR-006).
9. Revalida el permiso, **registra el intento** y tramita el manifiesto ante el **RNDC** a través del adaptador (ADR-003, ADR-004, ADR-005).
10. Registra el resultado y la evidencia en la base de datos.
11. Envía el resultado al conductor por WhatsApp.

Si el RNDC no responde, el trabajo queda pendiente y se reintenta. Si el resultado es incierto, pasa a conciliación: ver [secuencia de conciliación](Secuencia_Conciliacion.md).

---
[Volver al índice general](../../README.md)
