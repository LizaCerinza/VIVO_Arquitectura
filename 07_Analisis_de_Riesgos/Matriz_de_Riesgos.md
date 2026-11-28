# Matriz de evaluación de riesgos

**Criterio propuesto:** P1 improbable con mecanismo y evidencia; P2 plausible o sin evidencia de control; P3 incertidumbre significativa o condición pendiente crítica. I1 impacto localizado reversible; I2 degradación operativa/costo recuperable; I3 pérdida significativa, operación oficial errada, privacidad o incumplimiento. Asignaciones cualitativas para discutir, no frecuencias medidas.

| Impacto / Probabilidad | 1 Baja | 2 Media | 3 Alta |
|---|---|---|---|
| 3 Alto | 3 Medio | 6 Alto | 9 Alto |
| 2 Medio | 2 Bajo | 4 Medio | 6 Alto |
| 1 Bajo | 1 Bajo | 2 Bajo | 3 Medio |

| ID | Riesgo | Componentes | Driver/escenario | P | I | P×I | Nivel | Razón |
|---|---|---|---|---:|---:|---:|---|---|
| R-01 | Habilitación/operación no autorizada | API, validación, worker | D-02; EC-03 | 3 | 3 | 9 | Alto | Habilitación aún no obtenida; un trámite real sería improcedente. |
| R-02 | Resultado RNDC incierto y duplicación | Worker, adaptador, BD | D-01; EC-02 | 3 | 3 | 9 | Alto | Contrato e idempotencia externa aún no validados; impacto oficial alto. |
| R-03 | Suplantación, vínculo revocado u operación ajena | Identidad, validación, worker | D-02; EC-03 | 2 | 3 | 6 | Alto | El canal y documentos aportados no prueban autoridad suficiente. |
| R-04 | Pérdida o indisponibilidad de BD/documentos | BD, almacén, API | D-03/D-01; EC-01 | 2 | 3 | 6 | Alto | Persistencia crítica; diseño sin infraestructura ni recuperación probada. |
| R-05 | Interrupción de WhatsApp o RNDC y acumulación | Gateway, worker, cola | D-03; EC-01 | 2 | 3 | 6 | Alto | Dependencias fuera de control; no hay histórico propio. |
| R-06 | Exposición de credenciales RNDC | Adaptador, secretos | D-02; EC-03 | 2 | 3 | 6 | Alto | Integración privilegiada con consecuencias oficiales. |
| R-07 | Exposición de datos personales o archivo hostil | Gateway, almacén, extracción | D-02; EC-03 | 2 | 3 | 6 | Alto | Identificaciones y documentos de terceros; entradas no confiables. |
| R-08 | Trabajo duplicado, concurrente o fuera de orden | Outbox, cola, worker, BD | D-01; EC-02 | 2 | 3 | 6 | Alto | Entrega al menos una vez y múltiples ejecutores. |
| R-09 | Complejidad o costo desproporcionado | API, worker, broker, extracción | D-03/D-05 | 2 | 2 | 4 | Medio | Equipo y demanda no medidos; cola y OCR agregan costo. |
| R-10 | Cambio de reglas o contrato RNDC | Adaptador, validación | D-05/D-01 | 2 | 3 | 6 | Alto | Contratos/reglas externos cambian; versiones reales pendientes. |
| R-11 | Extracción errónea o documento falso | Documentos, extractor, validación | D-01/D-02 | 2 | 3 | 6 | Alto | OCR/IA no garantiza autenticidad ni exactitud. |
| R-12 | Cobro contrario a restricciones de transporte | Modelo comercial, reglas | RT-06; D-02 | 2 | 3 | 6 | Alto | Suscripción prevista sin revisión jurídica; impacto legal. |
| R-13 | Incumplimiento de novedades/cumplidos/cierre | Consola, worker, BD | D-04; RF-17 | 2 | 3 | 6 | Alto | La expedición no agota las obligaciones de la transportadora. |
| R-14 | Despliegue incompatible o restauración con estado antiguo | API, worker, BD | D-01/D-03 | 2 | 3 | 6 | Alto | Dos ejecutables y migraciones pueden descoordinarse; rollback no revierte RNDC. |
| R-15 | Solicitudes distintas de una misma operación | Solicitudes, BD, worker | D-01; EC-02 | 2 | 3 | 6 | Alto | Identificador técnico no acredita identidad de negocio. |
| R-16 | Saturación de extracción y bloqueo de trabajos | Worker, cola/BD | D-03; EC-07 | 2 | 3 | 6 | Alto | Tipos de trabajo compiten por recursos; carga sin medir. |
| R-17 | Expiración de medios antes de descargarlos | Worker, WhatsApp | D-03/D-01; EC-01/07 | 2 | 3 | 6 | Alto | Referencias temporales y acumulación; contrato por validar. |
| R-18 | Divergencia de reglas API/worker | Validación, orquestador | D-02/D-04; EC-03/05 | 2 | 3 | 6 | Alto | Dos ejecutables pueden evaluar versiones distintas. |
| R-19 | Cuenta WhatsApp verificada comprometida | Identidad, permisos, canal | D-02; EC-03 | 2 | 3 | 6 | Alto | Alta previa no garantiza control actual de identidad. |

Ver [plan de mitigación](Plan_de_Mitigacion.md). Prioridad de salida: R-01/02/03/06/07/11/12/13 no pueden aceptarse por simple conveniencia técnica. Validar P/I con responsables antes de aprobar la matriz.

**Revisión:** 19 riesgos (18 altos, 1 medio), con valores cualitativos propuestos. Se conserva R-14 para restauración antigua; R-15 a R-19 son exposiciones adicionales, no incidentes observados. R-01 es una condición de salida: la habilitación pendiente no es un evento probabilístico en sí mismo. La valoración se refiere al riesgo de intentar operar sin ella.
