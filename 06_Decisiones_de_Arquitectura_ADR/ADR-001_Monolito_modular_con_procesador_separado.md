# ADR-001 · Monolito modular con procesador separado

## Estado
Decisión del diseño objetivo académico. Su verificación corresponde a la implementación y no autoriza por sí sola la puesta en servicio.

## Contexto
D-03/D-05, RT-05; I1/I5. El ingreso no debe bloquearse por extracción o trámite oficial.

## Decisión
Adoptar aplicación modular para dominio y consola y un ejecutable de fondo independiente que comparte contratos y biblioteca de reglas. Comparar síncrono (bloqueante), modular con tabla BD o broker, y microservicios (operación excesiva). El transporte de trabajo es intercambiable según VAL-08/12.

## Consecuencias
Menos despliegues, límites de dominio y aislamiento de carga; consistencia eventual y compatibilidad entre API/worker. Cupos por clase sin dividir dominios en servicios.

## Cumplimiento
VAL-01/08/09/12: recepción independiente; dependencias de módulos, carga, costo y versiones compatibles. Revisar si la escala o los equipos requieren despliegues adicionales.

## Notas
I1/I5; R-04/05/09/16. Los módulos no son servicios. Ver [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
