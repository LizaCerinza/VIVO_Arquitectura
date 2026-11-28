# EC-02 · Integridad ante resultado incierto de expedición

**Driver:** D-01 · **Origen:** MN-04, RF-08/12/13/14/18

![Escenario EC-02](diagramas/EC-02_Integridad_de_los_Datos.svg)

[Ampliar diagrama](diagramas/EC-02_Integridad_de_los_Datos.svg)

| Parte | Definición |
| --- | --- |
| Fuente del estímulo | RNDC o red |
| Estímulo | Se pierde la respuesta tras enviar creación oficial. |
| Artefacto | Orquestador, adaptador y persistencia. |
| Ambiente | Solicitud autorizada, remesas previas verificadas, operación en trámite. |
| Respuesta | Marcar intento incierto, bloquear nuevas creaciones de la misma operación/etapa, consultar mediante contrato validado; registrar evidencia verificable o pasar a revisión. Solo repetir con no ejecución probada o idempotencia externa demostrada. |
| Medida de respuesta | 0 duplicados y 0 estados Emitida sin evidencia; 100% intentos auditados; asignar a conciliación/revisión ≤ 30 min. |

**Validación:** VAL-02/05/06/11/15. Ver [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
