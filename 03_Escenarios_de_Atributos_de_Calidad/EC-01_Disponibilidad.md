# EC-01 · Disponibilidad ante caída del RNDC

**Driver:** D-03. **Origen:** MN-01, RF-04/05/14/22.

![EC-01 · Disponibilidad ante caída del RNDC](diagramas/EC-01_Disponibilidad.svg)

| Parte | Definición |
|---|---|
| Fuente del estímulo | RNDC |
| Estímulo | El servicio no responde durante 30 minutos. |
| Artefacto | Recepción, persistencia y procesador de trámites. |
| Ambiente | Pico de diseño; WhatsApp y almacenamiento interno disponibles. |
| Respuesta | Persistir eventos aceptados, descargar soportes de forma diferida y no confirmar documento recibido hasta guardarlo. Mantener solicitudes pendientes, abrir circuito y alertar. Al recuperarse, reanudar solo trabajos elegibles; no repetir creaciones inciertas. |
| Medida de respuesta | 0 eventos aceptados perdidos en la prueba; p95 de recepción interna ≤ 3 s; alerta ≤ 5 min; iniciar reanudación de trabajos elegibles ≤ 15 min desde recuperación confirmada; objetivo mensual interno ≥ 99,5%, no medible en una prueba de 30 min. |

**Validación propuesta:** VAL-01, VAL-04, VAL-08. No se han ejecutado pruebas. Los tiempos son umbrales iniciales por validar con operación. Ver [referencias del curso](../REFERENCIAS.md).
