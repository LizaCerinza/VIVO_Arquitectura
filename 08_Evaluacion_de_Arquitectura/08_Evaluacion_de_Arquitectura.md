# 8. Evaluación de arquitectura

Presentación ante comité: máximo 20 minutos. La entrega incluye [presentación HTML](presentacion/VIVO.html), [guion](Guion_Presentacion_20min.md), [preguntas](Preguntas_del_Comite.md) y [plan de validación](Plan_de_Validacion.md). No se afirma haber realizado un ATAM formal ni pruebas funcionales.

## Revisión de diseño inspirada en ATAM (ligera)
| Escenario | Enfoque | Punto sensible / trade-off | Riesgo residual | Estado |
|---|---|---|---|---|
| EC-01 | Persistencia previa, cola, circuito | Timeout, capacidad de cola, disponibilidad BD; costo vs recuperación | R-04/05 | Diseño razonado; validar VAL-01/04/08. |
| EC-02 | Estados, unicidad, reserva y conciliación | Semántica externa y costo de esperar; integridad vs velocidad | R-02/08/10 | Condicionado a contrato y prueba VAL-02/05/06. |
| EC-03 | Identidad, permiso contextual, reglas y auditoría | Fricción y revisión vs automatización; expiración de permisos | R-01/03/06/07/11 | Validar VAL-03/07. |

Puntos de no-riesgo condicionales: el ingreso no necesita llamar al RNDC si la persistencia está operativa; los documentos no autorizan automáticamente un trámite; los IDs internos permiten deduplicar dentro de VIVO si se aplican restricciones y transacciones. No significa riesgo cero. Los temas de riesgo más relevantes son autorización y responsabilidad de la empresa, integridad de la operación externa y continuidad operativa. El comité debe revisar supuestos, cuestionar alternativas y registrar observaciones.

Criterio de cierre académico: ocho puntos documentados, C4 hasta componentes, mínimo cinco ADR y matriz con mitigaciones. Criterio de activación real: habilitación, contratos y reglas aprobados, validación de seguridad/recuperación y pruebas de integración autorizadas; no confundir los dos cierres.
