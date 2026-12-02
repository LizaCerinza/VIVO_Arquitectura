# EC-03 · Disponibilidad ante caída del RNDC

**Driver:** D-03 · **Origen:** MN-01, RF-04/05/14/22

![Escenario EC-03](diagramas/EC-03_Disponibilidad.svg)

[Ampliar diagrama](diagramas/EC-03_Disponibilidad.svg)

| Parte | Definición |
| --- | --- |
| Fuente del estímulo | RNDC |
| Estímulo | Servicio sin respuesta durante 30 minutos. |
| Artefacto | Recepción, persistencia y procesador. |
| Ambiente | Pico de diseño, WhatsApp y almacenamiento interno disponibles. |
| Respuesta | Persistir eventos aceptados; descargar soportes de forma diferida y confirmar archivo solo al guardarlo. Mantener pendientes, abrir circuito, alertar y reanudar solo trabajos elegibles; no repetir creaciones inciertas. |
| Medida de respuesta | 0 eventos aceptados perdidos; p95 interno ≤ 3 s; alerta ≤ 5 min; iniciar reanudación ≤ 15 min tras recuperación confirmada. Objetivo mensual ≥ 99,5%, medido por separado. |

**Validación:** VAL-01/04/08/12/14. Ver [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
