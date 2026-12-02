# ADR-001 · Decisión de estilo de arquitectura

## Estado
**Aprobado** · 2026-12-01.

## Contexto
VIVO debe recibir solicitudes 24/7 aunque el RNDC falle (D-03 Disponibilidad), integrarse con proveedores externos que cambian (D-05 Interoperabilidad) y no perder ni duplicar operaciones oficiales (D-01 Integridad). Al mismo tiempo, el contexto impone **limitantes** que pesan en la elección del estilo:

- **Pocas manos en operación.** El equipo inicial es de 2–4 desarrolladores (RT-05). No hay un equipo de operaciones o SRE dedicado: las mismas personas que construyen también despliegan, monitorean y atienden incidentes (PA-06).
- **Volumen moderado.** La carga de diseño es de unas 1.500 solicitudes al día, con ráfagas de 50 eventos (sección 1.9). No hay una necesidad de escalar partes del sistema por separado que justifique distribuirlo.
- **Presupuesto de arranque.** VIVO es una futura transportadora que aún debe habilitarse. Cada servicio, base de datos y canal adicional suma costo de infraestructura y de soporte.
- **Consistencia local obligatoria.** La integridad (D-01) exige guardar estado, intento y evidencia en una misma transacción. Repartir eso entre servicios obliga a coordinación distribuida (sagas, compensaciones), que es difícil de hacer bien con un equipo pequeño.
- **Dependencias externas que ya fallan.** El RNDC es intermitente. Agregar fallas de red internas entre servicios propios multiplicaría los puntos de falla.

**Alternativas evaluadas** (estilos de Richards & Ford, *Fundamentals of Software Architecture*):

| Alternativa | A favor | En contra | Resultado |
|---|---|---|---|
| (a) **Monolito modular** | Un solo código organizado por módulos de dominio con límites claros; transacciones locales; una sola base de datos; pocos despliegues que operar. | Escalado por aplicación completa, no por función; requiere disciplina para que los módulos no se acoplen. | **Elegida** |
| (b) Arquitectura basada en servicios (distribuida, *service-based*) | Pocos servicios de dominio grandes (p. ej., recepción, expedición, documentos, consola) que se despliegan por separado y suelen compartir la base de datos; es el paso intermedio hacia lo distribuido. | Varios despliegues y llamadas de red entre servicios propios; si comparten la BD, un cambio de esquema afecta a todos; si no la comparten, aparece la consistencia distribuida. Más operación sin un beneficio que VIVO necesite hoy. | Descartada por ahora (camino de evolución) |
| (c) Microservicios | Despliegue y escalado independientes por servicio; autonomía de equipos. | Exige lo que VIVO no tiene: varios equipos, una plataforma de operación (descubrimiento de servicios, observabilidad distribuida, un CI/CD por servicio) y manejo de consistencia distribuida (sagas). Más costo y más fallas de red para un volumen que no lo necesita. | Descartada |

## Decisión
Adoptamos un **monolito modular**: una sola aplicación, dividida en **módulos por dominio** (recepción, solicitudes, expedición, documentos, conciliación, consola, identidad y acceso) con límites claros, que comparten una base de datos.

**Por qué:** es el estilo que cumple D-01 con **transacciones locales** y tiene el **menor costo de operación** para un equipo de pocas personas. La arquitectura basada en servicios y los microservicios resolverían problemas de escala y de autonomía de equipos que VIVO todavía no tiene, a cambio de despliegues, llamadas de red y consistencia distribuida que el equipo no podría sostener. Si el sistema crece, los módulos con límites claros permiten pasar primero a la alternativa (b).

Cómo se ejecuta el trabajo lento o que depende de terceros (el procesador de fondo) es una decisión aparte: ver ADR-002.

## Consecuencias
- (+) Pocos despliegues y una sola base de datos.
- (+) Transacciones locales: estado, intento y evidencia se guardan juntos (apoya D-01).
- (+) Límites de módulo claros, que permiten extraer un servicio más adelante si hiciera falta.
- (−) El escalado es por aplicación completa, no por función.
- (−) Si no se vigilan los límites, los módulos pueden acoplarse y volverse un monolito difícil de cambiar.

## Cumplimiento
- **Prueba automática de dependencias entre módulos** en cada compilación (tipo ArchUnit): falla si un módulo usa las clases internas de otro.
- **Revisión periódica:** si el volumen, el número de equipos o la necesidad de escalar partes por separado crecen, se reevalúa en un nuevo ADR, empezando por la alternativa (b).

## Notas
- **Autoras:** Liza Cerinza, Valentina Luna.
- **Aprobado:** 2026-12-01.
- **Relacionado con:** ADR-002 (procesamiento diferido), ADR-009 (aislamiento de trabajos); riesgos R-04, R-05, R-09 y R-16; iteraciones ADD I1 e I5.
- Los módulos no son servicios. Ver [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
