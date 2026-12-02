# ADR-001 · Decisión de estilo de arquitectura

## Estado
**Aprobado** · 2026-12-01.

## Contexto
VIVO debe recibir solicitudes 24/7 aunque el RNDC o la extracción de documentos fallen (D-03 Disponibilidad), integrarse con proveedores externos que cambian (D-05 Interoperabilidad) y no perder ni duplicar operaciones oficiales (D-01 Integridad). Al mismo tiempo, el contexto impone **limitantes** que pesan en la elección del estilo:

- **Pocas manos en operación.** El equipo inicial es de 2–4 desarrolladores (RT-05). No hay un equipo de operaciones o SRE dedicado: las mismas personas que construyen también despliegan, monitorean y atienden incidentes (PA-06).
- **Volumen moderado.** La carga de diseño es de unas 1.500 solicitudes al día, con ráfagas de 50 eventos (sección 1.9). No hay una necesidad de escalar partes del sistema por separado que justifique distribuirlo.
- **Presupuesto de arranque.** VIVO es una futura transportadora que aún debe habilitarse. Cada servicio, base de datos y canal adicional suma costo de infraestructura y de soporte.
- **Consistencia local obligatoria.** La integridad (D-01) exige guardar estado, intento y evidencia en una misma transacción. Repartir eso entre servicios obliga a coordinación distribuida (sagas, compensaciones), que es difícil de hacer bien con un equipo pequeño.
- **Dependencias externas que ya fallan.** El RNDC es intermitente. Agregar fallas de red internas entre servicios propios multiplicaría los puntos de falla.

**Alternativas evaluadas:**

| Alternativa | A favor | En contra | Resultado |
|---|---|---|---|
| (a) Aplicación síncrona única | La más simple de construir y operar. | La recepción espera al RNDC: si el RNDC cae, VIVO deja de recibir (incumple D-03). | Descartada |
| (b) **Monolito modular + procesador de fondo** | Separa la recepción del trámite y la extracción; módulos con límites claros; transacciones locales; solo dos ejecutables que operar. | Escalado menos fino; hay que mantener compatibles las versiones de API y worker. | **Elegida** |
| (c) Microservicios | Despliegue y escalado independientes por servicio; autonomía de equipos. | Exige lo que VIVO no tiene: varios equipos, una plataforma de operación (descubrimiento de servicios, observabilidad distribuida, un CI/CD por servicio) y manejo de consistencia distribuida. Más costo y más fallas de red para un volumen que no lo necesita. | Descartada por ahora |

## Decisión
Adoptamos un **monolito modular** para el dominio y la consola, y un **procesador de fondo** como ejecutable independiente. Ambos comparten contratos y la biblioteca de reglas.

**Por qué:** es el estilo que separa la recepción del trámite oficial y de la extracción (lo que piden D-03 y D-01) con el **menor costo de operación** para un equipo de pocas personas. Los microservicios resolverían problemas de escala y de autonomía de equipos que VIVO todavía no tiene, a cambio de una complejidad que el equipo no podría sostener.

El mecanismo de transporte de trabajos (tabla transaccional en la base de datos o broker durable con outbox) no cambia este estilo y se define tras las validaciones VAL-08/12.

## Consecuencias
- (+) Pocos despliegues: dos ejecutables y una base de datos.
- (+) Transacciones locales: estado, intento y evidencia se guardan juntos (apoya D-01).
- (+) La recepción no se bloquea por el RNDC ni por la extracción (apoya D-03).
- (+) Límites de módulo claros, que permiten extraer un servicio más adelante si hiciera falta.
- (−) Consistencia eventual entre la recepción y el trámite: el usuario ve «pendiente» antes del resultado.
- (−) API y worker deben desplegarse con versiones compatibles de contratos y reglas.
- (−) El escalado es por ejecutable completo, no por función.

## Cumplimiento
- **Prueba automática de dependencias entre módulos** en cada compilación (tipo ArchUnit): falla si un módulo usa las clases internas de otro.
- **Prueba de recepción con el RNDC simulado caído** (VAL-01): la API confirma sin esperar al trámite.
- **Revisión periódica:** si el volumen, el número de equipos o la necesidad de escalar partes por separado crecen, se reevalúa la alternativa (c) en un nuevo ADR.

## Notas
- **Autoras:** Liza Cerinza, Valentina Luna.
- **Aprobado:** 2026-12-01.
- **Relacionado con:** ADR-002 (recepción persistente), ADR-009 (aislamiento de trabajos); riesgos R-04, R-05, R-09 y R-16; iteraciones ADD I1 e I5.
- Los módulos no son servicios. Ver [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
