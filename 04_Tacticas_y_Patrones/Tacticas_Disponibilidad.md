# Disponibilidad · EC-01

**Driver:** D-03. Las tácticas se seleccionan por su efecto en el escenario y no por cantidad de patrones. Ver [escenarios](../03_Escenarios_de_Atributos_de_Calidad/03_Escenarios_de_Atributos_de_Calidad.md).

![Tácticas y patrones EC-01](diagramas/T_EC-01_Disponibilidad.svg)

| ID local | Concepto | Tipo/categoría | Dónde | Mecanismo / justificación | Trade-off |
|---|---|---|---|---|---|
| T1 | Detección de excepciones y tiempo límite | Detectar | Adaptadores | Clasifica falla y resultado incierto; no confunde timeout con no ejecución. | Timeout corto aumenta casos inciertos. |
| T2 | Monitoreo y ping/eco | Detectar | Monitor y adaptador | Mide errores, latencia y antigüedad; prueba de salud solo si RNDC la autoriza. | Sondas y alertas consumen recursos; si no hay consulta segura, reanudación controlada. |
| T3 | Degradación controlada | Recuperar | API y procesador | Acepta eventos persistidos aunque RNDC falle; informa pendiente. | No garantiza expedición inmediata. |
| T4 | Reintento acotado con espera creciente | Recuperar | Procesador | Solo lectura, entrega interna idempotente o creación demostrablemente no ejecutada/externamente idempotente. | Mayor latencia; riesgo si se clasifica mal. |
| T5 | Transacciones | Prevenir | BD | Guarda ingreso y trabajo pendiente antes de confirmar. | Dependencia de la BD y contención. |
| T6 | Repuesto redundante | Recuperar | API, gateway y BD | Instancias sin estado y persistencia recuperable; dimensionar según SLO. | Costo y complejidad; no cubre fallas comunes. |
| P1 | Circuit Breaker | Patrón | Adaptador RNDC | Corta llamadas ante fallas; half-open solo con operación segura; reapertura controlada. | Calibración de umbrales. |
| P2 | Cola de nivelación de carga | Patrón | Cola/worker | Absorbe ráfagas y separa extracción de trámite oficial. | Consistencia eventual y monitoreo del atraso. |

Los IDs de esta tabla son locales al escenario (p. ej., EC-01/T1). La disponibilidad depende de toda la cadena interna; la idempotencia externa y condiciones de consulta dependen del contrato RNDC. Validar con el plan del punto 8, no declarar garantías antes de probar.
