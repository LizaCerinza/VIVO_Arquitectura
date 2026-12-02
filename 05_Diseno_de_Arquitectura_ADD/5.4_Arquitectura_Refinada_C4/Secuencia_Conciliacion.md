# Vista dinámica · EC-01

![Secuencia de conciliación](imagenes/Secuencia_Conciliacion.svg)

[Ampliar diagrama](imagenes/Secuencia_Conciliacion.svg)

1. Worker reserva etapa estable y verifica autorización vigente, habilitación y versión; registra intento y posible envío antes de la llamada.
2. Adaptador ejecuta la creación autorizada. El RNDC puede efectuarla aunque la respuesta se pierda.
3. Ante timeout o caída después de posible envío, persistir incertidumbre (o detectarla durante recuperación). Bloquear nuevas creaciones equivalentes.
4. Conciliador consulta con mecanismo oficial validado. Si hay evidencia positiva, guarda número, evidencia y estado en una transacción; notifica por separado.
5. Si no hay evidencia concluyente, deriva a revisión sin repetir. Solo se permite nuevo intento si la no ejecución está demostrada o la idempotencia externa es verificable, y se revalida autorización.

La identidad de etapa es estable aun con cambios de versión; una consulta negativa no demuestra por sí misma no ejecución. La recuperación tras restauración aplica el mismo principio a toda la ventana afectada (VAL-15).

---
[Volver al índice general](../../README.md)
