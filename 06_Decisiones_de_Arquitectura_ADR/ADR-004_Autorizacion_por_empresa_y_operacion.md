# ADR-004 · Autorización por persona, vehículo y operación

## Estado
Decisión del diseño objetivo académico. Su verificación corresponde a la implementación y no autoriza por sí sola la puesta en servicio.

## Contexto
D-02/D-04, EC-03, RF-01–03/08/10/18. Una transportadora con múltiples personas y operaciones autorizadas.

## Decisión
Autorizar actor, recurso, acción, vínculo, versión y vigencia tanto en API como antes de cada acción del worker. Identidad verificada, mínimo privilegio, MFA consola, filtros obligatorios en repositorios y denegación por defecto. Compartir biblioteca de reglas versionadas. Alta, cambio de número, recuperación independiente, reautenticación sensible y revocación. Descartar solo rol general o filtro UI.

## Consecuencias
Reduce acceso cruzado y ejecución revocada; añade consultas, soporte y casos de prueba. Administrador no tiene permiso automático de expedir. Si una llamada pudo salir, conciliar, no deshacer por revocación local.

## Cumplimiento
VAL-03/07/09: matriz negativa de permisos, revocación entre encolado y ejecución, cuentas comprometidas, cambios de versión; 0 fugas y llamadas no autorizadas.

## Notas
R-01/03/07/18/19; ver controles 5.6. Ver [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
