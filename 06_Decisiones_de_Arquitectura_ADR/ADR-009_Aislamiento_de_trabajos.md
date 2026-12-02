# ADR-009 · Aislamiento y prioridad de trabajos de fondo

## Estado
**Aprobado** · 2026-12-01.

## Contexto
El procesador de fondo atiende trabajos muy distintos: **descargar documentos** (con enlaces que vencen), **extraer datos** (lento y variable), **tramitar ante el RNDC**, **conciliar** y **notificar**. Si todos comparten una sola fila, una ráfaga de documentos o un extractor lento pueden **dejar sin capacidad** al trámite y a la conciliación (EC-03, riesgos R-16 y R-17). Además, el ADR-002 decidió **un solo procesador de fondo** que toma trabajos de una **tabla de trabajos en la base de datos**.

**Alternativas evaluadas:**

| Alternativa | Patrón / táctica relacionada | A favor | En contra | Resultado |
|---|---|---|---|---|
| (a) Una sola fila FIFO para todo | Cola única sin aislamiento | La más simple. | Un tipo lento bloquea a los demás. | Descartada |
| (b) **Clases de trabajo con cupos y prioridad dentro del mismo ejecutable** | **Bulkhead** (Nygard; Microsoft): grupos de hilos por clase; *Priority Queue* (Microsoft); tácticas de Bass de desempeño: **priorizar eventos**, **planificar recursos** y **acotar colas**; **monitor** de antigüedad (disponibilidad) | Aísla la carga sin agregar servicios. | Hay que calibrar cupos y vigilar la antigüedad. | **Elegida** |
| (c) Un servicio separado por tipo de trabajo | *Bulkhead* por proceso; *Competing Consumers* por servicio (cercano a microservicios) | Aislamiento total. | Más despliegues y operación, contra lo decidido en ADR-001 (monolito modular) y ADR-002 (un solo procesador). | Descartada por ahora |

## Decisión
1. Cada trabajo de la tabla tiene una **clase**: descarga, extracción, trámite, conciliación o notificación.
2. El procesador tiene un **grupo de hilos por clase**, con estos **valores iniciales** que se ajustan en el piloto:
   - **Trámite y conciliación:** capacidad **reservada** de al menos 2 hilos que nunca usa otra clase.
   - **Descarga:** **prioridad** sobre la extracción, para no perder enlaces que vencen.
   - **Extracción:** cupo máximo para que no consuma toda la capacidad.
3. Cada clase tiene un **límite de antigüedad**. Si un trabajo lo supera, se genera una alerta y se evita que quede esperando para siempre.

**Por qué:** separa las cargas que compiten sin romper la decisión de un solo procesador de fondo (ADR-002). Así el trámite y la conciliación siempre tienen capacidad (EC-01, EC-03) y los documentos se descargan antes de vencer.

## Consecuencias
- (+) Un extractor lento no frena el trámite.
- (+) Mejor diagnóstico, con métricas por clase.
- (−) Hay que calibrar cupos y prioridades.
- (−) Cupos rígidos pueden dejar capacidad ociosa o retrasar una clase.
- (−) Si una clase necesita escalar por separado con evidencia, se evalúa en un nuevo ADR. No se pasa a microservicios de forma automática.

## Cumplimiento
- **Prueba de carga mixta** (VAL-08/12/14): ráfaga de documentos, extractor lento y enlaces por vencer. Se verifica que el p95 de recepción se mantiene en 3 s o menos, que el trámite y la conciliación no se detienen, que no se pierden eventos y que ningún enlace vence por falta de prioridad.
- **Métricas por clase:** tiempo de espera, antigüedad, recursos y costo.

## Notas
- **Autoras:** Liza Cerinza, Valentina Luna · **Aprobado:** 2026-12-01.
- **Fuentes de patrones y tácticas:** Bass, Clements & Kazman (catálogo de tácticas de clase); Nygard, *Release It!*; Hohpe & Woolf, *Enterprise Integration Patterns*; Evans, *Domain-Driven Design*; Microsoft, *Cloud Design Patterns*; OWASP.
- **Relacionado con:** ADR-001 (estilo), ADR-002 (procesador de fondo y tabla de trabajos), ADR-003 (adaptador), ADR-006 (extracción); escenario EC-03; riesgos R-16 y R-17.
- Ver [controles](../05_Diseno_de_Arquitectura_ADD/5.6_Controles_de_Arquitectura.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
