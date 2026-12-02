# VIVO | Guion de sustentación

**Liza Cerinza · Valentina Luna | PUJ Cali | Arquitectura de Software | Eduard Correa**

13 diapositivas · 20 minutos. Abrir [presentación HTML](VIVO_Presentacion.html).

## 01. VIVO · 1:00
Arquitectura resiliente para la expedición de manifiestos electrónicos de carga

**Guion:** Explicar el proyecto, integrantes y alcance académico. La propuesta corresponde a una futura transportadora que usa WhatsApp como canal de ingreso; no se presenta como sistema oficial operativo.

## 02. 01 · Contexto · 1:30
Recibir una solicitud no debería depender del RNDC.

**Guion:** El conductor entrega datos y soportes; la empresa transportadora es responsable de verificar la operación y tramitar ante RNDC. La digitación repetida y las fallas externas no deben detener el ingreso. Aclarar que el modelo no vende manifiestos y no es SaaS multiempresa.

## 03. 02 · Alcance · 1:15
Una operación real, de la solicitud al cierre.

**Guion:** Mostrar alta, documentos, validación, trámite y seguimiento; habilitación y contrato son puertas de producción. Explicar los supuestos de carga, no como demanda medida.

## 04. 03 · Atributos · 1:30
Cinco drivers condicionan la arquitectura.

**Guion:** La integridad es primera: un duplicado oficial puede tener consecuencias graves. Seguridad exige permisos contextualizados; disponibilidad separa recepción del trámite. Trazabilidad e interoperabilidad completan el diseño. Recuperabilidad y desempeño son transversales.

## 05. 04 · Escenarios · 1:45
Tres situaciones críticas, con respuesta medible.

**Guion:** Presentar las seis partes del escenario. Explicar, en orden de prioridad, respuesta perdida, operación no autorizada y 30 minutos de caída. Trazabilidad e interoperabilidad se cubren dentro de estos tres escenarios. Las cifras son objetivos de diseño.

## 06. 05 · Tácticas y patrones · 1:30
Cada mecanismo tiene una razón y un costo.

**Guion:** Separar tácticas de patrones. Circuit Breaker limita fallas externas, transacciones y deduplicación protegen el estado, y autorización contextual se aplica antes de cada acción. Comparar aplicación síncrona, modular con procesador de fondo y microservicios. La cola es intercambiable con tabla BD.

## 07. 06 · ADD · 1:30
Cinco iteraciones transforman drivers en estructuras.

**Guion:** Explicar los siete pasos ADD por iteración y cómo las cinco iteraciones construyen límites, controles y decisiones. No se elige una tecnología por moda.

## 08. 07 · C4 / Contexto · 1:30
VIVO conecta personas, operación y sistemas externos.

**Guion:** Identificar el límite de VIVO, WhatsApp, RNDC y extractor opcional. RNDC es autoridad oficial. Los operadores administran excepciones y cumplimiento sin conceder autorización automática.

## 09. 08 · C4 / Contenedores · 1:45
Una entrada independiente del trámite oficial.

**Guion:** Recorrer gateway, API, consola, BD, trabajo persistente y procesador de fondo. ACK después de commit; las llamadas externas se difieren. Los documentos son privados. Los trabajos quedan en una tabla de la misma BD, sin broker (ADR-002).

## 10. 09 · C4 / Componentes API · 1:45
Módulos claros; reglas y evidencia compartidas.

**Guion:** Recorrer recepción, identidad, gestión de solicitudes, gestión documental, validación y auditoría. Mostrar que la autorización compartida reduce inconsistencias entre API y procesador de fondo.

## 11. 10 · C4 / Componentes procesador de fondo · 1:30
La incertidumbre se concilia; no se vuelve a crear.

**Guion:** El planificador toma trabajos de la tabla y asigna cupos; documentos no autorizan; orquestador revalida, adaptador protege y conciliador consulta. Ante timeout, no crear de nuevo. Cerrar con la restauración conciliada.

## 12. 11 · ADR, riesgos y evaluación · 2:00
Decisiones trazables y compromisos explícitos.

**Guion:** Agrupar nueve ADR. Presentar 19 riesgos (18 altos y 1 medio, valoración inicial) y el árbol de utilidad. Sensibilidad de timeout, unicidad, vigencia, cupos y backup. Trade-offs: integridad vs latencia, recuperación vs tiempo y costo, tabla de trabajos en BD vs carga de la BD.

## 13. 12 · Conclusión · 1:30
Una arquitectura proporcional al problema.

**Guion:** Cerrar con el diseño modular + procesador de fondo y cinco drivers cubiertos documentalmente. Los 15 experimentos tienen criterios de aceptación, no resultados inventados. Recalcar pruebas de respuesta perdida, restauración, seguridad y comparación de capacidad; habilitación y contrato son condiciones de producción.

---
[Índice general](../../README.md)
