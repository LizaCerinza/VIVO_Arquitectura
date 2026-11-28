# Plan de validación arquitectónica

Todas las pruebas están propuestas, no ejecutadas. Ambiente aislado, datos sintéticos, simuladores WhatsApp/RNDC, sin credenciales productivas. Los umbrales de tiempo son objetivos iniciales, no SLA. Las pruebas no demuestran cumplimiento legal ni disponibilidad real de terceros.

| ID | Driver / escenario | Procedimiento | Criterio de éxito | Estado |
|---|---|---|---|---|
| VAL-01 | EC-01 / D-03 | Simular caída RNDC 30 min con carga propuesta; restaurar; observar p95 de ACK interno, pérdida, alerta y reanudación. | 0 aceptados perdidos; p95 ≤3 s; alerta ≤5 min; reanudación elegible ≤15 min; disponibilidad mensual se mide aparte. | Pendiente |
| VAL-02 | EC-02 / D-01 | Simular creación ejecutada sin respuesta, consulta inconclusa, confirmación tardía, caída tras intento persistido. | 0 nuevas creaciones mientras incierto; 0 duplicados en simulador; 0 Emitida sin evidencia; revisión/conciliación ≤30 min. | Pendiente |
| VAL-03 | EC-03 / D-02 | Matriz de roles y recursos: identidad ajena, vehículo ajeno, revocación en cola, consola sin permiso, documento ajeno y falta de habilitación. | 100% negativos rechazados y auditados; 0 fuga/llamada oficial; alerta ≤5 min tras 3 intentos de prueba. | Pendiente |
| VAL-04 | D-01/D-03/D-04 | Fallar BD y broker antes/después de commit; restaurar BD y objetos, comparar hashes y pendientes. | No ACK antes de persistir; 0 aceptados perdidos en fallos controlados; restauración consistente; RTO/RPO a acordar. | Pendiente |
| VAL-05 | D-01 | Repetir eventos y entregas; dos workers compiten por misma etapa; respuesta fuera de orden; caída entre publicación y marca. | Restricción única y versión impiden duplicados locales; no recrear etapa incierta/confirmada; historial completo. | Pendiente |
| VAL-06 | D-05/RT-01/04/07 | Revisión de guía y prueba de contrato con simulador; tras permiso formal, ensayo en ambiente autorizado de consultas, etapas y códigos. | Contrato y semántica documentados; sin acceso real antes de habilitación; resultado no concluyente bloquea recreación. | Pendiente |
| VAL-07 | D-01/D-02 | Conjunto sintético de archivos legibles/ilegibles, campos falsos/inconsistentes, adjuntos hostiles y contenido que intenta alterar instrucciones; revisar límites y permisos. | Candidatos no pueden expedir; 100% casos de inconsistencia definidos bloqueados o revisados; exactitud por campo y tasa de revisión por acordar; no fuga. | Pendiente |
| VAL-08 | D-03/PA-06 | Prueba comparativa cola+outbox vs trabajos BD con carga propuesta, archivos representativos y recuperación. | Medir p95, capacidad, antigüedad de cola, CPU/BD, costo operativo; decidir con línea base; no presumir ganador. | Pendiente |
| VAL-09 | D-03/PA-07 | Desplegar versiones compatibles API/worker, migración, smoke tests y reversión de código; probar restauración/conciliación. | Sin incompatibilidad de contratos; sin reexpedición por rollback; métricas y objetivo de despliegue por acordar. | Pendiente |
| VAL-10 | RT-01/06, RF-17 | Revisión jurídica y operativa del modelo, habilitación, vinculación, documentos, cobros, cumplidos y procedimiento manual. | Aprobación documentada por responsables reales; sin pago como condición de expedición; tareas y responsables de cierre definidos. | Pendiente |

Registrar versión, configuración, carga, datos sintéticos, métricas, logs sin datos sensibles y resultado de cada prueba. Reportar fallos, no modificar las metas para aparentar cumplimiento. La activación real exige autorización verificable y ambiente permitido.
