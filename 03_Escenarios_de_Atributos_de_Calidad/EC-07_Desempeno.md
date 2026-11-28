# EC-07 | Desempeño ante extracción lenta

**Drivers:** D-03/D-05. **Origen:** MN-01/02, RF-05/06/22, R-05/16/17.

![EC-07 · Desempeño](diagramas/EC-07_Desempeno.svg)

[Ampliar diagrama](diagramas/EC-07_Desempeno.svg)

| Parte | Definición |
|---|---|
| Fuente del estímulo | Solicitantes y proveedor de extracción |
| Estímulo | Se reciben ráfagas de eventos y archivos mientras el extractor se demora o falla. |
| Artefacto | API, BD, cola o tabla de trabajos, worker y almacén. |
| Ambiente | Carga sintética propuesta: 50 eventos simultáneos y mezcla de documentos y trámites; RNDC simulado disponible. |
| Respuesta | Persistir eventos, separar cupos por tipo de trabajo, priorizar descarga con vencimiento y trámite autorizado, aplicar tiempos límite y alertar sobre antigüedad; evitar inanición de otras clases. |
| Medida de respuesta | p95 de recepción interna <= 3 s (objetivo existente); 0 eventos aceptados perdidos; medir p95 por clase, tasa, antigüedad, CPU/BD y costo; definir umbrales de trámite con negocio. |

**Validación:** VAL-08/12/14.  Los valores de diseño no representan SLA.

---
[Volver al índice general](../README.md)
