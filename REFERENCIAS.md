# Referencias y límites de evidencia

## Contexto normativo y técnico (fuentes oficiales consultadas el 28/11/2026)
- **F1.** [Decreto 1017 de 2025, Gestor Normativo de Función Pública](https://www.funcionpublica.gov.co/eva/gestornormativo/norma.php?i=264276), arts. 4, 6, 8–11: habilitación, vinculación contractual, expedición y restricciones de cobros; tratamiento del transporte privado. No constituye concepto jurídico para el negocio.
- **F2.** [Decreto 1079 de 2015, Normograma JEP, texto compilado](https://jurinfo.jep.gov.co/Normograma/compilacion/docs/decreto_1079_2015.htm): definición de manifiesto de carga gratuito, artículos 2.2.1.7.5.1 y siguientes, remesa y datos exigidos. Revisar modificaciones y aplicación antes de producción.
- **F3.** [Manuales y documentación RNDC para empresas de transporte, Ministerio de Transporte](https://plc.mintransporte.gov.co/RNDC/Manuales-y-gu%C3%ADas/Manuales-Empresas-de-transporte): catálogo consultado con manual 2026 (Resolución 20263040016075 de 29/04/2026), guías de manifiesto, remesas, cumplidos, solicitud de usuario y web service. El listado acredita existencia de guías, no idempotencia externa ni disponibilidad garantizada. Verificar contrato vigente y permisos.
- **F4.** [Ley 1581 de 2012, Gestor Normativo](https://www.funcionpublica.gov.co/eva/gestornormativo/norma.php/norma.php?i=49981): tratamiento y protección de datos personales. Aplicación concreta requiere política y validación jurídica.

El contexto de negocio procede de la explicación de la promotora: VIVO aún no está habilitada, quiere atender conductores/propietarios mediante WhatsApp y automatizar documentos. Las cifras de carga, umbrales, roles operativos y tecnologías son propuestas, no hechos medidos. No se afirma que el cobro de una suscripción sea jurídicamente viable.

## Material académico del profesor Eduard Correa (PUJ, 2026-II)
- **A1.** Descripción del Proyecto del Curso: ocho entregables, cinco atributos priorizados, tres escenarios de seis partes, máximo cinco drivers, mínimo cinco ADR y presentación máximo 20 minutos hasta C4 componentes.
- **A2.** Objetivos de Aprendizaje – Introducción a las Técnicas de Arquitectura: decisiones, riesgo, ADD y C4.
- **A3.** SA-20262-Foundations-I/II; SA-20262-Characteristics: fundamentos y selección de características.
- **A4.** SA-20262-QA-Scenarios, pp. 6–11: seis partes y distinción táctica/patrón.
- **A5.** SA-20262-QA-Availability: tácticas de detección, recuperación y prevención; Circuit Breaker y redundancia. SA-20262-QA-Security, p. 37: no repudio no equivale a auditoría.
- **A6.** SA-20262-QA-Performance y QA-Deployability: desempeño, concurrencia y despliegue.
- **A7.** SA-20262-Technique-ASR-QAW: requisitos significativos y taller, propuesto no realizado.
- **A8.** SA-20262-Technique-Designing-ADD, pp. 9–24: siete pasos e iteración.
- **A9.** SA-20262-Technique-Diagramming, pp. 16–24: C4 y vistas complementarias.
- **A10.** SA-20262-Technique-Decisions, pp. 15–24: siete secciones de ADR, cumplimiento y consecuencias.
- **A11.** SA-20262-Technique-Risks, pp. 10–12: escala impacto/probabilidad 1–3. SA-20262-Technique-Evaluating: revisión por escenarios y trade-offs.

## Literatura complementaria (conceptos, no requisitos legales)
- Bass, Clements y Kazman. *Software Architecture in Practice*, 4.ª ed., 2022.
- Cervantes y Kazman. *Designing Software Architectures*, 2.ª ed., 2024.
- Richards y Ford. *Fundamentals of Software Architecture*, 2.ª ed., 2025.
- Hohpe y Woolf. *Enterprise Integration Patterns*, 2003 (Idempotent Receiver).
- Richardson. *Microservices Patterns*, 2018 (Transactional Outbox).
- Nygard. *Release It!*, 2.ª ed., 2018 (Circuit Breaker).
- Microsoft. [Cloud Design Patterns](https://learn.microsoft.com/en-us/azure/architecture/patterns/) (Queue-Based Load Leveling y Scheduler Agent Supervisor). Son fuentes complementarias de patrones, no productos exigidos.
