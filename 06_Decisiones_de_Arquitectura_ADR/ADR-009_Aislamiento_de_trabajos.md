# ADR-009 | Aislamiento y prioridad de trabajos de fondo

## Estado
Decisión del diseño objetivo académico. Su verificación corresponde a la implementación.

## Contexto
D-03/D-05, EC-03, R-16/17. Un worker que procesa documentos, expediciones y avisos puede saturarse por archivos y dejar sin capacidad trabajos críticos.

## Decisión
Organizar clases lógicas de descarga, extracción, trámite, conciliación y notificación; controlar cupos y antigüedad por clase, reservar capacidad para trámite/conciliación, priorizar descargas que expiran y evitar inanición. Mantener un ejecutable modular inicialmente. Comparar FIFO única (simple pero susceptible a bloqueo), clases con cuotas (elegida) y servicios independientes (no justificados aún). Implementar el mismo contrato en broker o tabla BD.

## Consecuencias
Reduce interferencia y mejora diagnóstico; agrega planificación, métricas y calibración. Cuotas rígidas pueden desperdiciar capacidad o retrasar trabajos; revisar con medición y límites RNDC.

## Cumplimiento
VAL-08/12/14: carga mixta, extractor lento y referencias temporales; comparar p95 de recepción, tiempos por clase, antigüedad, recursos y costo. No perder eventos aceptados. Acordar metas de cada clase antes de validar producción.

## Notas
Complementa ADR-001/002/003/006. Ver [controles](../05_Diseno_de_Arquitectura_ADD/5.6_Controles_de_Arquitectura.md). Escalar procesos por clase si hay evidencia; no introducir microservicios de forma automática.

---
[Volver al índice general](../README.md)
