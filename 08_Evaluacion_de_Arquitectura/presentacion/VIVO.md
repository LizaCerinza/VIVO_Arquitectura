# VIVO | Guion de sustentación

**Liza Cerinza · Valentina Luna | PUJ Cali | Arquitectura de Software | Eduard Correa**

13 diapositivas · 20 minutos, en las cinco partes que pide el enunciado. Abrir [presentación HTML](VIVO_Presentacion.html).

## 01. VIVO · 0:45
Arquitectura para la expedición de manifiestos electrónicos de carga.

**Guion:** Presentar el proyecto, las integrantes y el alcance académico. VIVO es la plataforma de una futura transportadora que usa WhatsApp como canal de ingreso; no es un sistema oficial en operación.

## 02. Agenda · 0:30

**Guion:** Anunciar el recorrido: contexto, drivers, diseño C4, decisiones y riesgos.

## Parte 1 · Contexto del problema

### 03. Contexto y alcance · 1:15
Recibir solicitudes no debería depender del RNDC.

**Guion:** Hoy el proceso es manual: mensajes, digitación repetida y esperas. Recorrer el flujo solicitar → capturar → validar → tramitar → entregar. Aclarar los límites: no es SaaS multiempresa ni vende manifiestos; la expedición es gratuita.

### 04. Usuarios y requerimientos · 1:30
Quién usa VIVO y qué debe hacer.

**Guion:** Presentar los usuarios (conductor, propietario, operador, cumplimiento y administrador) y los sistemas externos. Resumir los 22 requerimientos funcionales agrupados en seis casos de uso. Cerrar con la carga de diseño: 1.500 solicitudes al día, ráfagas de 50 eventos, p95 de recepción de 3 s y disponibilidad interna de 99,5 %.

## Parte 2 · Drivers de arquitectura

### 05. Metas, atributos, restricciones y preocupaciones · 2:00
Lo que condiciona el diseño.

**Guion:** Las metas de negocio (MN-01 a 06) explican por qué. Los cinco atributos de calidad, en orden de prioridad: la integridad es primera porque un duplicado oficial tiene consecuencias legales. Las restricciones más fuertes son la habilitación, los límites del RNDC y un equipo de 2 a 4 personas. Las preocupaciones (PA-01 a 07) son temas que el diseño debe resolver aunque no sean requisitos.

### 06. Escenarios de atributos de calidad · 2:00
Tres situaciones críticas, con respuesta medible.

**Guion:** Explicar las seis partes del escenario con EC-03. Luego, en orden de prioridad: respuesta perdida del RNDC (EC-01), operación no autorizada (EC-02) y RNDC caído 30 minutos (EC-03). Las cifras son metas de diseño.

## Parte 3 · Diseño de arquitectura (C4)

Las cuatro vistas (C1, C2 y los dos C3) son diagramas de Structurizr. Si se necesita ampliar un detalle, abrirlos en vivo en [Structurizr](https://playground.structurizr.com) con el código de [workspace.dsl](https://github.com/LizaCerinza/VIVO_Arquitectura/blob/main/05_Diseno_de_Arquitectura_ADD/5.4_Arquitectura_Refinada_C4/workspace.dsl).

### 07. C4 · Contexto · 1:00
VIVO entre el conductor, WhatsApp y el RNDC.

**Guion:** Mostrar el límite del sistema. El RNDC es la autoridad oficial; la extracción solo propone datos. Los operadores revisan excepciones y cumplimiento configura reglas.

### 08. C4 · Contenedores · 1:45
Una entrada independiente del trámite oficial.

**Guion:** Recorrer gateway, consola, API, base de datos con la tabla de trabajos, almacén documental, procesador de fondo y monitor. La API confirma solo después del commit y nunca llama al RNDC. Mencionar que se despliega en AWS con servicios administrados.

### 09. C4 · Componentes de la API · 1:30
La API recibe, autoriza y guarda; nunca llama al RNDC.

**Guion:** Recorrer recepción, identidad, validación y autorización, solicitudes, gestión documental y auditoría. La autorización usa reglas versionadas compartidas con el procesador de fondo.

### 10. C4 · Componentes del procesador de fondo · 1:30
El procesador hace lo lento y lo externo.

**Guion:** El planificador toma trabajos con SKIP LOCKED y aplica cupos. El procesamiento documental no autoriza. El orquestador revalida y registra el intento; el adaptador protege con Circuit Breaker. Ante un tiempo límite, el conciliador consulta: nunca se vuelve a crear a ciegas.

## Parte 4 · Decisiones de arquitectura (ADR)

### 11. ADR-001 a ADR-004 · 2:45
Cuatro decisiones que definen la arquitectura.

**Guion:** Para cada ADR, decir la decisión, el porqué y qué se descartó:
- **ADR-001:** monolito modular; se descartan basada en servicios (por ahora) y microservicios.
- **ADR-002:** procesador de fondo con tabla de trabajos; la recepción sigue con el RNDC caído.
- **ADR-003:** adaptador RNDC con tiempo límite, Circuit Breaker y límite de ritmo; nunca reintenta una creación incierta.
- **ADR-004:** autorización por recurso en la API y otra vez en el procesador de fondo.

## Parte 5 · Análisis de riesgo

### 12. Riesgos y mitigaciones · 2:15
Los controles propuestos no eliminan el riesgo por sí solos.

**Guion:** Presentar la matriz: 19 riesgos, 18 altos y 1 medio, con valoración inicial. Explicar los de mayor exposición (operar sin habilitación y duplicación en el RNDC) y su mitigación. Cada riesgo tiene responsable, prueba y ADR asociado.

## Cierre

### 13. Conclusiones · 1:15
Una arquitectura trazable, con decisiones concretas.

**Guion:** Cerrar con el diseño: monolito modular con procesador de fondo, desplegado en AWS. Mostrar el ejemplo de trazabilidad MN-04 → D-01/EC-01 → conciliador → ADR-005 → R-02. Antes de producción: habilitación, contrato RNDC y pruebas.

---
[Índice general](../../README.md)
