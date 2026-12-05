# EC-03 · Disponibilidad ante caída del RNDC

**Driver:** D-03 · **Origen:** MN-01, RF-04/05/14/22

![Escenario EC-03](diagramas/EC-03_Disponibilidad.svg)

[Ampliar diagrama](diagramas/EC-03_Disponibilidad.svg)

| Parte | Definición |
| --- | --- |
| Fuente del estímulo | RNDC |
| Estímulo | Falla por omisión: el RNDC no responde durante 30 minutos. |
| Artefacto | Recepción, persistencia y procesador. |
| Ambiente | Pico de diseño, WhatsApp y almacenamiento interno disponibles. |
| Respuesta | Sigue recibiendo en modo degradado: persiste los eventos aceptados, mantiene los trámites pendientes, deja de llamar al RNDC, alerta y reanuda solo los trabajos elegibles, sin repetir creaciones inciertas. |
| Medida de respuesta | 0 eventos aceptados perdidos; p95 interno ≤ 3 s; alerta ≤ 5 min; iniciar reanudación ≤ 15 min tras recuperación confirmada. Objetivo mensual ≥ 99,5%, medido por separado. |

**Validación:** pruebas de RNDC caído, falla de BD o almacén, carga de la tabla de trabajos, extracción saturada y enlace vencido.

---
[Volver al índice general](../README.md)
