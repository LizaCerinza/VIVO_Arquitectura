# VIVO | Guion de sustentación

**Liza Cerinza · Valentina Luna | PUJ Cali | Arquitectura de Software | Eduard Correa**

14 diapositivas · 20 minutos. Abrir [presentación HTML](VIVO_Presentacion.html).

## 01. VIVO · 0:45
Arquitectura resiliente para la expedición de manifiestos electrónicos de carga.

**Guion:** Presentar el proyecto, las integrantes y el alcance académico. VIVO es la plataforma de una futura transportadora que usa WhatsApp como canal de ingreso; no es un sistema oficial en operación.

## 02. Contexto y alcance · 1:15
Recibir solicitudes no debería depender del RNDC.

**Guion:** Hoy el proceso es manual: mensajes, digitación repetida y esperas. Recorrer el flujo solicitar → capturar → validar → tramitar → entregar. Aclarar los límites: no es SaaS multiempresa ni vende manifiestos; la expedición es gratuita.

## 03. Usuarios y requerimientos · 1:30
Quién usa VIVO y qué debe hacer.

**Guion:** Presentar los usuarios (conductor, propietario, operador, cumplimiento y administrador) y los sistemas externos. Resumir los 22 requerimientos funcionales agrupados en seis casos de uso. Cerrar con la carga de diseño: 1.500 solicitudes al día, ráfagas de 50 eventos, p95 de recepción de 3 s y disponibilidad interna de 99,5 %.

## 04. Drivers de arquitectura · 1:45
Lo que condiciona el diseño.

**Guion:** Recorrer las cuatro entradas de ADD. Las metas de negocio (MN-01 a 06) explican por qué. Los cinco atributos de calidad, en orden de prioridad: la integridad es primera porque un duplicado oficial tiene consecuencias legales. Las restricciones más fuertes son la habilitación, los límites del RNDC y un equipo de 2 a 4 personas. Las preocupaciones (PA-01 a 07) son temas que el diseño debe resolver aunque no sean requisitos.

## 05. Escenarios de calidad · 1:45
Tres situaciones críticas, con respuesta medible.

**Guion:** Explicar las seis partes del escenario con EC-03. Luego, en orden de prioridad: respuesta perdida del RNDC (EC-01), operación no autorizada (EC-02) y RNDC caído 30 minutos (EC-03). Las cifras son metas de diseño.

## 06. Tácticas y patrones · 1:30
Cada mecanismo tiene una razón y un costo.

**Guion:** Separar tácticas de patrones. Disponibilidad: tiempo límite, degradación y Circuit Breaker. Integridad: transacciones, receptor idempotente y tabla de trabajos. Seguridad: autorizar en cada acción, Security Gateway e Intercepting Validator. Mencionar el compromiso de cada uno.

## 07. Diseño ADD · 1:30
Cinco iteraciones transforman los drivers en estructuras.

**Guion:** Explicar qué decide cada iteración (recepción, autorización, documentos, trámite y operación). Comparar los tres estilos: basado en servicios (descartado por ahora), monolito modular con procesador de fondo (elegido) y microservicios (descartado).

## 08. C4 · Contexto · 1:00
VIVO entre el conductor, WhatsApp y el RNDC.

**Guion:** Mostrar el límite del sistema. El RNDC es la autoridad oficial; la extracción solo propone datos. Los operadores revisan excepciones y cumplimiento configura reglas.

## 09. C4 · Contenedores · 1:30
Una entrada independiente del trámite oficial.

**Guion:** Recorrer gateway, consola, API, base de datos con la tabla de trabajos, almacén documental, procesador de fondo y monitor. La API confirma solo después del commit y nunca llama al RNDC (ADR-002). Mencionar que se despliega en AWS con servicios administrados.

## 10. C4 · Componentes de la API · 1:30
La API recibe, autoriza y guarda; nunca llama al RNDC.

**Guion:** Recorrer recepción, identidad, validación y autorización, solicitudes, gestión documental y auditoría. La autorización usa reglas versionadas compartidas con el procesador de fondo.

## 11. C4 · Componentes del procesador de fondo · 1:30
El procesador hace lo lento y lo externo.

**Guion:** El planificador toma trabajos con SKIP LOCKED y aplica cupos. El procesamiento documental no autoriza. El orquestador revalida y registra el intento; el adaptador protege con Circuit Breaker. Ante un tiempo límite, el conciliador consulta: nunca se vuelve a crear a ciegas.

## 12. Decisiones ADR · 1:45
Las decisiones explican por qué el diseño es así.

**Guion:** Presentar los nueve ADR en tres grupos: disponibilidad y operación (001, 002, 009), integridad y recuperación (003, 005, 008), seguridad y documentos (004, 006, 007). Cada ADR deja una opción elegida, su porqué y las alternativas con su táctica o patrón.

## 13. Riesgos y mitigaciones · 1:30
Los controles propuestos no eliminan el riesgo por sí solos.

**Guion:** Presentar la matriz: 19 riesgos, 18 altos y 1 medio, con valoración inicial. Explicar los de mayor exposición (operar sin habilitación y duplicación en el RNDC) y su mitigación. Cada riesgo tiene responsable, prueba y ADR asociado.

## 14. Conclusiones · 1:15
Una arquitectura trazable, con decisiones concretas.

**Guion:** Cerrar con el diseño: monolito modular con procesador de fondo, desplegado en AWS. Mostrar el ejemplo de trazabilidad MN-04 → D-01/EC-01 → conciliador → ADR-005 → R-02. Antes de producción: habilitación, contrato RNDC y pruebas.

---
[Índice general](../../README.md)
