# 8. Evaluación de la arquitectura

## 8.1 Propósito y alcance
Determinar si la arquitectura propuesta es adecuada para automatizar solicitudes y trámites de manifiestos de la futura transportadora VIVO sin comprometer integridad, seguridad ni continuidad. Se realiza una revisión documental inspirada en ATAM ligero (SA-20262-Technique-Evaluating, pp. 12-17). No es un ATAM formal con taller, votación o participantes entrevistados. No hay implementación ni resultados de rendimiento, seguridad, restauración o integración oficial. La verificación de habilitación y contrato RNDC sigue siendo una puerta de salida.

Fuentes internas: [contexto](../01_Contexto_del_Problema/01_Contexto_del_Problema.md), [drivers](../05_Diseno_de_Arquitectura_ADD/5.1_Drivers_de_Arquitectura.md), [C4](../05_Diseno_de_Arquitectura_ADD/5.4_Arquitectura_Refinada_C4/5.4_Arquitectura_Refinada_C4.md), [ADR](../06_Decisiones_de_Arquitectura_ADR/06_Decisiones_de_Arquitectura_ADR.md), [riesgos](../07_Analisis_de_Riesgos/Matriz_de_Riesgos.md) y [trazabilidad](../TRAZABILIDAD.md). Los hallazgos de la revisión se incorporan como refinamientos, no como controles comprobados.

## 8.2 Aplicación de los pasos de ATAM
| Paso | Actividad y estado |
|---|---|
| 1. Presentar método | Alcance y criterios definidos en este documento; taller pendiente. |
| 2. Presentar drivers de negocio | MN-01 a MN-06 y restricciones RT-01 a RT-07 documentados. |
| 3. Presentar arquitectura | Monolito modular, worker separado, persistencia transaccional, integraciones por adaptadores; C4. |
| 4. Identificar enfoques | ADR-001 a 009, tácticas/patrones y alternativa BD/broker. |
| 5. Construir árbol de utilidad | Priorización técnica propuesta, no votación de interesados. |
| 6. Analizar enfoques | Riesgos, no-riesgos de diseño, puntos sensibles y compromisos en 8.4-8.6. |
| 7. Lluvia y votación | Pendiente mini-QAW/ATAM con conductores, operación, cumplimiento y equipo. |
| 8. Reevaluar enfoques | Repetir tras priorizar escenarios y obtener pruebas; no ejecutado. |
| 9. Presentar resultados | Veredicto documental y acciones propuestas; aprobación del equipo pendiente. |

## 8.3 Árbol de utilidad
```mermaid
%%{init: {"theme":"base","themeVariables":{"fontFamily":"Inter, Segoe UI, Arial, sans-serif","fontSize":"14px","primaryColor":"#e8f0ff","primaryTextColor":"#16253b","primaryBorderColor":"#91add8","lineColor":"#64748b","secondaryColor":"#e7f7f4","tertiaryColor":"#f8fafc","clusterBkg":"#f8fafc","clusterBorder":"#cbd5e1"}}}%%
flowchart LR
    U["VIVO<br/>Utilidad de arquitectura"] --> I["Integridad"] & S["Seguridad"] & D["Disponibilidad"] & T["Trazabilidad"] & X["Interoperabilidad"]
    I --> I1["EC-02 Resultado incierto y duplicidad<br/>A / A"]
    I --> I2["EC-04 Restauración conciliada<br/>A / A"]
    S --> S1["EC-03 Autorización vigente<br/>A / A"]
    D --> D1["EC-01 Recepción en falla RNDC<br/>A / M"]
    D --> D2["EC-07 Carga documental<br/>A / A"]
    T --> T1["EC-05 Historia verificable<br/>A / M"]
    X --> X1["EC-06 Cambio de contrato<br/>A / A"]
    class U app; class I,S,D,T,X data; class I1,I2,S1,D1,D2,T1,X1 control;
    classDef person fill:#f1f5f9,stroke:#94a3b8,color:#1e293b;
    classDef app fill:#e8f0ff,stroke:#6489d5,color:#152c56;
    classDef data fill:#e7f7f4,stroke:#5caaa1,color:#134e4a;
    classDef external fill:#f3e8ff,stroke:#b197d8,color:#3b205e;
    classDef risk fill:#fff2e8,stroke:#d99762,color:#78350f;
    classDef control fill:#e8f4ed,stroke:#6da68a,color:#14532d;
```

A = alta, M = media. El par indica impacto de negocio / dificultad arquitectónica estimada, no una métrica medida ni votación. Se conservan cinco drivers; recuperabilidad y desempeño son preocupaciones transversales. Los tres escenarios principales se complementan con cuatro escenarios de evaluación. Ver [escenarios](../03_Escenarios_de_Atributos_de_Calidad/03_Escenarios_de_Atributos_de_Calidad.md).

## 8.4 Evaluación por escenario
| Escenario | Decisiones / enfoque | Juicio documental | Evidencia pendiente |
|---|---|---|---|
| EC-01 Disponibilidad | ADR-001/002/003/009, ACK tras persistencia, circuito, cupos | Favorable condicionado a BD, canal, almacenamiento y capacidad. RNDC caído no implica recepción caída. | VAL-01/04/08/12/14 |
| EC-02 Integridad | ADR-005, intento previo, identidad de negocio, conciliación | Favorable en diseño local; depende de semántica externa, duplicados del negocio y recuperación. | VAL-02/05/06/11/15 |
| EC-03 Seguridad | ADR-004/006/007, autorización contextual y regla compartida | Favorable condicionado a alta, revocación, controles de archivos y pruebas negativas. | VAL-03/07/09 |
| EC-04 Recuperabilidad | ADR-008, bloqueo y conciliación de ventana restaurada | Control definido; RTO/RPO y completitud de evidencias pendientes. | VAL-04/09/15 |
| EC-05 Trazabilidad | ADR-005/007, historial y evidencias protegidas | Diseño favorable; retención, integridad de auditoría y acceso requieren validación. | VAL-03/13 |
| EC-06 Interoperabilidad | ADR-003/004, adaptadores, contratos y reglas versionadas | Favorable condicionado al contrato RNDC, compatibilidad y pruebas de contrato. | VAL-06/09 |
| EC-07 Desempeño | ADR-001/002/009, aislamiento lógico | No demostrado; comparar tabla BD y broker con carga mixta. | VAL-08/12/14 |

## 8.5 Riesgos y no-riesgos de diseño
Los 19 riesgos están en la matriz; los controles incorporados no reducen la calificación sin evidencia. Temas principales:

| Tema de riesgo | Riesgos | Control y estado |
|---|---|---|
| Integridad externa | R-02/08/10/14/15 | Identidad de negocio, registro previo y conciliación. Contrato RNDC y pruebas pendientes. |
| Seguridad y operación legal | R-01/03/06/07/11/12/13/18/19 | Habilitación, reglas, verificación, privacidad y revisión. No se acredita cumplimiento. |
| Continuidad y costo | R-04/05/09/16/17 | Restauración, cupos, expiración, alternativas BD/broker. Capacidad y costo pendientes. |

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

**Decisión propuesta:** conservar monolito modular y worker independiente. Mantener broker como alternativa condicionada; comenzar con tabla de trabajos en BD si cumple criterios. No incorporar CQRS, service mesh, Kubernetes o microfrontends sin drivers que lo justifiquen. Aceptable como diseño académico para continuar con prototipos; no apto para declarar disponibilidad, seguridad o producción certificadas.

## 8.8 Hallazgos y seguimiento
| Hallazgo | Refinamiento documental | Estado |
|---|---|---|
| H-01 Duplicidad de negocio | ADR-005, 5.5/5.6, R-15 | Diseño ajustado; VAL-11 pendiente. |
| H-02 Restauración inconsistente | ADR-008, EC-04, R-14 | Diseño ajustado; VAL-15 pendiente. |
| H-03 BD crítica | Despliegue y recuperación; RTO/RPO por acordar | VAL-04/09 pendientes. |
| H-04 Worker saturable | ADR-009, clases y cuotas; R-16/17 | VAL-08/12/14 pendientes. |
| H-05 Identidad insuficiente | ADR-004, recuperación y revocación; R-19 | VAL-03/07 y procedimiento pendientes. |
| H-06 Divergencia de reglas | Módulo compartido, versión y compatibilidad; R-18 | VAL-03/09 pendientes. |
| H-07 Contrato RNDC | Puerta de salida y contrato verificado | Bloqueante para producción; VAL-06. |
| H-08 Complejidad inicial | Comparación BD/broker con criterios | VAL-08/12 pendientes. |
| H-09 Estados excepcionales | 5.5/5.6, expiración, cancelación y revocación | Validación operativa pendiente. |

Siguiente paso: [plan de validación](Plan_de_Validacion.md), priorizar PoC de respuesta perdida (VAL-02) y restauración (VAL-15), luego pruebas de seguridad y capacidad. Asignar responsables reales y revisar prioridades mediante mini-QAW. Aprobar reglas y procedimientos con negocio antes de pilotar. La sustentación está en [Markdown](presentacion/VIVO.md) y [HTML](presentacion/VIVO.html).
