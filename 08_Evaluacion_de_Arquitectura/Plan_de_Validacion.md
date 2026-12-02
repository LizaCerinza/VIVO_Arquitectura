# Plan de validación de arquitectura

**Alcance:** plan experimental para verificar la arquitectura durante la implementación. Todos los experimentos usan simuladores, datos sintéticos y credenciales ficticias. No se realizan trámites reales. Mantener registro de versión, configuración, carga, casos, evidencia, resultado, responsable y riesgo residual. El objetivo de diseño p95 <= 3 s para recepción interna, alerta <= 5 min, inicio de reanudación <= 15 min y asignación a conciliación <= 30 min provienen de los escenarios existentes; no son SLA. Los demás umbrales se acuerdan antes de producción.

| ID | Hipótesis / procedimiento | Criterio de aceptación propuesto | Responsable propuesto |
|---|---|---|---|
| VAL-01 | Simular RNDC caído 30 min con carga de diseño; verificar ACK tras commit y circuito, alertas y recuperación. | 0 eventos aceptados perdidos; p95 interno <= 3 s; alerta <= 5 min; comenzar reanudación <= 15 min tras recuperación confirmada. | QA/operación |
| VAL-02 | Simular efecto oficial exitoso y respuesta perdida, caída entre intento y respuesta, respuesta tardía y consulta negativa no concluyente. | 0 recreaciones inciertas y 0 estados Emitida sin evidencia; 100% intentos auditados; asignar revisión <= 30 min. | QA/desarrollo |
| VAL-03 | Matriz de permisos negativos: recursos ajenos, cuenta comprometida, revocación antes de reserva, cambio de versión, descarga y consola. | 100% casos negativos bloqueados/auditados; 0 fugas/llamadas no autorizadas. Si ya pudo salir, bloquear nuevas creaciones y conciliar; alertar <= 5 min tras 3 intentos según EC-02. | Seguridad/QA |
| VAL-04 | Fallar BD (conmutación Multi-AZ), procesador de fondo y almacén de objetos por separado; simular respaldo y restauración coordinada; verificar referencias, permisos y pendientes. | No confirmar eventos sin persistencia; recuperar casos según alcance y medir RTO/RPO; no reactivar creaciones sin conciliación. Umbrales por acordar. | Operación/QA |
| VAL-05 | Duplicar eventos/trabajos, ejecutar varios procesadores de fondo sobre la misma tabla de trabajos; fallar antes/después de tomar el trabajo y de persistir; cambiar versión durante espera. | 0 efectos internos duplicados en conjunto de prueba; ninguna nueva creación equivalente por cambio de versión; reservas atómicas y estado verificable. | Desarrollo/QA |
| VAL-06 | Probar adaptador con contrato simulado y escenarios de rechazo, consultas y cambio incompatible; verificar bloqueo de ambiente real. | 100% incompatibilidades sembradas detectadas; 0 llamadas reales; antes de producción, contrato/semántica/credenciales y habilitación confirmados por responsables. | Cumplimiento/desarrollo |
| VAL-07 | Documentos sintéticos legibles, incorrectos, hostiles y cuentas de identidad simulada; extraer candidatos, comprobar reenvío y validación. | Ninguna extracción autoriza sola; 0 archivos ajenos expuestos; cuarentena y revisión; medir exactitud por campo y tasa de revisión, metas por acordar. | QA/seguridad |
| VAL-08 | Probar la tabla de trabajos en la BD con el volumen de diseño, ráfagas, distribución de archivos y fallas; medir costo y esfuerzo. | Cumplir p95 de ingreso y no perder eventos aceptados en pruebas; medir p95/p99, backlog, edad, consumo y costo. Si no se cumple, evaluar un broker en un nuevo ADR (ADR-002). | Arquitectura/operación |
| VAL-09 | Despliegue con API/procesador de fondo en versiones mixtas; migración compatible, rollback de código, contrato incompatible, restauración. | No ejecutar trabajos obsoletos ni perder historial; bloquear cambios incompatibles; no tratar rollback como reversión oficial. Medir duración, objetivo por acordar. | Desarrollo/operación |
| VAL-10 | Revisar con responsables habilitación, privacidad, modelo comercial, obligaciones posteriores y procedimientos de contingencia. | Evidencia formal de condiciones y aprobación antes de producción. Expedición no condicionada a pagos; pruebas académicas no acreditan cumplimiento. | Negocio/cumplimiento |
| VAL-11 | Crear solicitudes con UUID diferentes que representan una misma operación; variar datos, duplicar etapa y simular corrección autorizada. | 0 nuevas creaciones equivalentes; casos ambiguos pasan a revisión; no bloquear operaciones legítimas distintas en conjunto acordado. Regla de negocio aprobada. | Operación/QA |
| VAL-12 | Saturar OCR con archivos lentos mientras se reciben eventos y se tramitan/concilian casos autorizados; repetir en ambas alternativas de trabajo. | p95 de ingreso <= 3 s y 0 pérdidas; comprobar capacidad reservada, ausencia de bloqueo indefinido por clase, medir p95/p99 y antigüedad. Metas por clase por acordar. | QA/arquitectura |
| VAL-13 | Reconstruir historia de casos con cambios, permisos, intentos, remesas, entrega y corrección desde consola autorizada. | 100% eventos requeridos del conjunto de prueba presentes, 0 datos ajenos expuestos; medir tiempo de reconstrucción, objetivo por acordar. | Cumplimiento/QA |
| VAL-14 | Simular medio temporal vencido, descarga lenta, caída antes de guardar y reenvío por usuario. | Nunca confirmar documento no guardado; registrar falla, solicitar reenvío, preservar evento y correlación; medir edad de descarga. | QA/operación |
| VAL-15 | Simular RNDC con efecto oficial, restaurar BD previa al efecto e intentar reactivar; repetir con evidencia faltante, revocación y ventana no acotada. | 0 recreaciones inciertas; 100% casos sembrados revisados; conservar bloqueo hasta conciliación y aprobación; RTO recepción/reactivación y RPO por medir. | Operación/cumplimiento/QA |

## Priorización
1. VAL-02/05/11/15: integridad de operaciones oficiales y recuperación.
2. VAL-03/07/06/10: identidad, seguridad, integración y condiciones de salida.
3. VAL-01/04/08/12/14: disponibilidad, capacidad y costo.
4. VAL-09/13: desplegabilidad y trazabilidad.

## Registro de evidencias
Para cada experimento se registra: identificador, fecha, versión, ambiente, datos sintéticos y configuración, métricas obtenidas, evidencias, resultado frente al criterio, desviaciones, responsable y riesgo residual. El plan define procedimientos y criterios; no reporta resultados de ejecución.

La disponibilidad mensual ≥ 99,5% interna se mide en una ventana mensual, no se demuestra con 30 minutos de simulación. Las pruebas sintéticas no acreditan idempotencia externa universal, seguridad absoluta ni cumplimiento normativo. Revisar ADR y matriz si falla un criterio.

---
[Volver al índice general](../README.md)
