# ADR-003 · Adaptador RNDC con control de fallas y ritmo

## Estado
Decisión del diseño objetivo académico. Su verificación corresponde a la implementación y no autoriza por sí sola la puesta en servicio.

## Contexto
D-03/D-05; RT-01/04/07, EC-01/02. Contrato y permisos externos condicionan ejecución.

## Decisión
Aislar contrato en adaptador con simulador por defecto, timeouts, Circuit Breaker, límites y espera creciente para operaciones seguras. Comparar integración directa y adaptador sin circuito. No reintentar creaciones inciertas ni usar creaciones como sondas; reservar capacidad para consultas permitidas y conciliación.

## Consecuencias
Reduce propagación y costo de cambios; parámetros sensibles pueden aumentar espera o abrir circuito por falsos positivos. Reanudar con verificación autorizada si no hay sonda segura.

## Cumplimiento
VAL-01/02/06/15: simular caída, recuperación, respuesta tardía y cambio de contrato; cero llamadas reales en pruebas. Activación condicionada a habilitación, contrato y recuperación conciliada.

## Notas
R-01/02/06/10; no garantiza disponibilidad externa ni presume protocolo RNDC. Ver [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
