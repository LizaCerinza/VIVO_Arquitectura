# Plan de mitigación de riesgos medios y altos

Los tratamientos y responsables por rol se establecen para la construcción y el piloto. El residual objetivo es condicional a la evidencia; no se reduce la calificación inicial por documentar un control.

| ID | Tratamiento | Responsable por rol | Validación | Residual objetivo | ADR |
| --- | --- | --- | --- | --- | --- |
| R-01 | Bloqueo productivo, habilitación y autorización por etapa; simulación. | Cumplimiento / operación | Permisos negativos, contrato RNDC simulado y revisión de habilitación | 1×3=3 con evidencia | ADR-003/004 |
| R-02 | Intento previo, bloquear recreación, consulta autorizada y revisión; prueba de respuesta perdida. | Arquitectura / operación | Respuesta perdida, duplicados y concurrencia, contrato RNDC simulado y restauración con conciliación | 1×3=3 con evidencia | ADR-003/005/008 |
| R-03 | Alta verificada, autorización contextual, revocación y revisión. | Cumplimiento / seguridad | Permisos negativos y documentos sintéticos | 1×3=3 con evidencia | ADR-004/006 |
| R-04 | No ACK sin persistir; respaldo cifrado, restauración y conciliación; definir RTO/RPO. | Operación técnica | Falla de BD o almacén, versiones mixtas y restauración con conciliación | 1×3=3 con evidencia | ADR-002/007/008 |
| R-05 | Medición separada, degradación, circuito, alertas, límites, reanudación gradual. | Operación técnica | RNDC caído, carga de la tabla de trabajos, extracción saturada y enlace vencido | 2×2=4 si disminuye impacto interno | ADR-001/003/009 |
| R-06 | Gestor de secretos, mínimo privilegio, rotación, ambientes separados, sin secretos en logs/IA. | Seguridad / cumplimiento | Permisos negativos y contrato RNDC simulado | 1×3=3 con evidencia | ADR-003/004 |
| R-07 | Cuarentena, límites, cifrado, autorización por archivo, retención, revisión de proveedor y logs mínimos. | Seguridad / cumplimiento | Permisos negativos, documentos sintéticos y reconstrucción de historia | 1×3=3 con evidencia | ADR-004/006/007 |
| R-08 | Unicidad, reserva con bloqueo de fila (SKIP LOCKED), versión, transacciones, idempotencia y conciliación. | Desarrollo / QA | Respuesta perdida y duplicados y concurrencia | 1×3=3 con evidencia | ADR-002/005 |
| R-09 | Usar servicios administrados de AWS y la tabla de trabajos en la BD (sin broker); medir costo y esfuerzo, limitar alcance y OCR. | Arquitectura / negocio | Carga de la tabla de trabajos y extracción saturada | 1×2=2 con medición | ADR-001/006/009/010 |
| R-10 | Adaptadores, reglas versionadas, pruebas de contrato, bloquear tipo no soportado. | Cumplimiento / desarrollo | Contrato RNDC simulado y versiones mixtas | 1×3=3 con evidencia | ADR-003/004/005 |
| R-11 | Candidatos con fuente, validar, confirmar y revisar; extractor sin permiso RNDC. | Operación / QA | Documentos sintéticos | 1×3=3 con evidencia | ADR-006/007 |
| R-12 | Excluir cobro del núcleo; expedición gratuita no condicionada; revisar modelo futuro. | Negocio / asesoría jurídica | Revisión de habilitación | 1×3=3 con evidencia | ADR-004 |
| R-13 | Tareas y evidencias, procedimiento autorizado y alertas de vencimiento. | Operación / cumplimiento | Contrato RNDC simulado, revisión de habilitación y reconstrucción de historia | 1×3=3 con evidencia | ADR-003/005 |
| R-14 | Contratos versionados, migración compatible, pruebas y conciliación antes de reactivar. | Desarrollo / operación | Versiones mixtas y restauración con conciliación | 1×3=3 con evidencia | ADR-001/005/008/010 |
| R-15 | Identidad de negocio, revisión de duplicados, etapa estable. | Operación / desarrollo | Operación duplicada | 1×3=3 con evidencia | ADR-005 |
| R-16 | Cupos, prioridades y capacidad reservada; métricas de atraso. | Desarrollo / operación | Carga de la tabla de trabajos y extracción saturada | 1×3=3 con evidencia | ADR-009 |
| R-17 | Priorizar descarga, verificar vigencia, pedir reenvío sin confirmar archivo inexistente. | Operación / desarrollo | Enlace vencido | 1×3=3 con evidencia | ADR-002/009 |
| R-18 | Reglas compartidas versionadas en una sola imagen para API y worker, compatibilidad y revalidación en ejecución. | Seguridad / desarrollo | Permisos negativos y versiones mixtas | 1×3=3 con evidencia | ADR-004/010 |
| R-19 | Verificación, recuperación independiente, reautenticación sensible y revocación. | Seguridad / cumplimiento | Permisos negativos y documentos sintéticos | 1×3=3 con evidencia | ADR-004 |

**Seguimiento:** revisar al preparar diseño detallado, piloto y producción, y ante cambio de contrato, incidente o desviación de métricas. Si un criterio falla, mantener calificación y decidir mitigación adicional o bloqueo. La caída externa continúa como exposición residual; no se promete contingencia no autorizada. La aceptación corresponde al responsable del negocio y cumplimiento.

---
[Volver al índice general](../README.md)
