# Disponibilidad · EC-01

**Driver:** D-03. Las tácticas se seleccionan por su efecto sobre el escenario.

![Tácticas EC-01](diagramas/T_EC-01_Disponibilidad.svg)

[Ampliar diagrama](diagramas/T_EC-01_Disponibilidad.svg)

| ID local | Concepto | Tipo / categoría | Dónde | Mecanismo | Trade-off |
| --- | --- | --- | --- | --- | --- |
| T1 | Excepciones y tiempo límite | Detección | Adaptadores | Clasificar falla y resultado incierto; timeout no demuestra no ejecución. | Timeout corto aumenta incertidumbre. |
| T2 | Monitoreo y ping/eco | Detección | Monitor/adaptador | Medir errores, latencia y edad; sondas solo autorizadas. | Consumo de recursos y falsas alarmas. |
| T3 | Degradación controlada | Recuperación | API/worker | Aceptar eventos persistidos mientras RNDC falla; informar pendiente. | No expide inmediatamente. |
| T4 | Reintento acotado con espera creciente | Recuperación | Worker | Solo lectura, operación interna idempotente o creación demostrablemente segura. | Mayor espera. |
| T5 | Transacciones | Prevención | BD | Persistir evento y trabajo antes de ACK. | Contención y dependencia BD. |
| T6 | Redundancia selectiva | Recuperación | Gateway/API/BD | Instancias sin estado y persistencia recuperable; dimensionar según SLO. | Costo y fallas comunes. |
| P1 | Circuit Breaker | Patrón | Adaptador RNDC | Contener fallas; prueba half-open solo segura. | Calibrar parámetros. |
| P2 | Queue-Based Load Leveling | Patrón | Trabajos/worker | Absorber ráfagas y asignar cupos por clase. | Consistencia eventual y atraso. |

Los IDs son locales al escenario. Consultar [escenarios](../03_Escenarios_de_Atributos_de_Calidad/03_Escenarios_de_Atributos_de_Calidad.md) y [validaciones](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
