# ADR-005 · Identidad de operación, estados verificables y conciliación

## Estado
Decisión del diseño objetivo académico. Su verificación corresponde a la implementación y no autoriza por sí sola la puesta en servicio.

## Contexto
D-01/D-04, EC-01. Timeout no prueba rechazo; UUID local no prueba idempotencia RNDC.

## Decisión
Identidad de operación real y etapa/ocurrencia legítima estable, independiente de versiones. Detectar solicitudes equivalentes y revisar ambigüedad. Unicidad y reserva atómica, intento antes de llamada y estado/evidencia juntos. Bloquear recreación incierta; consulta validada o revisión sin reenvío. Comparar reenvío automático, nunca reintentar y conciliación controlada. Repetir solo con no ejecución verificable o idempotencia externa probada y permiso vigente.

## Consecuencias
Previene duplicados locales y reduce riesgo externo a cambio de tiempo de resolución y carga operativa. Cada remesa/etapa conserva su resultado; no recrear etapas confirmadas.

## Cumplimiento
VAL-02/05/06/11/15: respuesta perdida, concurrencia, caída del worker, solicitudes distintas del mismo viaje, restauración; 0 estados oficiales sin evidencia.

## Notas
R-02/08/10/15; una consulta negativa no basta; ADR-008 para restauración. Ver [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
