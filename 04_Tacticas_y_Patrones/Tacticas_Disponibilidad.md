# Disponibilidad · EC-03

**Driver:** D-03 · **Escenario:** [EC-03](../03_Escenarios_de_Atributos_de_Calidad/EC-03_Disponibilidad.md).

**Fuentes:** tácticas de disponibilidad de clase (Bass, *QA-Availability*), organizadas en **detectar, recuperar y prevenir** fallas. Los patrones *Circuit Breaker* y *Repuesto redundante* son de las mismas diapositivas (Circuit Breaker también en Nygard, *Release It!*), y *Queue-Based Load Leveling* viene de Microsoft *Cloud Design Patterns*.

![Tácticas EC-03](diagramas/T_EC-03_Disponibilidad.svg)

[Ampliar diagrama](diagramas/T_EC-03_Disponibilidad.svg)

| ID | Táctica / patrón | Categoría | Fuente | Dónde se aplica | Atiende (respuesta → medida) | Trade-off |
| --- | --- | --- | --- | --- | --- | --- |
| T1 | Detección de excepciones (tiempo límite) | Detectar | Clase (Bass) | Adaptador RNDC | Detecta la omisión del RNDC y clasifica el resultado → activa el modo degradado | Un tiempo límite corto aumenta los resultados inciertos (EC-01). |
| T2 | Monitor de condiciones | Detectar | Clase (Bass) | Monitor | Mide errores, latencia y edad de los pendientes → alerta ≤ 5 min | Falsas alarmas. |
| T3 | Ping/eco | Detectar | Clase (Bass) | Monitor → RNDC | Sonda autorizada que indica cuándo vuelve el RNDC → reanudación ≤ 15 min | Consumo; respetar los límites del RNDC (RT-04). |
| T4 | Degradación controlada | Recuperar | Clase (Bass) | API y procesador de fondo | Sigue recibiendo e informa «pendiente» → 0 eventos perdidos y p95 ≤ 3 s | No expide de inmediato. |
| T5 | Reintento acotado con espera creciente | Recuperar | Clase (Bass) | Procesador de fondo | Reanuda solo trabajos elegibles, sin repetir creaciones inciertas → reanudación ≤ 15 min | Más espera. |
| T6 | Transacciones | Prevenir | Clase (Bass) | Base de datos | Persiste el evento y su trabajo antes de confirmar → 0 eventos aceptados perdidos | Contención y dependencia de la base de datos. |
| P1 | Circuit Breaker | Patrón | Clase (diapositivas) | Adaptador RNDC | Deja de llamar al RNDC caído y prueba la recuperación solo de forma segura → mantiene el modo degradado | Calibrar umbrales. |
| P2 | Queue-Based Load Leveling | Patrón | Literatura (Microsoft) | Trabajos y procesador de fondo | Acumula los pendientes y absorbe las ráfagas → p95 ≤ 3 s y 0 perdidos | Consistencia eventual y atraso. |
| P3 | Repuesto redundante (activo) | Patrón | Clase (diapositivas) | Gateway y API | Instancias sin estado duplicadas: la recepción no depende de una sola → objetivo ≥ 99,5 % | Costo adicional. |

Los IDs son locales al escenario. Consultar [escenarios](../03_Escenarios_de_Atributos_de_Calidad/03_Escenarios_de_Atributos_de_Calidad.md) y [validaciones](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
