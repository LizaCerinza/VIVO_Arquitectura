# Matriz de evaluación de riesgos

**Probabilidad:** 1 improbable con mecanismo y evidencia, 2 plausible o sin evidencia de control, 3 incertidumbre significativa o condición crítica. **Impacto:** 1 localizado y reversible, 2 degradación/costo recuperable, 3 pérdida significativa, efecto oficial, privacidad o incumplimiento. P×I clasifica exposición inicial, no una frecuencia medida.

| Impacto / Probabilidad | 1 Baja | 2 Media | 3 Alta |
| --- | --- | --- | --- |
| 3 Alto | 3 Medio | 6 Alto | 9 Alto |
| 2 Medio | 2 Bajo | 4 Medio | 6 Alto |
| 1 Bajo | 1 Bajo | 2 Bajo | 3 Medio |

![Mapa de riesgos](diagramas/Mapa_de_Riesgos.svg)

[Ampliar diagrama](diagramas/Mapa_de_Riesgos.svg)

| ID | Riesgo | Componentes | Driver/escenario | P | I | P×I | Nivel | Razón |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| R-01 | Habilitación / operación no autorizada | API, validación, procesador de fondo | D-02; EC-02 | 3 | 3 | 9 | Alto | No se puede operar antes de habilitación. |
| R-02 | Resultado RNDC incierto y duplicación | Procesador de fondo, adaptador, BD | D-01; EC-01 | 3 | 3 | 9 | Alto | Contrato e idempotencia externa requieren evidencia. |
| R-03 | Suplantación, vínculo revocado u operación ajena | Identidad, validación, procesador de fondo | D-02; EC-02 | 2 | 3 | 6 | Alto | Canal y soportes no prueban autoridad. |
| R-04 | Pérdida o indisponibilidad de BD/documentos | BD, objetos, API | D-03/D-01; EC-03 | 2 | 3 | 6 | Alto | Persistencia crítica y restauración coordinada. |
| R-05 | Interrupción WhatsApp/RNDC y acumulación | Gateway, procesador de fondo, trabajos | D-03; EC-03 | 2 | 3 | 6 | Alto | Dependencias externas y carga variable. |
| R-06 | Exposición de credenciales RNDC | Adaptador, secretos | D-02; EC-02 | 2 | 3 | 6 | Alto | Integración privilegiada con efectos oficiales. |
| R-07 | Exposición de datos personales o archivo hostil | Gateway, objetos, extracción | D-02; EC-02 | 2 | 3 | 6 | Alto | Entradas no confiables y documentos sensibles. |
| R-08 | Trabajo duplicado, concurrente o fuera de orden | Tabla de trabajos, procesador de fondo, BD | D-01; EC-01 | 2 | 3 | 6 | Alto | Entrega al menos una vez y múltiples ejecutores. |
| R-09 | Complejidad o costo desproporcionado | API, procesador de fondo, servicios de AWS, extracción | D-03/D-05; EC-03 | 2 | 2 | 4 | Medio | Equipo y demanda son supuestos. |
| R-10 | Cambio de reglas o contrato RNDC | Adaptador, validación | D-05/D-01; EC-01 | 2 | 3 | 6 | Alto | Contratos y reglas cambian. |
| R-11 | Extracción errónea o documento falso | Documentos, extractor, validación | D-01/D-02; EC-02 | 2 | 3 | 6 | Alto | OCR/IA no garantiza autenticidad. |
| R-12 | Cobro contrario a restricciones de transporte | Modelo comercial, reglas | RT-06; D-02 | 2 | 3 | 6 | Alto | Servicios adicionales requieren revisión jurídica. |
| R-13 | Incumplimiento de novedades/cumplidos/cierre | Consola, procesador de fondo, BD | D-04; EC-01 | 2 | 3 | 6 | Alto | Expedición no agota obligaciones. |
| R-14 | Despliegue incompatible o restauración antigua | API, procesador de fondo, BD | D-01/D-03; EC-01 | 2 | 3 | 6 | Alto | Migración o rollback no revierten RNDC. |
| R-15 | Solicitudes distintas de una misma operación | Solicitudes, BD, procesador de fondo | D-01; EC-01 | 2 | 3 | 6 | Alto | UUID técnico no prueba identidad de negocio. |
| R-16 | Saturación de extracción y bloqueo de trabajos | Procesador de fondo, trabajos | D-03; EC-03 | 2 | 3 | 6 | Alto | Tipos compiten por recursos. |
| R-17 | Expiración de medios antes de descargarlos | Procesador de fondo, WhatsApp | D-03/D-01; EC-03 | 2 | 3 | 6 | Alto | Referencias temporales y acumulación. |
| R-18 | Divergencia de reglas API/procesador de fondo | Validación, orquestador | D-02/D-04; EC-02 | 2 | 3 | 6 | Alto | Dos ejecutables pueden evaluar versiones distintas. |
| R-19 | Cuenta WhatsApp verificada comprometida | Identidad, permisos, canal | D-02; EC-02 | 2 | 3 | 6 | Alto | Alta previa no garantiza control actual. |

Ver [plan de mitigación](Plan_de_Mitigacion.md). R-01/02/03/06/07/11/12/13 requieren tratamiento y evidencia antes de salida; no se aceptan por conveniencia técnica.

---
[Volver al índice general](../README.md)
