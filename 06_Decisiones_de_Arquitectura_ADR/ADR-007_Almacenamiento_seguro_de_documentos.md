# ADR-007 · Almacenamiento seguro y ciclo de vida documental

## Estado
Propuesto para el diseño objetivo académico (28 de noviembre de 2026). El replanteamiento general fue aprobado por el negocio en la conversación; la implementación, revisión del equipo y validación de controles quedan pendientes. No equivale a aceptación de riesgos ni autorización productiva.

## Contexto
D-02/D-04; RF-05/15/18; RT-03. Manejo de identificaciones, facturas, manifiestos y evidencias.

## Decisión
Almacenar objetos privados cifrados con metadatos y referencia en BD, hash para integridad, validación de archivos, cuarentena y acceso autorizado temporal; auditar acceso y definir conservación/supresión con cumplimiento. Comparar binarios en BD (simplicidad inicial, mayor volumen/backup) y objetos privados (elegido por aislamiento documental y tamaño variable). Nunca usar enlaces públicos permanentes ni adjuntar documentos/secretos a la cola.

## Consecuencias
Aísla almacenamiento y limita exposición; complica coordinación entre BD/objetos, limpieza de huérfanos y restauración. Hash no demuestra autoría; bitácora no garantiza no repudio.

## Cumplimiento
VAL-03/04/07: comprobar acceso ajeno bloqueado, archivos hostiles aislados, integridad y restauración, retención aprobada y ausencia de datos sensibles en logs.

## Notas
R-04/07/11. El cifrado por sí solo no acredita cumplimiento integral de Ley 1581. Consultar [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

**Refinamiento:** verificar consistencia entre BD y objetos tras restauración; confirmar objetos antes de estado documental, conservar referencias y proteger evidencias. Ver ADR-008 y VAL-04/13/15.
