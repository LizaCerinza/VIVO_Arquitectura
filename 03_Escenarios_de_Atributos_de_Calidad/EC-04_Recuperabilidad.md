# EC-04 | Recuperabilidad ante restauración antigua

**Drivers:** D-01/D-03. **Origen:** MN-01/04, RF-14/18, R-04/14.

![EC-04 · Recuperabilidad](diagramas/EC-04_Recuperabilidad.svg)

[Ampliar diagrama](diagramas/EC-04_Recuperabilidad.svg)

| Parte | Definición |
|---|---|
| Fuente del estímulo | Equipo de operación |
| Estímulo | Se restaura una copia anterior a una expedición confirmada fuera de VIVO. |
| Artefacto | BD, archivos, outbox, worker y conciliador. |
| Ambiente | Simulación, servicios internos recuperados; RNDC simulado conserva el efecto. |
| Respuesta | Mantener modo solo recepción/consulta local cuando sea seguro; bloquear creaciones; reconstruir ventana de operaciones desde evidencias y consultas permitidas, conciliar y aprobar reactivación. Si no hay evidencia concluyente, mantener bloqueo. |
| Medida de respuesta | 0 nuevas creaciones de operaciones inciertas; 0 estados oficiales sin evidencia; 100% de casos sembrados en la ventana de prueba revisados; medir RTO/RPO por separado, metas por acordar. |

**Validación:** VAL-04/09/15.  Los valores de diseño no representan SLA.

---
[Volver al índice general](../README.md)
