# ADR-003 · Adaptador RNDC con control de fallas y ritmo

## Estado
Propuesto para el diseño objetivo académico (28 de noviembre de 2026). El replanteamiento general fue aprobado por el negocio en la conversación; la implementación, revisión del equipo y validación de controles quedan pendientes. No equivale a aceptación de riesgos ni autorización productiva.

## Contexto
D-03/D-05; RT-01/04/07; EC-01/02. Contrato externo y estado de habilitación pendientes.

## Decisión
Aislar contratos en adaptador, con simulador por defecto, tiempos límite, Circuit Breaker, límites de concurrencia y espera creciente para operaciones seguras. Comparar integración directa (acopla fallas), adaptador sin circuito (menos lógica, no contiene fallas repetidas) y adaptador con control (elegido). No realizar sondas con creaciones ni reintentar resultados inciertos.

## Consecuencias
Reduce propagación y cambios de contrato; suma lógica y parámetros sensibles, puede aumentar espera o abrir circuito por falsos positivos. Si no existe consulta de salud permitida, reanudar mediante verificación autorizada.

## Cumplimiento
VAL-01/02/06: simular caída, recuperación, respuesta tardía y contrato; verificar ausencia de llamadas reales en pruebas. Validar habilitación, permisos y condiciones RNDC antes de activar.

## Notas
R-01/02/06/10. No se asegura disponibilidad de RNDC ni se asume un protocolo oficial específico. Consultar [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

**Refinamiento:** circuitos, límites y sondas se configuran por operación segura; reservar capacidad de conciliación sin asumir que RNDC permite consultar durante una falla. Activación tras restauración condicionada a ADR-008. No usar creaciones como sondas.
