# Integridad de los datos · EC-02

**Driver:** D-01. Las tácticas se seleccionan por su efecto en el escenario y no por cantidad de patrones. Ver [escenarios](../03_Escenarios_de_Atributos_de_Calidad/03_Escenarios_de_Atributos_de_Calidad.md).

![Tácticas y patrones EC-02](diagramas/T_EC-02_Integridad_de_los_Datos.svg)

| ID local | Concepto | Tipo/categoría | Dónde | Mecanismo / justificación | Trade-off |
|---|---|---|---|---|---|
| T1 | Identificador interno y unicidad | Mecanismo | BD y API | Deduplicar eventos y trabajos dentro de VIVO; no implica idempotencia RNDC. | Índices y retención de claves. |
| T2 | Transacciones | Prevenir | BD | Cambios de estado, versión, evidencia y outbox atómicos; control de versión. | Contención y diseño de límites. |
| T3 | Sanity checking y secuencia/versiones | Detectar | Orquestador | Permite únicamente transiciones válidas; rechaza escritura desactualizada. | Mayor lógica y pruebas. |
| T4 | Conciliar antes de recrear | Mecanismo | Conciliador | No crear de nuevo si existe incertidumbre; consultar y escalar con evidencia. | Más espera y carga operativa. |
| T5 | Bitácora de solo agregado | Mecanismo | BD | Conserva historial protegido de estados, actor, correlación y evidencia. | Retención, controles y almacenamiento. |
| P1 | Receptor/consumidor idempotente | Patrón | API y worker | Llave única por evento/operación; reserva atómica y no reejecutar estado incierto. | Persistencia de deduplicación. |
| P2 | Transactional Outbox | Patrón | BD/relay | Guarda datos y trabajo juntos; publicación posterior con confirmación. | Entrega al menos una vez, requiere consumidor idempotente. |
| P3 | Scheduler Agent Supervisor | Patrón candidato simplificado | Conciliador | Supervisor revisa estados intermedios y vencidos; consulta o deriva a operador. | Complejidad; un proceso periódico basta al inicio. |

Los IDs de esta tabla son locales al escenario (p. ej., EC-02/T1). La disponibilidad depende de toda la cadena interna; la idempotencia externa y condiciones de consulta dependen del contrato RNDC. Validar con el plan del punto 8, no declarar garantías antes de probar.
