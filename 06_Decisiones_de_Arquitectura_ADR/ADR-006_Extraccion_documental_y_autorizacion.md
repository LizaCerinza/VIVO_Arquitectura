# ADR-006 · Separar extracción documental y autorización

## Estado
Decisión del diseño objetivo académico. Su verificación corresponde a la implementación y no autoriza por sí sola la puesta en servicio.

## Contexto
D-01/D-02, RF-05–10. Los documentos y datos extraídos pueden ser incorrectos o maliciosos.

## Decisión
Extraer candidatos con referencia a campo y versión; aplicar reglas deterministas, confirmación del solicitante y revisión humana. Comparar captura manual (línea base), OCR/IA asistida (selección condicionada a exactitud y privacidad) y agente autónomo (descartado). Limitar concurrencia y datos del proveedor; sin herramientas ni secretos RNDC.

## Consecuencias
Menos digitación potencial, costo/latencia y errores posibles. Revisión ante duda; OCR no certifica autenticidad. Cambios de modelo requieren evaluación.

## Cumplimiento
VAL-07/12/14: documentos sintéticos legibles, incorrectos, hostiles, expiración, medir exactitud y revisión; ningún candidato autoriza por sí solo.

## Notas
R-03/07/09/11/16/17; proveedor autorizado y datos mínimos. Ver [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
