# Trazabilidad de arquitectura

Relación entre metas, requisitos, drivers, escenarios, decisiones, riesgos y validaciones. Los mecanismos se desarrollan en C2/C3, estados y controles del [diseño ADD](05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md).

| Meta | Requisitos | Driver | Escenario | Mecanismo | ADR | Riesgo | VAL |
| --- | --- | --- | --- | --- | --- | --- | --- |
| MN-01 | RF-04/05/22 | D-03 | EC-01/04/07 | ACK, trabajo persistente, circuito, cupos y restauración | 001/002/003/008/009 | 04/05/14/16/17 | 01/04/08/12/14/15 |
| MN-02 | RF-05–10 | D-01/D-03/D-05 | EC-07 | Extracción asistida, reglas, revisión y aislamiento | 006/007/009 | 09/11/16 | 07/08/12 |
| MN-03 | RF-01–03/08/10/18; RT-01/03/07 | D-02 | EC-03 | Identidad, autorización por recurso, revocación y objetos privados | 004/006/007 | 01/03/06/07/11/18/19 | 03/07/09/10 |
| MN-04 | RF-11–15 | D-01 | EC-02/04 | Etapa estable, reserva, estados, intento y conciliación | 003/005/008 | 02/08/10/14/15 | 02/05/06/11/15 |
| MN-05 | RF-11/19; RT-04 | D-05 | EC-06 | Adaptadores, pruebas de contrato y reglas compartidas | 003/004/006 | 10/18 | 06/09 |
| MN-06 | RF-16–18/22 | D-04 | EC-05 | Correlación, versiones, auditoría, evidencias y consola | 004/005/007 | 07/13 | 03/06/10/13 |
| Restricción comercial | RF-20/21 excluidos; RT-06 | D-02 | EC-03 | No condicionar expedición a pago | 004 | 12 | 10 |

Consultar [escenarios](03_Escenarios_de_Atributos_de_Calidad/03_Escenarios_de_Atributos_de_Calidad.md), [ADR](06_Decisiones_de_Arquitectura_ADR/06_Decisiones_de_Arquitectura_ADR.md), [riesgos](07_Analisis_de_Riesgos/Matriz_de_Riesgos.md) y [validaciones](08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md). Los números de las últimas tres columnas corresponden a los identificadores ADR, R y VAL.

---
[Volver al índice general](README.md)
