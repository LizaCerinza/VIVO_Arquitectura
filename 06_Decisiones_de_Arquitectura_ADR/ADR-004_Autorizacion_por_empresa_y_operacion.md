# ADR-004 · Autorización por persona, vehículo y operación

## Estado
Propuesto para el diseño objetivo académico (28 de noviembre de 2026). El replanteamiento general fue aprobado por el negocio en la conversación; la implementación, revisión del equipo y validación de controles quedan pendientes. No equivale a aceptación de riesgos ni autorización productiva.

## Contexto
D-02/D-04; EC-03, RF-01–03/08/10/18; VIVO es una sola transportadora y no múltiples clientes empresariales.

## Decisión
Autorizar por actor, recurso, operación, vínculo y vigencia tanto en API como antes de cada acción del worker. Usar identidad verificada, mínimo privilegio, roles separados, consola con MFA y filtro obligatorio en repositorios; reglas aprobadas, denegación por defecto y registro de decisión. Comparar rol general (no controla recurso) y solo filtro en UI (insuficiente) con autorización contextual elegida.

## Consecuencias
Reduce acceso cruzado y ejecución después de revocación; añade validaciones, latencia, soporte y casos de prueba. Los administradores no reciben permiso automático para expedir.

## Cumplimiento
VAL-03/07: matriz de permisos; negar lectura/descarga/trámite de recurso ajeno y revocación entre encolado y ejecución; auditoría sin fuga de información; 0 llamadas oficiales negativas.

## Notas
Se mantiene el nombre histórico del archivo por compatibilidad; el contenido reemplaza el modelo anterior. R-01/03/07. Consultar [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

**Refinamiento:** API y worker usan una librería compartida de reglas versionadas, con datos vigentes. Definir alta verificada, recuperación/cambio de número, revocación y reautenticación según riesgo; si ya pudo salir una llamada, conciliar y gestionar por procedimiento oficial. Ver [controles](../05_Diseno_de_Arquitectura_ADD/5.6_Controles_de_Arquitectura.md) y VAL-03/07.
