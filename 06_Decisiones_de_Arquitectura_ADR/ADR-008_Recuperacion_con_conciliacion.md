# ADR-008 · Recuperación con conciliación previa al trámite

## Estado
**Aprobado** · 2026-12-01.

## Contexto
Si la base de datos o el almacén se pierden y se restaura una copia de seguridad, esa copia puede ser **anterior** a operaciones que el RNDC **sí registró**. Si VIVO reanuda como si nada, volvería a crear manifiestos que ya existen (D-01, EC-01). Por eso, **recuperar la infraestructura no equivale a recuperar la consistencia** con el RNDC. Al mismo tiempo, VIVO debe volver a recibir solicitudes lo antes posible (D-03).

**Alternativas evaluadas:**

| Alternativa | Patrón / táctica relacionada | A favor | En contra | Resultado |
|---|---|---|---|---|
| (a) Reanudar todo apenas se restaura | Restaurar la copia (*rollback*) sin resincronizar con el RNDC | Recuperación más rápida. | Alto riesgo de duplicar operaciones oficiales. | Descartada |
| (b) Detener todo hasta revisar cada caso | Parada total (*fail-stop*) | Cero duplicados. | VIVO deja de recibir durante horas o días (incumple D-03). | Descartada |
| (c) **Recuperación por fases** | Tácticas de Bass de recuperación: **rollback** (restaurar la copia), **resincronización de estados** con el RNDC y **reintroducción gradual**; **degradación controlada** en la fase 1 (solo recepción) | Recibe pronto y solo reactiva el trámite cuando todo está conciliado. | Más tiempo para reactivar el trámite y trabajo de conciliación. | **Elegida** |

## Decisión
Tras una restauración, VIVO se recupera **en dos fases**:

1. **Fase 1 · Recepción:** se reanuda la recepción de solicitudes y documentos de inmediato. **Todas las creaciones oficiales quedan bloqueadas.**
2. **Fase 2 · Trámite:** antes de reactivar las creaciones, VIVO:
   - delimita la **ventana afectada**, desde la marca de la copia restaurada hasta el momento de la falla;
   - **concilia** cada operación de esa ventana con el RNDC y con las evidencias disponibles (ADR-005);
   - verifica habilitación y permisos;
   - pide la **aprobación de operación y cumplimiento** para reactivar.

   Si la incertidumbre de la ventana no se puede acotar, **el bloqueo se mantiene** para todas las creaciones.

**Por qué:** separar las dos fases protege la integridad (D-01), porque no se recrea nada incierto, sin sacrificar la disponibilidad de la recepción (D-03).

## Consecuencias
- (+) Evita duplicados después de una restauración.
- (+) La recepción vuelve rápido.
- (−) La reactivación del trámite tarda más y exige esfuerzo de conciliación.
- (−) Depende de que el RNDC permita consultar el estado (contrato por validar).
- No garantiza pérdida cero de datos internos (RPO cero).

## Cumplimiento
- **Prueba de restauración** (VAL-04/09/15): restaurar una copia anterior a operaciones ya registradas en el simulador y comprobar **cero recreaciones** de casos inciertos, evidencias completas y bloqueo hasta la aprobación.
- **Métricas:** tiempo de recuperación de la recepción (RTO de recepción), tiempo de reactivación del trámite y pérdida máxima de datos (RPO). Los umbrales se acuerdan con el negocio.

## Notas
- **Autoras:** Liza Cerinza, Valentina Luna · **Aprobado:** 2026-12-01.
- **Fuentes de patrones y tácticas:** Bass, Clements & Kazman (catálogo de tácticas de clase); Nygard, *Release It!*; Hohpe & Woolf, *Enterprise Integration Patterns*; Evans, *Domain-Driven Design*; Microsoft, *Cloud Design Patterns*; OWASP.
- **Relacionado con:** ADR-002, ADR-005 y ADR-007; escenario EC-01; riesgos R-04 y R-14.
- Revisión obligatoria cuando se valide el contrato y el procedimiento oficial del RNDC. Ver [controles](../05_Diseno_de_Arquitectura_ADD/5.6_Controles_de_Arquitectura.md).

---
[Volver al índice general](../README.md)
