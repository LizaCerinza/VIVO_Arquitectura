# VIVO | Sustentación (20 minutos máximo)

**Liza Cerinza - Valentina Luna | PUJ Cali | Arquitectura de Software | Eduard Correa**

Guion de exposición: 13 diapositivas, 20 minutos. Diagramas actualizados en los documentos Markdown C4 y escenarios. No hay pruebas funcionales ejecutadas.

## 01. VIVO | Arquitectura de software (1:00)

Una futura empresa transportadora con recepción y trámite mediante WhatsApp. Diseño académico, no sistema habilitado.

**Guion:** Presentar el problema, integrantes, PUJ y alcance. No afirmar que se expide en pruebas.

## 02. Problema de negocio (1:30)

Digitación repetida, documentos incompletos, incertidumbre y dependencia del RNDC. La operación oficial debe ser verificable.

**Guion:** Explicar actores y separar servicio comercial de expedición gratuita.

## 03. Alcance y restricciones (1:15)

Recepción, identidad, soportes, autorización, trámite, conciliación, entrega y cierre. Habilitación y contrato RNDC pendientes.

**Guion:** Aclarar que se usa simulación y no se hace SaaS multiempresa.

## 04. Cinco drivers (1:30)

Integridad, seguridad, disponibilidad, trazabilidad e interoperabilidad. Recuperabilidad y desempeño son preocupaciones transversales.

**Guion:** Explicar por qué un duplicado es más grave que una espera.

## 05. Escenarios de calidad (1:45)

EC-01: RNDC caído. EC-02: respuesta oficial perdida. EC-03: permiso revocado o recurso ajeno. Cuatro escenarios complementarios.

**Guion:** Presentar fuente, estímulo, artefacto, ambiente, respuesta y medida. Las metas no son SLA.

## 06. Alternativas y decisión (1:30)

Monolito modular + worker independiente. Tabla BD o broker/outbox según pruebas. No microservicios por defecto.

**Guion:** Contrastar complejidad, desacople y consistencia; explicar criterios de selección.

## 07. ADD | Cinco iteraciones (1:30)

Ingreso desacoplado; identidad y reglas; documentos; trámite y conciliación; operación y recuperación.

**Guion:** Relacionar cada iteración con drivers y ADR.

## 08. C4 | Contexto y contenedores (2:00)

WhatsApp y consola entran a VIVO; API persiste; worker tramita; RNDC es autoridad externa. BD y objetos privados conservan evidencia.

**Guion:** Mostrar C1/C2. El broker es candidato, no infraestructura desplegada.

## 09. C4 | Componentes y dinámica (2:00)

Reglas compartidas, identidad de negocio, reserva, clases de trabajo, adaptador y conciliador.

**Guion:** Mostrar C3 de API y worker y secuencia de respuesta perdida. Explicar por qué timeout no es rechazo.

## 10. ADR y compromisos (1:30)

Nueve ADR: estilo, recepción, adaptador, autorización, integridad, extracción, almacenamiento, recuperación y aislamiento.

**Guion:** Justificar ADR-005/008/009 y compromisos de velocidad, seguridad y costo.

## 11. Riesgos y ATAM ligero (1:30)

19 riesgos propuestos, 18 altos y 1 medio; siete escenarios; sensibilidad a timeout, permiso, reserva, cupos y respaldos.

**Guion:** No afirmar taller formal ni reducción de riesgo sin evidencia.

## 12. Plan de validación (1:30)

15 validaciones propuestas: duplicados, falla RNDC, seguridad, restauración, carga, contratos y trazabilidad.

**Guion:** Priorizar respuesta perdida y recuperación de estado antiguo.

## 13. Conclusión (1:30)

Arquitectura proporcional y coherente como propuesta. Producción condicionada a evidencia técnica, legal y operativa.

**Guion:** Cerrar con la decisión: conservar el diseño modular y comprobar controles.

## Vistas para abrir durante la exposición
- [C1](../../05_Diseno_de_Arquitectura_ADD/5.4_Arquitectura_Refinada_C4/C1_Contexto.md) | [C2](../../05_Diseno_de_Arquitectura_ADD/5.4_Arquitectura_Refinada_C4/C2_Contenedores.md) | [C3 API](../../05_Diseno_de_Arquitectura_ADD/5.4_Arquitectura_Refinada_C4/C3_Componentes_API.md) | [C3 worker](../../05_Diseno_de_Arquitectura_ADD/5.4_Arquitectura_Refinada_C4/C3_Componentes_Procesador_RNDC.md) | [Secuencia](../../05_Diseno_de_Arquitectura_ADD/5.4_Arquitectura_Refinada_C4/Secuencia_Conciliacion.md) | [Evaluación](../08_Evaluacion_de_Arquitectura.md)
