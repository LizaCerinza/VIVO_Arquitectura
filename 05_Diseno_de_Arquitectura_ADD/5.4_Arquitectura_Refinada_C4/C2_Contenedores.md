# C4 · Nivel 2 · Contenedores

VIVO es un **monolito modular** (ADR-001) que se ejecuta en **dos procesos**: la **API**, que recibe y responde de inmediato, y el **worker**, que hace lo lento o externo (ADR-002). La API guarda la solicitud y su trabajo pendiente **en la misma transacción** de la base de datos; el worker toma los trabajos de esa **tabla de trabajos**. No hay broker.

![C4 · Nivel 2 · Contenedores](imagenes/C2_Contenedores.svg)

[Ampliar diagrama](imagenes/C2_Contenedores.svg)

## Elementos
La tecnología de cada contenedor se decide en el [ADR-010](../../06_Decisiones_de_Arquitectura_ADR/ADR-010_Stack_tecnologico.md). La API y el worker son **la misma imagen** de Java + Spring Boot, que arranca en modo API o en modo worker.

| Nombre | Tecnología | Responsabilidad |
| --- | --- | --- |
| Gateway | API Gateway + WAF | Verifica firma de WhatsApp, TLS, autenticación y límites de uso. |
| Consola operativa | React + TypeScript (SPA) | Revisión de excepciones, seguimiento y configuración. |
| API de recepción y gestión | Java 21 · Spring Boot 3 · Spring Modulith (modo API) | Recibe, valida, guarda solicitud y trabajo en una transacción y responde de inmediato. |
| Worker | Java 21 · Spring Boot 3 (misma imagen, modo worker) | Toma trabajos de la tabla de trabajos: descarga, extracción, trámite, conciliación y avisos. |
| Base de datos | PostgreSQL 16 | Estado, intentos, evidencia, bitácora y tabla de trabajos. |
| Almacén documental | Amazon S3 | Documentos privados y cifrados; acceso con enlaces temporales. |
| Monitor y alertas | OpenTelemetry + CloudWatch | Métricas, trazas y alertas sin datos personales. |

## Relaciones
| Origen | Destino | Interacción | Interfaz |
| --- | --- | --- | --- |
| WhatsApp Business Platform | Gateway | Envía eventos firmados | HTTPS / webhook |
| Operador / Cumplimiento | Consola operativa | Revisa excepciones / configura reglas | HTTPS |
| Consola operativa | Gateway | Consulta y modifica | HTTPS / JSON |
| Gateway | API de recepción y gestión | Entrada verificada | HTTPS / JSON |
| API de recepción y gestión | Base de datos | Guarda solicitud y trabajo en una transacción | SQL |
| API de recepción y gestión | Almacén documental | Genera enlaces temporales autorizados | API privada |
| Worker | Base de datos | Toma trabajos y registra resultados | SQL |
| Worker | Almacén documental | Guarda y lee documentos | API privada |
| Worker | RNDC | Tramita y consulta | Servicio web autorizado |
| Worker | Extracción documental | Solicita candidatos | HTTPS |
| Worker | WhatsApp Business Platform | Descarga documentos y notifica | HTTPS |
| API / Worker | Monitor y alertas | Métricas, errores, antigüedad de trabajos y circuito | Telemetría |
| Monitor y alertas | Operador VIVO | Alerta incidencias | Correo / chat |

Ver [estados e interfaces](../5.5_Estados_Interfaces_y_Datos.md) y [controles](../5.6_Controles_de_Arquitectura.md).

---
[Volver al índice general](../../README.md)
