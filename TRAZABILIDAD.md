# Trazabilidad de la arquitectura

| Meta | Requisitos / restricción | Driver | Escenario | Mecanismo y vista | ADR | Riesgo | Validación |
|---|---|---|---|---|---|---|---|
| MN-01 | RF-04/05/22 | D-03 | EC-01 | Outbox, cola y circuito; C2/C3 | ADR-001/002/003 | R-04/05 | VAL-01/04/08 |
| MN-02 | RF-05–10 | D-01/D-05 | EC-02 (integridad) | Extracción asistida y reglas, C3 | ADR-006/007 | R-09/11 | VAL-07/08 |
| MN-03 | RF-01–03/08/10/18; RT-01/03/07 | D-02 | EC-03 | Autorización por recurso y protección de archivos, C3 | ADR-004/006/007 | R-01/03/06/07/11 | VAL-03/07/10 |
| MN-04 | RF-11–15 | D-01 | EC-02 | Estados, reserva, conciliación y adaptador, C3 y secuencia | ADR-003/005 | R-02/08/10 | VAL-02/05/06 |
| MN-05 | RF-11/19; RT-04 | D-05 | EC-01/02 | Adaptadores y reglas versionadas, C3 | ADR-003/006 | R-10 | VAL-06/09 |
| MN-06 | RF-16–18/22 | D-04 | EC-02/03 | Bitácora, consola y monitor, C2/C3 | ADR-004/005/007 | R-07/13 | VAL-03/06/10 |
| Restricción comercial | RF-20/21 fuera de alcance; RT-06 | D-02 | EC-03 (autorización) | No condicionar trámite a pago | ADR-004 | R-12 | VAL-10 |

La trazabilidad documenta intención y verificaciones previstas, no evidencia de implementación. Los IDs se interpretan en esta versión; consultar historial Git para comparaciones con el modelo anterior.

## Trazabilidad complementaria de la revisión
| Meta / requisito | Driver | Escenario | Mecanismo / vista | ADR | Riesgo | Validación |
|---|---|---|---|---|---|---|
| MN-04; RF-13/14 | D-01 | EC-02 | Identidad de negocio y etapa estable; 5.5/5.6 | 005 | R-15 | VAL-11 |
| MN-01/04; RF-14/18 | D-01/D-03 | EC-04 | Modo recuperación y conciliación; despliegue | 008 | R-04/14 | VAL-04/15 |
| MN-06; RF-16/18 | D-04 | EC-05 | Correlación, evidencias, auditoría | 005/007 | R-07/13 | VAL-13 |
| MN-05; RF-11/19 | D-05 | EC-06 | Contrato, reglas versionadas y simulador | 003/004 | R-10/18 | VAL-06/09 |
| MN-01/02; RF-05/06/22 | D-03/D-05 | EC-07 | Clases, cuotas, antigúedad y referencia temporal; C3 worker | 009/002 | R-16/17 | VAL-08/12/14 |
| MN-03; RF-01/03/08/10 | D-02 | EC-03 | Identidad, recuperación de cuenta y políticas compartidas | 004 | R-18/19 | VAL-03/07 |

Los IDs originales VAL-01 a VAL-10 quedan materializados en el plan de validación; VAL-11 a VAL-15 complementan la cobertura. Ningún resultado se presenta como ejecutado.
