# ADR-008 | Recuperación con conciliación previa al trámite

## Estado
Decisión del diseño objetivo académico. Su verificación corresponde a la implementación.

## Contexto
D-01/D-03, EC-04, R-04/14. El RNDC puede conservar operaciones oficiales que no figuran en una copia restaurada de VIVO. Recuperar infraestructura no equivale a recuperar consistencia externa.

## Decisión
Separar la reanudación de recepción de la reactivación de creaciones oficiales. Tras restaurar BD/objetos, bloquear creaciones, delimitar ventana afectada, reconstruir y conciliar con fuentes autorizadas, verificar habilitación y permisos y requerir aprobación de operación/cumplimiento. Comparar reanudar todo (riesgo de duplicidad), detener todo indefinidamente (afecta disponibilidad) y recuperación por fases (elegida). Si no se puede acotar incertidumbre, mantener bloqueo global.

## Consecuencias
Reduce riesgo de duplicidad posterior a restauración y separa recuperación interna de oficial. Aumenta tiempo de reanudación, esfuerzo de conciliación y dependencia de evidencia externa. No garantiza RPO cero ni resolución sin contrato RNDC.

## Cumplimiento
VAL-04/09/15: restaurar copia anterior a operación externa, comprobar cero recreaciones de casos inciertos, evidencias y bloqueo hasta aprobación. Medir RTO de recepción y de reactivación, RPO de datos; umbrales por acordar.

## Notas
Complementa ADR-002/005/007. Ver [controles](../05_Diseno_de_Arquitectura_ADD/5.6_Controles_de_Arquitectura.md). Revisión obligatoria cuando se valide contrato y procedimiento oficial.

---
[Volver al índice general](../README.md)
