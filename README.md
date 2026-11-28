# VIVO — Arquitectura de Software

**Diseño de una arquitectura resiliente para automatizar solicitudes y expedición de manifiestos electrónicos de carga mediante WhatsApp.**

Pontificia Universidad Javeriana Cali · Maestría en Ingeniería de Software · Arquitectura de Software · 2026-2

**Integrantes:** Liza Cerinza · Valentina Luna  
**Docente:** Eduard Correa

VIVO es la plataforma propuesta de una futura empresa transportadora habilitada, no un SaaS multiempresa ni una venta de manifiestos. La habilitación está pendiente; no se ejecutan operaciones oficiales en pruebas. La expedición es gratuita y cualquier servicio comercial adicional requiere revisión jurídica. Diseño objetivo, no software funcional implementado.

## Entregables del curso

| Punto | Sección | Estado documental |
|---|---|---|
| 1 | [Contexto del problema](01_Contexto_del_Problema/01_Contexto_del_Problema.md) | Desarrollado; por revisar |
| 2 | [Identificación de atributos de calidad](02_Atributos_de_Calidad/02_Atributos_de_Calidad.md) | Desarrollado; por revisar |
| 3 | [Escenarios de atributos de calidad](03_Escenarios_de_Atributos_de_Calidad/03_Escenarios_de_Atributos_de_Calidad.md) | Desarrollado; por revisar |
| 4 | [Tácticas y patrones](04_Tacticas_y_Patrones/04_Tacticas_y_Patrones.md) | Desarrollado; por revisar |
| 5 | [Diseño ADD y C4](05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) | Desarrollado; por revisar |
| 6 | [Decisiones ADR](06_Decisiones_de_Arquitectura_ADR/06_Decisiones_de_Arquitectura_ADR.md) | Desarrollado; por revisar |
| 7 | [Análisis de riesgos](07_Analisis_de_Riesgos/07_Analisis_de_Riesgos.md) | Desarrollado; por revisar |
| 8 | [Evaluación y presentación](08_Evaluacion_de_Arquitectura/08_Evaluacion_de_Arquitectura.md) | Desarrollado; por revisar |

[Presentación de sustentación](08_Evaluacion_de_Arquitectura/presentacion/VIVO.html) · [Trazabilidad](TRAZABILIDAD.md) · [Referencias](REFERENCIAS.md) · [Especificaciones futuras](specs/specs.md)

## Estado y revisión
Se documentan cinco drivers, tres escenarios principales y cuatro complementarios, cinco iteraciones ADD refinadas, cuatro vistas C4 hasta componentes, nueve ADR, 19 riesgos y plan de validación. Los archivos y diagramas constituyen una propuesta revisada del diseño; ningún resultado de pruebas funcionales ni validación jurídica se declara completado. Las metas numéricas son hipótesis de diseño por confirmar. Los diagramas principales se expresan en Mermaid dentro de Markdown, con fuentes de respaldo y pictogramas. Los DOT/SVG previos se conservan como historial, no como vistas actualizadas; el DSL necesita comprobarse en Structurizr. La activación real depende de habilitación, contrato y permisos RNDC, obligaciones operativas y controles verificados.

El directorio `specs/` prepara desarrollo futuro y no sustituye el trabajo académico. Se mantiene el orden original y los nombres de archivos históricos relevantes. Consulte [APLICAR.md](APLICAR.md) si recibe esta versión como actualización fuera del repositorio.

## Revisión de arquitectura
Consulta [evaluación ATAM ligera](08_Evaluacion_de_Arquitectura/08_Evaluacion_de_Arquitectura.md), [plan de validación](08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md), [controles refinados](05_Diseno_de_Arquitectura_ADD/5.6_Controles_de_Arquitectura.md), [presentación Markdown](08_Evaluacion_de_Arquitectura/presentacion/VIVO.md) y [guía visual](GUIA_DIAGRAMAS.md). La revisión es documental: no constituye habilitación, prueba funcional ni aceptación de riesgos. No se modifica el modelo de negocio ni se prescribe una nube.
