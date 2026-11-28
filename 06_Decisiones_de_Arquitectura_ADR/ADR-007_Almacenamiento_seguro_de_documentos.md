# ADR-007 · Almacenamiento seguro y ciclo de vida documental

## Estado
Decisión del diseño objetivo académico. Su verificación corresponde a la implementación y no autoriza por sí sola la puesta en servicio.

## Contexto
D-02/D-04, RF-05/15/18, RT-03. Identificaciones, facturas, manifiestos y evidencias sensibles.

## Decisión
Objetos privados cifrados, metadatos y referencia en BD, hash de integridad, validación, cuarentena, acceso temporal autorizado, auditoría y retención/supresión acordadas. Comparar binarios en BD vs objetos privados. Nunca enlaces públicos permanentes ni documentos/secretos en trabajos. Verificar consistencia BD/objetos al restaurar.

## Consecuencias
Aísla almacenamiento y limita exposición; coordinación de referencias, limpieza de huérfanos y recuperación. Hash no prueba autoría y bitácora no prueba no repudio.

## Cumplimiento
VAL-03/04/07/13/15: acceso ajeno bloqueado, archivos hostiles aislados, integridad y recuperación, política de retención y logs sin datos sensibles.

## Notas
R-04/07/11; cifrado no acredita por sí solo Ley 1581. Ver [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
