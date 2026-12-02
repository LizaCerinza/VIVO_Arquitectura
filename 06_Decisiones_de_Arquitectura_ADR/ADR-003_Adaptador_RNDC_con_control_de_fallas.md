# ADR-003 · Adaptador RNDC con control de fallas y ritmo

## Estado
**Aprobado** · 2026-12-01.

## Contexto
El trámite oficial depende del RNDC, un sistema que VIVO no controla. Cuatro fuerzas obligan a decidir cómo integrarlo:

- **Es intermitente.** Ha tenido caídas y lentitud (EC-03), y una respuesta lenta puede dejar un resultado incierto (EC-01).
- **Tiene límites de uso.** No se puede saturar ni reintentar creaciones sin control (RT-04).
- **Su contrato no se conoce del todo.** Formatos, códigos y permisos son una entrada de la implementación (SP-02) y pueden cambiar (D-05).
- **En pruebas no se puede usar el real.** La integración real queda desactivada hasta tener habilitación y credenciales (RT-07).

**Alternativas evaluadas:**

| Alternativa | Patrón / táctica relacionada | A favor | En contra | Resultado |
|---|---|---|---|---|
| (a) Cada módulo llama al RNDC directamente | Integración punto a punto, sin intermediario | Rápido de construir. | El protocolo del RNDC se dispersa por el código; un cambio de contrato toca muchos módulos y una caída bloquea a todos. | Descartada |
| (b) Adaptador único sin Circuit Breaker | *Adapter* / capa anticorrupción (Evans); táctica de Bass: **usar un intermediario** (modificabilidad e interoperabilidad) | Aísla el contrato. | Durante una caída sigue llamando y esperando: consume recursos y presiona al RNDC. | Descartada |
| (c) **Adaptador único con tiempo límite, Circuit Breaker, límite de ritmo y simulador** | Capa anticorrupción (Evans); **Circuit Breaker** (clase; Nygard); *Timeout* (Nygard); *Rate Limiting* (Microsoft); tácticas de Bass: **detección de excepciones**, **ping/eco** (sonda de solo lectura) y **reintento acotado**; simulador como *test double* (virtualización de servicios) | Aísla el contrato y contiene las fallas; permite probar sin el RNDC real. | Hay que calibrar parámetros; puede abrir el circuito por falsos positivos. | **Elegida** |

## Decisión
Todo acceso al RNDC pasa por **un único adaptador** que:

1. **Traduce el contrato** del RNDC al modelo de VIVO (capa anticorrupción) y clasifica cada respuesta como éxito, rechazo, falla transitoria o **resultado incierto**.
2. Usa por defecto un **simulador** del RNDC; la integración real solo se activa con habilitación, credenciales y contrato verificados.
3. Aplica estos **valores iniciales**, que son decisión del equipo y se recalibran con datos del piloto:
   - **Tiempo límite:** 10 s por llamada.
   - **Circuit Breaker:** se abre con 5 errores seguidos o con 50 % de errores en 1 minuto; prueba la recuperación cada 60 s.
   - **Límite de ritmo:** respeta el máximo de llamadas que fije el RNDC. Reserva una parte para consultas de conciliación.
   - **Reintentos:** solo de **lecturas**, con espera creciente de 5 s a 5 min. **Nunca** se reintenta una creación con resultado incierto (ADR-005).
4. Para probar si el RNDC volvió, el circuito usa **una consulta de estado (solo lectura)** de un trabajo pendiente. **Nunca usa una creación como sonda.**

**Por qué:** el adaptador concentra en un solo lugar lo que cambia (el contrato) y lo que falla (la disponibilidad del RNDC). El Circuit Breaker evita que una caída externa se propague a VIVO (EC-03) sin arriesgar duplicados (EC-01).

## Consecuencias
- (+) Un cambio de contrato del RNDC solo toca el adaptador.
- (+) Una caída del RNDC no bloquea a VIVO ni lo satura con llamadas.
- (+) Todo se puede probar con el simulador, sin llamadas reales.
- (−) Los valores iniciales pueden abrir el circuito de más o de menos hasta calibrarlos.
- (−) Una respuesta que llega después de los 10 s queda como incierta y pasa a conciliación (más trabajo para EC-01).

## Cumplimiento
- **Pruebas con el simulador** (VAL-01/02/06/15): caída de 30 minutos, recuperación, respuesta tardía y cambio de contrato. Se verifica que el circuito abre y cierra según los valores definidos.
- **Cero llamadas reales** en pruebas automáticas.
- **Prueba automática de dependencias:** ningún módulo fuera del adaptador importa el cliente del RNDC.

## Notas
- **Autoras:** Liza Cerinza, Valentina Luna · **Aprobado:** 2026-12-01.
- **Fuentes de patrones y tácticas:** Bass, Clements & Kazman (catálogo de tácticas de clase); Nygard, *Release It!*; Hohpe & Woolf, *Enterprise Integration Patterns*; Evans, *Domain-Driven Design*; Microsoft, *Cloud Design Patterns*; OWASP.
- **Relacionado con:** ADR-005 (conciliación), ADR-009 (prioridad de trabajos); escenarios EC-01 y EC-03; riesgos R-01, R-02, R-06 y R-10.
- No garantiza la disponibilidad del RNDC ni presume detalles de su protocolo. Ver [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
