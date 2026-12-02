# VIVO | Arquitectura de Software

**Diseño de una arquitectura resiliente para automatizar solicitudes y expedición de manifiestos electrónicos de carga mediante WhatsApp.**

Pontificia Universidad Javeriana Cali · Maestría en Ingeniería de Software · Arquitectura de Software · 2026-2

**Integrantes:** Liza Cerinza · Valentina Luna  
**Docente:** Eduard Correa

![Arquitectura VIVO](05_Diseno_de_Arquitectura_ADD/5.4_Arquitectura_Refinada_C4/imagenes/C1_Contexto.svg)

## Propuesta de arquitectura

VIVO está concebida como la plataforma de una futura empresa transportadora habilitada. Recibe solicitudes y documentos por WhatsApp, verifica identidad, vinculación y condiciones de la operación, y separa el ingreso del trámite oficial ante el RNDC. El diseño adopta un monolito modular y un procesador de fondo independiente. Su prioridad es evitar expediciones duplicadas o no autorizadas y conservar información aun cuando una integración externa falle.

## Entregables del curso

| Punto | Documento | Contenido |
| --- | --- | --- |
| 1 | [Contexto del problema](01_Contexto_del_Problema/01_Contexto_del_Problema.md) | Necesidad, alcance, actores, requisitos y restricciones |
| 2 | [Atributos de calidad](02_Atributos_de_Calidad/02_Atributos_de_Calidad.md) | 16 características; cinco prioritarias |
| 3 | [Escenarios de calidad](03_Escenarios_de_Atributos_de_Calidad/03_Escenarios_de_Atributos_de_Calidad.md) | Tres escenarios: los tres atributos de mayor prioridad |
| 4 | [Tácticas y patrones](04_Tacticas_y_Patrones/04_Tacticas_y_Patrones.md) | Tácticas, patrones y compromisos |
| 5 | [Diseño ADD y C4](05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) | Cinco iteraciones ADD, C4, estados y controles |
| 6 | [Decisiones de arquitectura](06_Decisiones_de_Arquitectura_ADR/06_Decisiones_de_Arquitectura_ADR.md) | Nueve ADR con siete secciones |
| 7 | [Análisis de riesgos](07_Analisis_de_Riesgos/07_Analisis_de_Riesgos.md) | 19 riesgos y sus tratamientos |
| 8 | [Evaluación de arquitectura](08_Evaluacion_de_Arquitectura/08_Evaluacion_de_Arquitectura.md) | Evaluación por escenarios, árbol de utilidad, compromisos y plan de validación |

## Lectura y sustentación

- [Portal de documentación](index.html): abrir localmente en el navegador, sin conexión ni instalación.
- [Presentación de sustentación](08_Evaluacion_de_Arquitectura/presentacion/VIVO_Presentacion.html): abrir localmente en el navegador.
- [Guion de sustentación](08_Evaluacion_de_Arquitectura/presentacion/VIVO.md) · [Trazabilidad](TRAZABILIDAD.md) · [Referencias](REFERENCIAS.md) · [Especificaciones de implementación](specs/specs.md) · [Guía de diagramas](GUIA_DIAGRAMAS.md) · [Control de calidad documental](VALIDACION_DOCUMENTAL.md).

**Alcance académico:** entrega de diseño arquitectónico y evaluación documental. Las métricas son criterios de aceptación del diseño; su demostración corresponde a la implementación. El uso productivo exige habilitación de la transportadora, contratos y permisos RNDC verificados y controles operativos aprobados. La expedición es gratuita; los servicios comerciales adicionales quedan fuera del núcleo.
