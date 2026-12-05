# ADR-010 · Stack tecnológico de la API, el worker y la consola

## Estado
**Aprobado** · 2026-12-05.

## Contexto
Los ADR anteriores fijan la forma de la arquitectura, pero no el lenguaje ni los marcos de trabajo con que se construye. Ese vacío deja abiertas decisiones que afectan a varios drivers a la vez. Se decide en dos partes: la **API y el worker**, y la **consola operativa**.

**API y worker.** Cinco fuerzas obligan a elegir:

- **Monolito modular (ADR-001).** Los límites entre módulos deben poder **verificarse con pruebas automáticas**, no solo por convención. Si no, el monolito se degrada con el tiempo (modificabilidad).
- **Tabla de trabajos en la misma transacción (ADR-002).** El stack debe permitir guardar la solicitud y el trabajo en **una transacción local** y tomar trabajos con `FOR UPDATE SKIP LOCKED` en PostgreSQL.
- **Control de fallas del RNDC (ADR-003).** Se necesitan **tiempo límite, Circuit Breaker, límite de ritmo y reintento acotado**, bien probados y configurables. El contrato del RNDC aún no se conoce del todo (SP-02): el cliente debe servir tanto para servicios web XML como para REST.
- **Autorización por recurso en dos ejecutables (ADR-004).** La API y el worker deben evaluar **las mismas reglas con el mismo código**, para evitar que decidan distinto (R-18).
- **Equipo de 2–4 personas (RT-05) y costo acotado (R-09).** Pocas piezas, pocos lenguajes y bibliotecas maduras con documentación amplia.

**Alternativas evaluadas para la API y el worker:**

| Alternativa | Patrón / táctica relacionada | A favor | En contra | Resultado |
|---|---|---|---|---|
| (a) **TypeScript de punta a punta:** Node.js + NestJS con cola de trabajos sobre PostgreSQL | Monolito modular por **módulos del marco**; cola de trabajos sobre la base de datos (*Competing Consumers* con `SKIP LOCKED`); Circuit Breaker con biblioteca aparte | Mismo lenguaje que una consola web; procesos livianos y arranque rápido en Fargate; muy bueno para trabajo de E/S (webhooks). | Los límites entre módulos son **por convención**, sin verificación incluida. Control de fallas, ritmo y reintentos quedan repartidos en bibliotecas distintas. Clientes de servicios web XML menos maduros, y el contrato del RNDC aún es incierto. | Descartada |
| (b) **Python:** Django con cola de trabajos sobre PostgreSQL | Monolito modular por **apps** del marco; cola de trabajos sobre la base de datos; Circuit Breaker con biblioteca aparte | Desarrollo rápido; administración y migraciones incluidas; buen ecosistema para extracción documental. | Límites entre apps **por convención**. Tipado opcional, débil para reglas de integridad (D-01). Concurrencia limitada por proceso: más tareas para la misma carga. Control de fallas con piezas sueltas y menos usadas. | Descartada |
| (c) **Java 21 + Spring Boot 3 + Spring Modulith** | Monolito modular con **límites verificados por pruebas**; **Circuit Breaker**, *Timeout*, *Rate Limiting* y *Retry* en una sola biblioteca (Resilience4j); transacciones declarativas; **autorización por método**; tabla de trabajos con `SKIP LOCKED` | Verifica los límites del monolito modular. Cubre las cuatro tácticas del ADR-003 con una sola biblioteca. Una transacción local para solicitud y trabajo. Clientes maduros para servicios web XML y REST. Tipado estricto. Una sola imagen para la API y el worker. | Más memoria por tarea en Fargate y arranque más lento. Más código de configuración. Curva de aprendizaje si el equipo no conoce Spring. | **Elegida** |

**Consola operativa.** La usan operadores, cumplimiento y administradores para revisar excepciones, aprobar reglas y hacer seguimiento. Debe:

- iniciar sesión con **MFA** (Amazon Cognito) y mostrar solo lo que cada rol puede ver;
- consumir la API **a través del Gateway**, sin lógica de autorización propia (la autoridad está en la API, ADR-004);
- publicarse como archivos estáticos en **S3 + CloudFront**, como ya define el despliegue, sin servidores extra que operar.

**Alternativas evaluadas para la consola:**

| Alternativa | Patrón / táctica relacionada | A favor | En contra | Resultado |
|---|---|---|---|---|
| (a) **Páginas generadas en el servidor** con Thymeleaf dentro del mismo Spring Boot | *Server-side rendering*; consola como módulo más del monolito | Un solo lenguaje (Java); sin build aparte de frontend. | La consola correría en las tareas de la API: mezcla tráfico de operadores con la recepción de WhatsApp y cambia el despliegue en S3 + CloudFront. Pantallas de revisión con muchos filtros y estados resultan más pesadas de construir. | Descartada |
| (b) **Angular** (SPA en TypeScript) | *Single-Page Application*; separación cliente-servidor; marco con módulos e inyección de dependencias | Estructura definida y parecida a Spring; incluye enrutamiento, formularios y pruebas. | Más pesado y con más conceptos propios; para una consola interna de pocas pantallas es más marco del que se necesita. | Descartada |
| (c) **React + TypeScript** (SPA con Vite) | *Single-Page Application*; separación cliente-servidor; consumo de la API solo a través del Gateway | Liviana y flexible; el ecosistema más amplio de componentes (tablas, formularios); tipado con TypeScript; se publica como archivos estáticos en S3 + CloudFront. | Un segundo lenguaje en el proyecto; hay que elegir algunas bibliotecas (enrutamiento, consultas a la API). | **Elegida** |

## Decisión
VIVO se construye con este stack:

| Parte | Tecnología |
|---|---|
| **API y worker** | **Java 21 (LTS) + Spring Boot 3 + Spring Modulith**. Un solo código y **una sola imagen de contenedor**, que arranca en **modo API** o en **modo worker** según su configuración. |
| **Módulos** | Un paquete por dominio (recepción, identidad, validación, solicitudes, documental, auditoría, trámite, conciliación, notificación). Spring Modulith **verifica los límites** con una prueba automática. |
| **Tabla de trabajos** | Spring JDBC con `@Transactional`. La API guarda la solicitud y el trabajo en la misma transacción; el worker toma trabajos con `FOR UPDATE SKIP LOCKED` (ADR-002). |
| **Adaptador RNDC** | Cliente de servicios web de Spring (XML o REST, según el contrato que se confirme) + **Resilience4j**: tiempo límite, Circuit Breaker, límite de ritmo y reintento solo de lecturas (ADR-003). |
| **Autorización** | **Spring Security** con autorización por método y una **biblioteca de reglas versionadas** dentro del mismo código, que usan la API y el worker (ADR-004). La consola inicia sesión con Amazon Cognito. |
| **Base de datos** | **PostgreSQL 16** en Amazon RDS; migraciones versionadas con **Flyway**. |
| **Consola operativa** | **React + TypeScript** (SPA construida con Vite), con React Router y TanStack Query para consultar la API. Inicia sesión con **Amazon Cognito** (OIDC + MFA) y envía el token a la API en cada llamada. Se publica en **S3 + CloudFront**. |
| **Observabilidad** | Micrometer y OpenTelemetry hacia Amazon CloudWatch, sin datos personales. |
| **Pruebas** | JUnit 5, **Testcontainers** (PostgreSQL real en pruebas) y **WireMock** como simulador del RNDC y de WhatsApp (RT-07). |

**Por qué (API y worker):** es la única opción que cubre con piezas maduras y probadas lo que los ADR anteriores exigen:

- **Límites verificados del monolito** (ADR-001).
- **Transacción local** para solicitud y trabajo (ADR-002).
- **Las cuatro tácticas** de control de fallas (ADR-003).
- **Mismas reglas** en la API y el worker (ADR-004).

Con TypeScript o Python esas garantías dependen de convenciones y de varias bibliotecas pequeñas, algo frágil para un equipo de 2–4 personas. El mayor costo de memoria de Java se acepta: son pocas tareas (dos de la API y una del worker) y se mide en el piloto (R-09).

**Por qué (consola):** React + TypeScript mantiene la separación entre la consola y la API: la consola solo muestra y envía datos, y **toda la autorización queda en la API** (ADR-004). Se publica como archivos estáticos en S3 + CloudFront, sin tareas extra en Fargate. Es más liviana que Angular para una consola interna, y evita que el tráfico de operadores compita con la recepción de WhatsApp, como pasaría con páginas generadas en la API.

## Consecuencias
- (+) La arquitectura de los ADR 001 a 004 se puede **verificar en el código**, no solo en los diagramas.
- (+) **Una imagen, dos modos:** la API y el worker siempre corren la misma versión del código y de las reglas en cada despliegue (reduce R-18).
- (+) El simulador del RNDC y las pruebas con PostgreSQL real permiten probar EC-01 a EC-03 sin efectos oficiales.
- (+) Lenguaje y marco con mucha documentación y oferta de desarrolladores, útil para un equipo pequeño.
- (−) Dos lenguajes en el proyecto: Java en el backend y TypeScript en la consola.
- (−) Más memoria y arranque más lento que Node.js: más costo de Fargate por tarea.
- (−) Spring tiene curva de aprendizaje; hay que evitar configuración innecesaria.

## Cumplimiento
- **Prueba de módulos (Spring Modulith):** falla si un módulo usa clases internas de otro, o si un módulo fuera del adaptador usa el cliente del RNDC.
- **Prueba de imagen única:** el despliegue de la API y el del worker usan la misma etiqueta de imagen; se revisa en la canalización de despliegue.
- **Pruebas de integración con Testcontainers:** solicitud y trabajo se guardan juntos o no se guarda ninguno; dos workers no toman el mismo trabajo.
- **Pruebas con WireMock:** caída, lentitud y respuesta tardía del RNDC con los valores del ADR-003; cero llamadas reales en pruebas automáticas.
- **Consola:** pruebas de componentes y de extremo a extremo; se verifica que una acción no permitida para el rol es **rechazada por la API** aunque la consola la envíe (ADR-004).
- **Medición en el piloto:** memoria, CPU y costo mensual por tarea de Fargate (R-09).

## Notas
- **Autoras:** Liza Cerinza, Valentina Luna · **Aprobado:** 2026-12-05.
- **Relacionado con:** ADR-001 (estilo), ADR-002 (tabla de trabajos), ADR-003 (adaptador RNDC), ADR-004 (autorización); riesgos R-09, R-14 y R-18.
- Las versiones son las vigentes al momento de la decisión; se actualizan dentro de la misma línea LTS. Ver [C2 · Contenedores](../05_Diseno_de_Arquitectura_ADD/5.4_Arquitectura_Refinada_C4/C2_Contenedores.md).

---
[Volver al índice general](../README.md)
