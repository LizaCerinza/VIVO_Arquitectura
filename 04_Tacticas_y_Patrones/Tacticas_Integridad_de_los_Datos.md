# Integridad de los Datos · EC-01

**Driver:** D-01 · **Escenario:** [EC-01](../03_Escenarios_de_Atributos_de_Calidad/EC-01_Integridad_de_los_Datos.md). Integridad entendida como consistencia del estado.

**Fuentes:** la integridad de los datos no tiene una sesión propia en clase. Por eso se usan las tácticas de clase para **prevenir, detectar y recuperarse de fallas** (Bass, *QA-Availability*), junto con la auditoría de *QA-Security*, y patrones de la literatura de integración: Hohpe & Woolf (2003), Richardson (2018) y Microsoft *Cloud Design Patterns*.

![Tácticas EC-01](diagramas/T_EC-01_Integridad_de_los_Datos.svg)

[Ampliar diagrama](diagramas/T_EC-01_Integridad_de_los_Datos.svg)

| ID | Táctica / patrón | Categoría | Fuente | Dónde se aplica | Atiende (respuesta → medida) | Trade-off |
| --- | --- | --- | --- | --- | --- | --- |
| T1 | Transacciones | Prevenir | Clase (Bass) | Base de datos | Estado, intento y evidencia se guardan juntos → 0 «Emitida» sin evidencia | Contención en la base de datos. |
| T2 | Sanity checking (máquina de estados) | Detectar | Clase (Bass) | Orquestador | Marca el intento como incierto; solo admite transiciones válidas → 0 «Emitida» sin evidencia | Más lógica y pruebas. |
| T3 | Timestamp (secuencia y versiones) | Detectar | Clase (Bass) | Orquestador | Rechaza respuestas tardías o escrituras desactualizadas → 0 estados falsos | Control de versiones en cada escritura. |
| T4 | Resincronización de estados (conciliar antes de recrear) | Recuperar | Clase (Bass) | Conciliador | Verifica el resultado con el RNDC antes de repetir → 0 duplicados | Espera y, a veces, revisión humana. |
| T5 | Auditoría (bitácora de solo agregado) | Recuperar | Clase (Bass, seguridad) | Base de datos | Registra la evidencia de cada intento → 100 % de intentos auditados | Retención y almacenamiento. |
| P1 | Idempotent Receiver (llave de idempotencia) | Patrón | Literatura (Hohpe & Woolf) | API y procesador de fondo | No crea otra expedición de la misma operación → 0 duplicados | Guardar y limpiar las claves procesadas. |
| P2 | Tabla de trabajos transaccional (variante del Transactional Outbox sin broker, ADR-002) | Patrón | Literatura (Richardson) | Base de datos | La solicitud y su trabajo se guardan en una transacción y el procesador de fondo los toma de la misma tabla → ningún intento queda sin registrar | Consulta periódica de la BD; entrega al menos una vez: requiere P1. |
| P3 | Scheduler Agent Supervisor (simplificado) | Patrón | Literatura (Microsoft) | Conciliador | Revisa estados vencidos y los deriva a revisión → asignación ≤ 30 min | Un proceso más que operar. |

Los IDs son locales al escenario. Consultar [escenarios](../03_Escenarios_de_Atributos_de_Calidad/03_Escenarios_de_Atributos_de_Calidad.md) y [validaciones](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
