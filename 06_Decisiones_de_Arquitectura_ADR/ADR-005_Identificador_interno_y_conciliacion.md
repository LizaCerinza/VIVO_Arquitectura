# ADR-005 · Identificador interno, estados verificables y conciliación

## Estado
Propuesto para el diseño objetivo académico (28 de noviembre de 2026). El replanteamiento general fue aprobado por el negocio en la conversación; la implementación, revisión del equipo y validación de controles quedan pendientes. No equivale a aceptación de riesgos ni autorización productiva.

## Contexto
D-01/D-04; EC-02. Un timeout no demuestra rechazo; el identificador local no prueba idempotencia RNDC.

## Decisión
Definir identidad estable de operación de transporte y de etapa/ocurrencia legítima, independiente de la versión de datos; unicidad y reserva atómica; registrar intento antes de llamada, evidencia y cambios de estado juntos. Ante resultado incierto, bloquear recreación y consultar con contrato validado; si no es concluyente, revisar manualmente sin repetir. Comparar reenvío automático (riesgo de duplicado), no reintentar nunca (puede dejar trabajo sin resolver) y conciliación controlada elegida. Solo repetir creación con no ejecución verificable o idempotencia externa probada.

## Consecuencias
Previene duplicados locales y reduce riesgo externo; sacrifica tiempo de resolución y requiere operador y contrato de consulta. Registrar cada remesa/etapa separada y no recrear etapas confirmadas.

## Cumplimiento
VAL-02/05/06: respuesta perdida tras creación, concurrencia, caída del worker y evidencia tardía; 0 estados oficiales sin evidencia; pruebas de contrato y conciliación.

## Notas
R-02/08/10. Ver máquina de estados 5.5. Un resultado negativo de consulta no basta sin semántica probada. Consultar [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

**Refinamiento (VAL-11/15):** detectar solicitudes diferentes referidas a una misma operación; revisar ambigúedad sin crear. Las versiones e intentos se almacenan por separado. Tras restauración, aplicar ADR-008 antes de reactivar creaciones.
