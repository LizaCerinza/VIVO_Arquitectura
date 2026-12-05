# Vista de despliegue · AWS

Propuesta de despliegue de VIVO en **Amazon Web Services**, región **sa-east-1 (São Paulo)**, la más cercana a Colombia. Se eligen **servicios administrados** para que un equipo con pocas manos en operación (ADR-001) no tenga que administrar servidores.

![Despliegue en AWS](imagenes/Despliegue_AWS.svg)

[Ampliar diagrama](imagenes/Despliegue_AWS.svg)

### Diagrama con íconos de AWS
La misma propuesta dibujada con los íconos oficiales de AWS: región, VPC, zonas de disponibilidad y cada servicio administrado.

![Despliegue en AWS con íconos oficiales](imagenes/Despliegue_AWS_iconos.png)

[Ampliar diagrama](imagenes/Despliegue_AWS_iconos.png) · Código: [Despliegue_AWS_diagrama.py](Despliegue_AWS_diagrama.py) (librería `diagrams` de Python, requiere Graphviz).

## Contenedores y servicio de AWS
| Contenedor | Servicio de AWS | Por qué |
| --- | --- | --- |
| Gateway | Amazon API Gateway + AWS WAF | Punto de entrada público; WAF filtra ataques y limita peticiones (D-02). |
| Consola operativa | Amazon CloudFront + S3 | Publica la SPA sin servidores; Amazon Cognito da el inicio de sesión con MFA (ADR-004). |
| API de recepción y gestión | Amazon ECS on Fargate, 2 tareas en 2 zonas, detrás de un Application Load Balancer | Contenedores sin administrar servidores; si una zona falla, la otra sigue recibiendo (D-03). |
| Procesador de fondo | Amazon ECS on Fargate, servicio separado | Mismo código que la API en otro proceso (ADR-002); ECS lo reinicia si falla. Puede subir a más tareas porque `SKIP LOCKED` evita que dos tomen el mismo trabajo. |
| Base de datos y tabla de trabajos | Amazon RDS for PostgreSQL Multi-AZ | Transacciones ACID y `SKIP LOCKED`; réplica en espera en otra zona (D-01, D-03). |
| Almacén documental | Amazon S3 privado con SSE-KMS | Cifrado, versionado, enlaces prefirmados temporales y reglas de ciclo de vida para la retención (ADR-007). |
| Monitor y alertas | Amazon CloudWatch | Métricas, logs y alarmas (antigüedad de trabajos, circuito del RNDC). |
| Extracción documental | Amazon Textract | OCR administrado detrás del adaptador aislado (ADR-006). |

**Servicios de apoyo:** AWS Secrets Manager (credenciales del RNDC y de WhatsApp, fuera del código), AWS KMS (llaves de cifrado) y AWS Backup (copias de RDS y S3 en otra región para la recuperación del ADR-008). La API, el procesador y la base de datos están en **subredes privadas** de una VPC; solo API Gateway y CloudFront son públicos.

## Fallas y respuesta
| Falla | Respuesta |
| --- | --- |
| Cae una zona de disponibilidad | La otra tarea de la API sigue recibiendo; RDS conmuta a la réplica en espera. |
| Cae el procesador de fondo | ECS lo reinicia; los trabajos siguen en la tabla y se retoman (ADR-002). |
| Cae la base de datos | VIVO no confirma recepciones sin guardar; RDS conmuta o se restaura (R-04). |
| Cae el RNDC | La recepción sigue; el adaptador abre el circuito y los trámites esperan (EC-03). |
| Se restaura una copia | Recuperación en dos fases con conciliación antes de reactivar el trámite (ADR-008). |

Los tamaños (CPU, memoria, número de tareas) se ajustan con las pruebas de carga. Ver [ADR-008](../../06_Decisiones_de_Arquitectura_ADR/ADR-008_Recuperacion_con_conciliacion.md).

---
[Volver al índice general](../../README.md)
