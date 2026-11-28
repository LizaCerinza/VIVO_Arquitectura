# Integridad de los Datos · EC-02

**Driver:** D-01. Las tácticas se seleccionan por su efecto sobre el escenario.

![Tácticas EC-02](diagramas/T_EC-02_Integridad_de_los_Datos.svg)

[Ampliar diagrama](diagramas/T_EC-02_Integridad_de_los_Datos.svg)

| ID local | Concepto | Tipo / categoría | Dónde | Mecanismo | Trade-off |
| --- | --- | --- | --- | --- | --- |
| T1 | Identidad estable y unicidad | Mecanismo | BD/API | Deduplicar eventos y etapas; revisar solicitudes de una misma operación. | Índices, reglas de identidad y retención. |
| T2 | Transacciones | Prevención | BD | Estado, versión, evidencia y trabajo atómicos; reserva por etapa. | Contención. |
| T3 | Sanity checking y secuencia/versiones | Detección | Orquestador | Transiciones válidas, rechazar escritura desactualizada. | Mayor lógica y pruebas. |
| T4 | Conciliación antes de recrear | Mecanismo | Conciliador | Consulta segura y escalamiento con evidencia; incluye restauración. | Espera y revisión humana. |
| T5 | Bitácora de solo agregado | Mecanismo | BD | Registrar actor, versión, intento, correlación y evidencia. | Retención y almacenamiento. |
| P1 | Idempotent Receiver | Patrón | API/worker | Unicidad local y reserva atómica; no repetir estado incierto. | Persistencia de claves. |
| P2 | Transactional Outbox | Patrón | BD/relay | Guardar datos y trabajo juntos; publicación confirmada. | Entrega al menos una vez. |
| P3 | Scheduler Agent Supervisor (simplificado) | Patrón candidato | Conciliador | Proceso periódico revisa estados vencidos y deriva excepciones. | Complejidad; evitar otro servicio inicial. |

Los IDs son locales al escenario. Consultar [escenarios](../03_Escenarios_de_Atributos_de_Calidad/03_Escenarios_de_Atributos_de_Calidad.md) y [validaciones](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
