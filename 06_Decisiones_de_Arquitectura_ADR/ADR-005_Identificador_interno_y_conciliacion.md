# ADR-005 · Identidad de operación, estados verificables y conciliación

## Estado
**Aprobado** · 2026-12-01.

## Contexto
El error más costoso de VIVO es **expedir dos veces la misma operación** o reportar «emitido» sin que el RNDC lo haya registrado (EC-01, D-01). Esto puede pasar porque:

- Un **tiempo límite agotado no prueba** que el RNDC rechazó la creación: pudo registrarla y perderse la respuesta.
- Un **identificador interno** (por ejemplo, un UUID) evita duplicados dentro de VIVO, pero **no prueba** que el RNDC sea idempotente.
- WhatsApp puede **repetir eventos**, y un mismo viaje puede llegar como dos solicitudes distintas.

**Alternativas evaluadas** ante un resultado incierto:

| Alternativa | Patrón / táctica relacionada | A favor | En contra | Resultado |
|---|---|---|---|---|
| (a) Reenviar automáticamente | Reintento ciego, sin idempotencia | Rápido. | Puede crear un manifiesto duplicado. | Descartada |
| (b) No volver a intentar nunca | Entrega «como máximo una vez» (*at-most-once*) | Cero duplicados. | Deja operaciones legítimas sin trámite si la primera llamada nunca llegó. | Descartada |
| (c) **Conciliación controlada: verificar antes de recrear** | **Idempotent Receiver** (Hohpe & Woolf); *Scheduler Agent Supervisor* (Microsoft); tácticas de Bass: **transacciones**, **sanity checking**, **timestamp** y **resincronización de estados** | Evita duplicados y no abandona operaciones legítimas. | Más tiempo de resolución y algunos casos manuales. | **Elegida** |

## Decisión
1. Cada operación real y cada etapa (remesa, manifiesto) tiene una **identidad de negocio estable**, que no cambia entre versiones de los datos. Se detectan solicitudes equivalentes del mismo viaje y se revisan si hay ambigüedad.
2. Antes de llamar al RNDC, VIVO **registra el intento** y reserva la etapa en una transacción. El estado y la evidencia se guardan juntos.
3. Ante un **resultado incierto**, VIVO **bloquea toda nueva creación** de esa operación y etapa y **consulta su estado** en el RNDC por el contrato validado:
   - si el RNDC confirma que existe → «Emitida», con el número oficial como evidencia;
   - si confirma que **no** existe y hay permiso vigente → un solo reintento con la misma identidad;
   - si la consulta no permite concluir → **revisión humana**, sin reenvío.
4. Una etapa ya confirmada **nunca se recrea**.

**Por qué:** es la única opción que cumple a la vez las medidas de EC-01 (0 duplicados y 0 «Emitida» sin evidencia) sin dejar operaciones legítimas sin trámite.

## Consecuencias
- (+) Previene duplicados locales y reduce el riesgo de duplicar en el RNDC.
- (+) Cada estado oficial tiene evidencia verificable.
- (−) Más tiempo hasta la emisión cuando hay incertidumbre.
- (−) Carga operativa para la revisión humana.
- (−) Una sola consulta negativa no basta si el RNDC no es consistente de inmediato: puede requerir una segunda verificación.

## Cumplimiento
- **Pruebas con el simulador** (VAL-02/05/06/11/15): respuesta perdida, concurrencia, caída del procesador de fondo, dos solicitudes del mismo viaje y restauración. Metas: 0 duplicados y 0 estados oficiales sin evidencia.
- **Restricción de unicidad** en la base de datos por identidad de operación y etapa.

## Notas
- **Autoras:** Liza Cerinza, Valentina Luna · **Aprobado:** 2026-12-01.
- **Fuentes de patrones y tácticas:** Bass, Clements & Kazman (catálogo de tácticas de clase); Nygard, *Release It!*; Hohpe & Woolf, *Enterprise Integration Patterns*; Evans, *Domain-Driven Design*; Microsoft, *Cloud Design Patterns*; OWASP.
- **Relacionado con:** ADR-002 (trabajos), ADR-003 (adaptador), ADR-008 (restauración); escenario EC-01; riesgos R-02, R-08, R-10 y R-15.
- Ver [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
