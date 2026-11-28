# EC-02 · Integridad ante resultado incierto de expedición

**Driver:** D-01. **Origen:** MN-04, RF-08/12/13/14/18.

![EC-02 · Integridad ante resultado incierto de expedición](diagramas/EC-02_Integridad_de_los_Datos.svg)

| Parte | Definición |
|---|---|
| Fuente del estímulo | RNDC o red |
| Estímulo | Se pierde la respuesta tras enviar una creación oficial. |
| Artefacto | Orquestador, adaptador RNDC y persistencia de operaciones. |
| Ambiente | Solicitud autorizada, remesas previas verificadas y operación en trámite. |
| Respuesta | Marcar resultado incierto y conservar referencia/intento; bloquear nueva creación. Consultar usando mecanismo oficial confirmado; si existe resultado verificable, registrar número y evidencia; si sigue incierto, revisión manual sin reenvío. Solo se habilita otro intento con evidencia autorizada de no ejecución o idempotencia externa probada. |
| Medida de respuesta | 0 duplicados y 0 estados Emitida sin evidencia en casos de prueba; 100% de intentos auditados; asignar a conciliación/revisión ≤ 30 min (objetivo de diseño, no resolución oficial). |

**Validación propuesta:** VAL-02, VAL-05, VAL-06. No se han ejecutado pruebas. Los tiempos son umbrales iniciales por validar con operación. Ver [referencias del curso](../REFERENCIAS.md).
