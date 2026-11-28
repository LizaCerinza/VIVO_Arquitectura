# Plan de mitigación de riesgos medios y altos

Responsables por rol, propuestos; se asignarán personas reales en revisión. Todas las acciones están pendientes de ejecución. El residual es una meta condicionada, no una reducción medida.

| ID | Tratamiento / acción | Responsable propuesto | Validación | Riesgo residual objetivo | ADR |
|---|---|---|---|---|---|
| R-01 | Bloqueo productivo por defecto, verificación habilitación y autorización antes de cada etapa; solo simulación hasta cumplir requisitos. | Cumplimiento / operación | VAL-03/06 | 1×3=3; condicionado a evidencia de habilitación y controles. | ADR-003/004 |
| R-02 | Persistir intento, bloquear recreación, consultar solo con contrato validado; revisión manual y pruebas de respuesta perdida. | Arquitectura / operación | VAL-02/05/06 | 1×3=3; si no se confirma conciliación, mantener bloqueo y riesgo alto. | ADR-003/005 |
| R-03 | Alta verificada, autorización por recurso y revalidación, revocación, reglas aprobadas y revisión. | Cumplimiento / seguridad | VAL-03/07 | 1×3=3 tras pruebas y procedimiento. | ADR-004/006 |
| R-04 | No confirmar sin persistir; respaldo cifrado y restauración coordinada; definir RTO/RPO, probar redundancia. | Operación técnica | VAL-04/09 | 1×3=3 tras restauración exitosa. | ADR-002/007 |
| R-05 | Medición separada, degradación, circuito, alertas, límites y reanudación gradual; contingencia solo oficial. | Operación técnica | VAL-01/08 | 2×2=4 si se reduce impacto interno; caída externa residual. | ADR-001/003 |
| R-06 | Gestor de secretos, mínimo privilegio, rotación, ambientes separados, sin credenciales en logs/IA. | Seguridad / cumplimiento | VAL-03/06 | 1×3=3 tras controles verificados. | ADR-003/004 |
| R-07 | Cuarentena, límites, cifrado, autorización por archivo, retención y revisión de proveedor; excluir datos de logs. | Seguridad / cumplimiento | VAL-03/07 | 1×3=3 tras pruebas y política aprobada. | ADR-004/006/007 |
| R-08 | Unicidad, reserva atómica, versión, transacciones, DLQ; recuperación ambigua deriva a conciliación. | Desarrollo / QA | VAL-02/05 | 1×3=3 tras pruebas de concurrencia. | ADR-002/005 |
| R-09 | Comparar trabajos en BD; piloto con métricas; revisión de umbral y costos; limitar servicios iniciales. | Arquitectura / negocio | VAL-08 | 1×2=2 si la decisión se soporta en mediciones. | ADR-001/006 |
| R-10 | Adaptadores, reglas versionadas, pruebas de contrato, bloquear tipo no soportado. | Cumplimiento / desarrollo | VAL-06/09 | 1×3=3 tras control de cambios. | ADR-003/005 |
| R-11 | Candidatos con fuente, validar, confirmar, revisión humana de excepción; bloquear incongruencias; proveedor sin permisos RNDC. | Operación / QA | VAL-07 | 1×3=3 tras evaluación; falsificación residual requiere procedimiento. | ADR-006/007 |
| R-12 | Excluir cobro de núcleo, expedición gratuita no condicionada; revisión jurídica antes de diseñar suscripciones. | Negocio / asesoría jurídica | VAL-10 | 1×3=3 si se mantiene fuera y se aprueba modelo futuro. | ADR-004 |
| R-13 | Registrar tareas posteriores y evidencias; procedimiento manual autorizado hasta automatizar; alertas de vencimiento. | Operación / cumplimiento | VAL-06/10 | 1×3=3 tras procedimiento y verificación. | ADR-003/005 |
| R-14 | Versionar contratos internos, migraciones compatibles, pruebas smoke, restauración y conciliación antes de reactivar. | Desarrollo / operación | VAL-09 | 1×3=3 tras ensayo. | ADR-001/005 |
| R-15 | Identidad de negocio, detección y revisión de duplicados, unicidad por etapa estable. | Operación / desarrollo | VAL-11 | 1x3=3 tras criterios de negocio aprobados y prueba. | ADR-005 |
| R-16 | Cupos y prioridades por clase, capacidad de trámite/conciliación, métricas de atraso. | Desarrollo / operación | VAL-08/12 | 1x3=3 tras prueba de carga. | ADR-009 |
| R-17 | Priorizar descarga, validar referencia, alertar vencimiento y pedir reenvío sin confirmar archivo inexistente. | Operación / desarrollo | VAL-14 | 1x3=3 tras prueba de expiración y recuperación. | ADR-002/009 |
| R-18 | Reglas compartidas versionadas, pruebas de compatibilidad y revalidación en ejecución. | Seguridad / desarrollo | VAL-03/09 | 1x3=3 tras pruebas negativas y despliegue mixto. | ADR-004 |
| R-19 | Verificación de identidad, recuperación independiente, reautenticación sensible y revocación. | Seguridad / cumplimiento | VAL-03/07 | 1x3=3 tras prueba de escenarios comprometidos. | ADR-004 |

**Seguimiento:** revisar antes de diseño detallado, piloto y activación productiva, y ante cambios del RNDC, incidentes o métricas fuera de objetivo. Si una prueba no reduce el riesgo, conservar la calificación inicial y decidir mitigación adicional o bloqueo. No se ha realizado taller ni aceptación formal.

R-04/R-14 se complementan con ADR-008 y VAL-15; la restauración no autoriza nuevas creaciones. R-05/R-09 incorporan ADR-009 y VAL-12/14. No se cambia ninguna calificación inicial por haber definido mitigaciones. Aceptación de riesgo residual corresponde a responsables del negocio.
