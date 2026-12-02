# C4 · Nivel 2 · Contenedores

VIVO es un **monolito modular** (ADR-001) que se ejecuta en **dos procesos**: la **API**, que recibe y responde de inmediato, y el **procesador de fondo**, que hace lo lento o externo (ADR-002). La API guarda la solicitud y su trabajo pendiente **en la misma transacción** de la base de datos; el procesador toma los trabajos de esa **tabla de trabajos**. No hay broker.

![C4 · Nivel 2 · Contenedores](imagenes/C2_Contenedores.svg)

[Ampliar diagrama](imagenes/C2_Contenedores.svg)

## Elementos
| Nombre | Tecnología | Responsabilidad |
| --- | --- | --- |
| Gateway | API Gateway + WAF | Verifica firma de WhatsApp, TLS, autenticación y límites de uso. |
| Consola operativa | SPA web | Revisión de excepciones, seguimiento y configuración. |
| API de recepción y gestión | Aplicación web (contenedor) | Recibe, valida, guarda solicitud y trabajo en una transacción y responde de inmediato. |
| Procesador de fondo | Proceso de fondo (contenedor) | Toma trabajos de la tabla de trabajos: descarga, extracción, trámite, conciliación y avisos. |
| Base de datos | PostgreSQL | Estado, intentos, evidencia, bitácora y tabla de trabajos. |
| Almacén documental | Almacén de objetos | Documentos privados y cifrados; acceso con enlaces temporales. |
| Monitor y alertas | Observabilidad | Métricas, trazas y alertas sin datos personales. |

## Relaciones
| Origen | Destino | Interacción | Interfaz |
| --- | --- | --- | --- |
| WhatsApp Business Platform | Gateway | Envía eventos firmados | HTTPS / webhook |
| Operador / Cumplimiento | Consola operativa | Revisa excepciones / configura reglas | HTTPS |
| Consola operativa | Gateway | Consulta y modifica | HTTPS / JSON |
| Gateway | API de recepción y gestión | Entrada verificada | HTTPS / JSON |
| API de recepción y gestión | Base de datos | Guarda solicitud y trabajo en una transacción | SQL |
| API de recepción y gestión | Almacén documental | Genera enlaces temporales autorizados | API privada |
| Procesador de fondo | Base de datos | Toma trabajos y registra resultados | SQL |
| Procesador de fondo | Almacén documental | Guarda y lee documentos | API privada |
| Procesador de fondo | RNDC | Tramita y consulta | Servicio web autorizado |
| Procesador de fondo | Extracción documental | Solicita candidatos | HTTPS |
| Procesador de fondo | WhatsApp Business Platform | Descarga documentos y notifica | HTTPS |
| API / Procesador de fondo | Monitor y alertas | Métricas, errores, antigüedad de trabajos y circuito | Telemetría |
| Monitor y alertas | Operador VIVO | Alerta incidencias | Correo / chat |

Ver [estados e interfaces](../5.5_Estados_Interfaces_y_Datos.md) y [controles](../5.6_Controles_de_Arquitectura.md).

---
[Volver al índice general](../../README.md)
