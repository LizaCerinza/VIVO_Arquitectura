# 8. Evaluación de la arquitectura

## 8.1 Propósito y alcance
Determinar si la arquitectura propuesta es adecuada para automatizar solicitudes y trámites de manifiestos de la futura transportadora VIVO sin comprometer integridad, seguridad ni continuidad. Se realiza una revisión documental inspirada en ATAM ligero (SA-20262-Technique-Evaluating, pp. 12-17). El método se aplica al diseño documentado, con priorización técnica de escenarios; no se atribuye votación ni taller a interesados. La validación experimental y la habilitación son condiciones de implementación y producción.

Fuentes internas: [contexto](../01_Contexto_del_Problema/01_Contexto_del_Problema.md), [drivers](../05_Diseno_de_Arquitectura_ADD/5.1_Drivers_de_Arquitectura.md), [C4](../05_Diseno_de_Arquitectura_ADD/5.4_Arquitectura_Refinada_C4/5.4_Arquitectura_Refinada_C4.md), [ADR](../06_Decisiones_de_Arquitectura_ADR/06_Decisiones_de_Arquitectura_ADR.md), [riesgos](../07_Analisis_de_Riesgos/Matriz_de_Riesgos.md) y [trazabilidad](../TRAZABILIDAD.md).

## 8.2 Aplicación de los pasos de ATAM
| Paso | Aplicación al alcance académico |
|---|---|
| 1. Presentar método | Propósito, alcance y criterios definidos en este documento. |
| 2. Presentar drivers de negocio | MN-01 a MN-06 y restricciones RT-01 a RT-07 documentados. |
| 3. Presentar arquitectura | Monolito modular, worker separado, persistencia transaccional, integraciones por adaptadores; C4. |
| 4. Identificar enfoques | ADR-001 a 009, tácticas/patrones y alternativa BD/broker. |
| 5. Construir árbol de utilidad | Priorización técnica propuesta, no votación de interesados. |
| 6. Analizar enfoques | Riesgos, no-riesgos de diseño, puntos sensibles y compromisos en 8.4-8.6. |
| 7. Lluvia y votación | El taller con interesados corresponde a la etapa de preparación del piloto. |
| 8. Reevaluar enfoques | Reevaluar los enfoques con los criterios del plan de validación durante la implementación. |
| 9. Presentar resultados | Resultados de evaluación documental, condiciones de aceptación y tratamientos de riesgo. |

## 8.3 Árbol de utilidad
![Árbol de utilidad](diagramas/Arbol_de_Utilidad.svg)

[Ampliar diagrama](diagramas/Arbol_de_Utilidad.svg)

A = alta, M = media. El par indica impacto de negocio / dificultad arquitectónica estimada, no una métrica medida ni votación. Se conservan cinco drivers; recuperabilidad y desempeño son preocupaciones transversales. Los tres escenarios principales se complementan con cuatro escenarios de evaluación. Ver [escenarios](../03_Escenarios_de_Atributos_de_Calidad/03_Escenarios_de_Atributos_de_Calidad.md).

## 8.4 Evaluación por escenario
| Escenario | Decisiones / enfoque | Juicio documental | Criterio de verificación |
|---|---|---|---|
| EC-01 Disponibilidad | ADR-001/002/003/009, ACK tras persistencia, circuito, cupos | Favorable condicionado a BD, canal, almacenamiento y capacidad. RNDC caído no implica recepción caída. | VAL-01/04/08/12/14 |
| EC-02 Integridad | ADR-005, intento previo, identidad de negocio, conciliación | Favorable en diseño local; depende de semántica externa, duplicados del negocio y recuperación. | VAL-02/05/06/11/15 |
| EC-03 Seguridad | ADR-004/006/007, autorización contextual y regla compartida | Favorable condicionado a alta, revocación, controles de archivos y pruebas negativas. | VAL-03/07/09 |
| EC-04 Recuperabilidad | ADR-008, bloqueo y conciliación de ventana restaurada | Favorable al preservar integridad; RTO/RPO y completitud de evidencias son criterios de implementación. | VAL-04/09/15 |
| EC-05 Trazabilidad | ADR-005/007, historial y evidencias protegidas | Diseño favorable; retención, integridad de auditoría y acceso requieren validación. | VAL-03/13 |
| EC-06 Interoperabilidad | ADR-003/004, adaptadores, contratos y reglas versionadas | Favorable condicionado al contrato RNDC, compatibilidad y pruebas de contrato. | VAL-06/09 |
| EC-07 Desempeño | ADR-001/002/009, aislamiento lógico | Aislamiento definido; comparar tabla BD y broker con carga mixta. | VAL-08/12/14 |

## 8.5 Riesgos y no-riesgos de diseño
Los 19 riesgos están en la matriz; los controles incorporados no reducen la calificación sin evidencia. Temas principales:

| Tema de riesgo | Riesgos | Control y estado |
|---|---|---|
| Integridad externa | R-02/08/10/14/15 | Identidad de negocio, registro previo y conciliación. Condición de operación: contrato y evidencia de validación. |
| Seguridad y operación legal | R-01/03/06/07/11/12/13/18/19 | Habilitación, reglas, verificación, privacidad y revisión. No se acredita cumplimiento. |
| Continuidad y costo | R-04/05/09/16/17 | Restauración, cupos, expiración, alternativas BD/broker. Capacidad y costo sujetos a comparación experimental. |

**No-riesgos en el alcance documental evaluado** (condicionados a que la implementación respete las decisiones): la arquitectura no requiere esperar a RNDC para confirmar un evento persistido; la IA no dispone de permisos para expedir; la falla de notificación no cambia un estado oficial; no se introducen microservicios sin necesidad demostrada. Estos son razonamientos sobre el diseño, no pruebas ni ausencia de otros riesgos.

## 8.6 Sensibilidad y compromisos
| Punto sensible | Qué puede cambiar | Trade-off |
|---|---|---|
| S1 Timeout y circuito RNDC | Disponibilidad, integridad y tiempos de respuesta | Timeout corto libera recursos pero incrementa resultados inciertos; largo ocupa capacidad. |
| S2 Identidad estable de etapa y reserva | Integridad y concurrencia | Mayor control evita duplicados, pero puede demorar operaciones dudosas y requerir revisión. |
| S3 Cupos por clase y paralelismo | Desempeño y disponibilidad | Reserva evita saturación crítica; cuotas rígidas pueden desperdiciar recursos. |
| S4 Vigencia y versión de permisos | Seguridad y desempeño | Revalidar reduce uso de permiso revocado; suma consultas y no puede revertir llamada en vuelo. |
| S5 Frecuencia/consistencia de respaldo | Recuperabilidad, costo y disponibilidad | Mayor redundancia reduce pérdida interna, aumenta costo; conciliar antes de crear demora recuperación oficial. |
| S6 Retención de evidencias | Trazabilidad y privacidad | Mayor historial favorece auditoría, pero aumenta exposición y costo; retener solo lo autorizado. |
| S7 Elección BD/broker | Disponibilidad, mantenibilidad, costo | Tabla BD simplifica operación y transacción; broker aísla carga pero exige relay, deduplicación y operación adicional. |

## 8.7 Comparación de estilos y veredicto
| Criterio | Síncrono simple | Modular + worker | Microservicios |
|---|---|---|---|
| Recepción en falla RNDC | Inadecuado si depende de llamada externa | Adecuado condicionado a persistencia | Posible, con mayor coordinación |
| Integridad y autorización | Transacciones simples; falta desacople | Transacciones locales y fronteras explícitas | Coordinación de datos y fallas distribuidas |
| Operación inicial | Simple | Proporcional al equipo supuesto | Mayor costo y carga operativa |
| Escalado selectivo | Limitado | Worker y clases escalables según evidencia | Alto, con costo y complejidad |

**Conclusión de la evaluación:** conservar monolito modular y worker independiente. Mantener broker como alternativa condicionada; comenzar con tabla de trabajos en BD si cumple criterios. No incorporar CQRS, service mesh, Kubernetes o microfrontends sin drivers que lo justifiquen. Arquitectura adecuada para el objetivo académico: cubre los cinco drivers mediante mecanismos explícitos, riesgos y criterios verificables. La puesta en servicio requiere superar las condiciones de aceptación del diseño.

## 8.8 Condiciones de aceptación del diseño

| Área | Control arquitectónico | Validación |
| --- | --- | --- |
| Identidad de negocio | Identidad estable de operación y etapa; coincidencias ambiguas a revisión. | VAL-11 |
| Recuperación | Bloqueo de creaciones y conciliación de ventana restaurada. | VAL-04/15 |
| Persistencia | Redundancia selectiva, backup cifrado y restauración consistente. | VAL-04/09 |
| Carga | Cupos y prioridad por clase; descarga con expiración. | VAL-08/12/14 |
| Identidad y reglas | Alta verificada, revocación y reglas compartidas versionadas. | VAL-03/07/09 |
| Interoperabilidad | Adaptador y contrato comprobado, simulador y bloqueo productivo por defecto. | VAL-06/10 |
| Costo | Elegir tabla BD o broker por comparación experimental. | VAL-08/12 |
| Estados excepcionales | Expiración, cancelación interna, revocación y corrección oficial separada. | VAL-02/03/11/15 |

La prioridad experimental es integridad de operaciones (respuesta perdida y restauración), después seguridad, capacidad e interoperabilidad. El [plan de validación](Plan_de_Validacion.md) define los 15 experimentos y criterios. La [presentación](presentacion/VIVO_Presentacion.html) y el [guion](presentacion/VIVO.md) sintetizan la arquitectura para sustentación.

---
[Volver al índice general](../README.md)
