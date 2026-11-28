# ADR-001 · Monolito modular con procesador separado

## Estado
Propuesto para el diseño objetivo académico (28 de noviembre de 2026). El replanteamiento general fue aprobado por el negocio en la conversación; la implementación, revisión del equipo y validación de controles quedan pendientes. No equivale a aceptación de riesgos ni autorización productiva.

## Contexto
D-03, D-05, RT-05; I1/I5. El ingreso no debe bloquearse por trámites oficiales o extracción.

## Decisión
Adoptar aplicación modular para dominio y consola, y un ejecutable de fondo independiente que comparte contratos/librerías cuando convenga. Comparar aplicación síncrona (simple pero bloqueante), modular con trabajos BD (alternativa válida) y microservicios (exceso de operación inicial). Elegir modular con worker; broker condicionado a capacidad y costo.

## Consecuencias
Menos despliegues que microservicios, límites de dominio y aislamiento de carga. Se sacrifican consistencia inmediata y parte de simplicidad; API y worker requieren versiones compatibles y límites de concurrencia.

## Cumplimiento
VAL-01/08/09: ingreso no llama al RNDC; pruebas de dependencias de módulos, carga y despliegue; medir costo y saturación. Revisar si equipos o volumen requieren escalado independiente.

## Notas
I1/I5, R-04/05/09; los módulos no son servicios. Ver 5.3 y C2. Consultar [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

**Refinamiento:** la selección de broker no es irrevocable. Si tabla BD cumple criterios y reduce costo/complejidad, adoptarla en el MVP. Separar cupos por tipo de trabajo sin dividir dominios en servicios (ADR-009, VAL-08/12).
