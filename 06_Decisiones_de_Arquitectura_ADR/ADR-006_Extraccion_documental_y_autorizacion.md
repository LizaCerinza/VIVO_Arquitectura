# ADR-006 · Separar extracción documental y autorización

## Estado
Propuesto para el diseño objetivo académico (28 de noviembre de 2026). El replanteamiento general fue aprobado por el negocio en la conversación; la implementación, revisión del equipo y validación de controles quedan pendientes. No equivale a aceptación de riesgos ni autorización productiva.

## Contexto
D-01/D-02; RF-05–10. Datos extraídos de documentos pueden ser erróneos o maliciosos; la empresa mantiene responsabilidad.

## Decisión
Extraer candidatos con referencia a documento/campo y versión del extractor; aplicar reglas deterministas, confirmación del solicitante y revisión de excepciones. Evaluar captura manual (base de comparación), OCR/IA asistida (elegida si satisface privacidad y exactitud) y agente autónomo (descartado: no autoriza ni llama al RNDC). No dar herramientas ni secretos oficiales al extractor.

## Consecuencias
Menos digitación potencial; añade costo, latencia y posibles errores; revisión manual ante duda. El sistema no certifica autenticidad por OCR. Cambios de modelo requieren evaluación.

## Cumplimiento
VAL-07: documentos sintéticos legibles/ilegibles, inconsistentes y entradas adversas; verificar que candidatos no se conviertan en autorizaciones; medir exactitud por campo y tasa de revisión; umbrales por acordar.

## Notas
R-03/07/09/11; selección de proveedor, transferencia de datos y reglas pendientes. Consultar [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

**Refinamiento:** limitar concurrencia de extracción, separar descarga con expiración, no incluir credenciales ni datos innecesarios en el proveedor; VAL-07/12/14. La exactitud no demuestra autenticidad.
