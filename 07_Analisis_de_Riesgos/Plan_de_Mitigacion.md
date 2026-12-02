# Plan de mitigación de riesgos medios y altos

Los tratamientos y responsables por rol se establecen para la construcción y el piloto. El residual objetivo es condicional a la evidencia; no se reduce la calificación inicial por documentar un control.

| ID | Tratamiento | Responsable por rol | Validación | Residual objetivo | ADR |
| --- | --- | --- | --- | --- | --- |
| R-01 | Bloqueo productivo, habilitación y autorización por etapa; simulación. | Cumplimiento / operación | VAL-03/06/10 | 1×3=3 con evidencia | ADR-003/004 |
| R-02 | Intento previo, bloquear recreación, consulta autorizada y revisión; prueba de respuesta perdida. | Arquitectura / operación | VAL-02/05/06/15 | 1×3=3 con evidencia | ADR-003/005/008 |
| R-03 | Alta verificada, autorización contextual, revocación y revisión. | Cumplimiento / seguridad | VAL-03/07 | 1×3=3 con evidencia | ADR-004/006 |
| R-04 | No ACK sin persistir; respaldo cifrado, restauración y conciliación; definir RTO/RPO. | Operación técnica | VAL-04/09/15 | 1×3=3 con evidencia | ADR-002/007/008 |
| R-05 | Medición separada, degradación, circuito, alertas, límites, reanudación gradual. | Operación técnica | VAL-01/08/12/14 | 2×2=4 si disminuye impacto interno | ADR-001/003/009 |
| R-06 | Gestor de secretos, mínimo privilegio, rotación, ambientes separados, sin secretos en logs/IA. | Seguridad / cumplimiento | VAL-03/06 | 1×3=3 con evidencia | ADR-003/004 |
| R-07 | Cuarentena, límites, cifrado, autorización por archivo, retención, revisión de proveedor y logs mínimos. | Seguridad / cumplimiento | VAL-03/07/13 | 1×3=3 con evidencia | ADR-004/006/007 |
| R-08 | Unicidad, reserva con bloqueo de fila (SKIP LOCKED), versión, transacciones, idempotencia y conciliación. | Desarrollo / QA | VAL-02/05 | 1×3=3 con evidencia | ADR-002/005 |
| R-09 | Usar servicios administrados de AWS y la tabla de trabajos en la BD (sin broker); medir costo y esfuerzo, limitar alcance y OCR. | Arquitectura / negocio | VAL-08/12 | 1×2=2 con medición | ADR-001/006/009 |
| R-10 | Adaptadores, reglas versionadas, pruebas de contrato, bloquear tipo no soportado. | Cumplimiento / desarrollo | VAL-06/09 | 1×3=3 con evidencia | ADR-003/004/005 |
| R-11 | Candidatos con fuente, validar, confirmar y revisar; extractor sin permiso RNDC. | Operación / QA | VAL-07 | 1×3=3 con evidencia | ADR-006/007 |
| R-12 | Excluir cobro del núcleo; expedición gratuita no condicionada; revisar modelo futuro. | Negocio / asesoría jurídica | VAL-10 | 1×3=3 con evidencia | ADR-004 |
| R-13 | Tareas y evidencias, procedimiento autorizado y alertas de vencimiento. | Operación / cumplimiento | VAL-06/10/13 | 1×3=3 con evidencia | ADR-003/005 |
| R-14 | Contratos versionados, migración compatible, pruebas y conciliación antes de reactivar. | Desarrollo / operación | VAL-09/15 | 1×3=3 con evidencia | ADR-001/005/008 |
| R-15 | Identidad de negocio, revisión de duplicados, etapa estable. | Operación / desarrollo | VAL-11 | 1×3=3 con evidencia | ADR-005 |
| R-16 | Cupos, prioridades y capacidad reservada; métricas de atraso. | Desarrollo / operación | VAL-08/12 | 1×3=3 con evidencia | ADR-009 |
| R-17 | Priorizar descarga, verificar vigencia, pedir reenvío sin confirmar archivo inexistente. | Operación / desarrollo | VAL-14 | 1×3=3 con evidencia | ADR-002/009 |
| R-18 | Reglas compartidas versionadas, compatibilidad y revalidación en ejecución. | Seguridad / desarrollo | VAL-03/09 | 1×3=3 con evidencia | ADR-004 |
| R-19 | Verificación, recuperación independiente, reautenticación sensible y revocación. | Seguridad / cumplimiento | VAL-03/07 | 1×3=3 con evidencia | ADR-004 |

**Seguimiento:** revisar al preparar diseño detallado, piloto y producción, y ante cambio de contrato, incidente o desviación de métricas. Si un criterio falla, mantener calificación y decidir mitigación adicional o bloqueo. La caída externa continúa como exposición residual; no se promete contingencia no autorizada. La aceptación corresponde al responsable del negocio y cumplimiento.

---
[Volver al índice general](../README.md)
