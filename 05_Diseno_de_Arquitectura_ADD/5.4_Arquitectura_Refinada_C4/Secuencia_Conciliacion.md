# Vista dinámica · EC-01 · Respuesta perdida del RNDC

![Secuencia de conciliación](imagenes/Secuencia_Conciliacion.svg)

[Ampliar diagrama](imagenes/Secuencia_Conciliacion.svg)

1. El **planificador** asigna el trámite al **orquestador**.
2. El orquestador **revalida** permiso, versión y habilitación y **registra el intento** en la base de datos antes de llamar (ADR-005).
3. El **adaptador** envía la creación al RNDC. La respuesta se pierde y se cumple el tiempo límite (ADR-003).
4. El orquestador marca el intento como **incierto**, bloquea nuevas creaciones de esa operación y lo deriva al **conciliador**.
5. El conciliador **consulta el estado** en el RNDC (solo lectura) a través del adaptador.
6. Si el RNDC confirma que existe, registra la **evidencia** y el estado «Emitida»; si no se puede concluir, envía el caso a **revisión humana**. Nunca reenvía la creación a ciegas.

La recuperación tras una restauración aplica el mismo principio a toda la ventana afectada (ADR-008).

---
[Volver al índice general](../../README.md)
