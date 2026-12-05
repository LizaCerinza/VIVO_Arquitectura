# EC-01 · Integridad ante resultado incierto de expedición

**Driver:** D-01 · **Origen:** MN-04, RF-08/12/13/14/18

> Integridad de los datos se entiende aquí como **consistencia del estado**: no perder, no duplicar ni reportar estados falsos. Es distinta de la integridad de la tríada CIA de seguridad (datos no manipulados sin autorización), que se trata en EC-02.

![Escenario EC-01](diagramas/EC-01_Integridad_de_los_Datos.svg)

[Ampliar diagrama](diagramas/EC-01_Integridad_de_los_Datos.svg)

| Parte | Definición |
| --- | --- |
| Fuente del estímulo | RNDC o red |
| Estímulo | Falla por omisión: se pierde la respuesta después de enviar la creación oficial. |
| Artefacto | Orquestador, adaptador y persistencia. |
| Ambiente | Operación normal, con el RNDC respondiendo lento y una expedición autorizada en curso. |
| Respuesta | Marca el intento como incierto, no crea otra expedición de la misma operación, verifica el resultado con el RNDC y registra la evidencia o pasa el caso a revisión. |
| Medida de respuesta | 0 duplicados y 0 estados Emitida sin evidencia; 100% intentos auditados; asignar a conciliación/revisión ≤ 30 min. |

**Validación:** pruebas de respuesta perdida, duplicados y concurrencia, contrato RNDC simulado, operación duplicada y restauración con conciliación.

---
[Volver al índice general](../README.md)
