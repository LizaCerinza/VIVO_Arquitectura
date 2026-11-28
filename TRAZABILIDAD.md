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
