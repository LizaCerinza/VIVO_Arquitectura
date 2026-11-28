# 1. Contexto del problema

## 1.1 Necesidad del negocio y estado actual
VIVO es una iniciativa empresarial que busca facilitar el transporte público terrestre de carga a conductores y propietarios de vehículos mediante un canal conocido: WhatsApp. En el proceso manual descrito por el negocio, el conductor debe comunicar los datos del viaje y conseguir los soportes de la operación antes de que una empresa transportadora habilitada pueda tramitar el manifiesto electrónico de carga. El intercambio de información por mensajes, la digitación repetida y la falta de claridad del estado generan esperas, errores y consultas adicionales. No contamos todavía con mediciones del proceso.

VIVO pretende operar como su propia empresa transportadora; la habilitación ante el Ministerio de Transporte está en trámite, según el contexto aportado por el negocio. No se considera una plataforma SaaS para varias transportadoras ni un revendedor de documentos. La empresa habilitada es responsable de la operación y de la expedición a través del Registro Nacional de Despachos de Carga (RNDC). La plataforma no sustituye al RNDC ni crea documentos oficiales por sí sola.

El Decreto 1079 de 2015, modificado por el Decreto 1017 de 2025, exige la habilitación, contempla vinculación contractual de equipos y establece restricciones a cobros y descuentos; el manifiesto se expide gratuitamente. La operación privada de transporte de bienes propios tiene un tratamiento distinto y no se debe presumir que requiere el mismo trámite. Se debe validar la tipología antes de procesar. Fuentes [F1–F4](../REFERENCIAS.md). La posible suscripción para servicios adicionales se deja fuera del núcleo: requiere validación jurídica previa y no puede condicionar la expedición ni trasladar costos prohibidos. La responsabilidad empresarial no se elimina por automatizar el proceso.

## 1.2 Problema de arquitectura
¿Cómo recibir, validar y tramitar solicitudes de manifiestos de operaciones reales de transporte vinculadas a VIVO mediante WhatsApp, de manera disponible, segura y verificable, sin perder información ni duplicar operaciones oficiales ante fallas del RNDC, y sin permitir expediciones a partir de datos incompletos o de identidades no autorizadas?

## 1.3 Metas de negocio
| ID | Meta | Indicador propuesto |
|---|---|---|
| MN-01 | Recibir solicitudes y soportes 24/7 sin depender de la disponibilidad inmediata del RNDC. | Disponibilidad interna y tiempos de recepción, medidos por separado del canal. |
| MN-02 | Reducir digitación y tiempos de atención. | Tiempo activo del operador por solicitud comparado con una línea base manual; meta por acordar. |
| MN-03 | Proteger identidades, documentos y credenciales; tramitar solo operaciones autorizadas. | Casos no autorizados bloqueados y auditados en pruebas. |
| MN-04 | Informar estados reales y evitar expediciones erradas o duplicadas. | Ningún estado oficial sin evidencia; ningún duplicado en pruebas controladas. |
| MN-05 | Adaptar la integración y requisitos documentales a cambios del RNDC. | Cambios de contrato aislados y pruebas de contrato; tiempo objetivo por acordar. |
| MN-06 | Disponer de evidencias para control operativo, novedades y cierre. | Solicitudes trazables de origen a cierre. |

## 1.4 Actores y partes interesadas
| Actor | Necesidad / responsabilidad |
|---|---|
| Conductor | Solicitar, aportar documentos, confirmar datos y consultar el resultado de sus operaciones autorizadas. |
| Propietario, poseedor o tenedor | Acreditar relación con el vehículo y vinculación; puede ser la misma persona que conduce. |
| Generador de carga / remitente / destinatario | Aportar datos reales y soportes de la operación; no se presume que use la aplicación directamente. |
| Operador VIVO | Revisar excepciones, corregir información con evidencia y gestionar trámites posteriores. |
| Responsable de cumplimiento | Aprobar reglas y habilitación de operación; revisar incidencias, obligaciones y evidencias. |
| Administrador VIVO | Configurar permisos, servicios, reglas y alertas sin autorización automática para expedir. |
| WhatsApp Business Platform | Canal externo de mensajes y documentos. |
| RNDC | Sistema oficial de registro; autoridad sobre los resultados de expedición y demás procesos. |

## 1.5 Alcance y exclusiones
**Primera versión:** registro de personas y vehículos; gestión de vinculación; recepción de mensajes y soportes; extracción de candidatos de datos; validaciones, confirmación y revisión humana cuando proceda; trámites de remesas y manifiesto; entrega segura del resultado oficial; registro de novedades, cumplidos y cierre, al menos con seguimiento manual autorizado cuando no se automatice; auditoría y monitoreo.

**Fuera del alcance académico inicial:** suscripciones, pasarela de pagos y facturación comercial; flota, GPS y liquidación integral; mercado de manifiestos; habilitación administrativa en línea; automatizar todos los tipos de carga y contingencias oficiales. Las obligaciones no automatizadas deberán contar con procedimiento operativo antes de producción. En ningún caso se expide un documento real durante pruebas académicas.

## 1.6 Flujo del negocio
1. Registrar y verificar al solicitante, vehículo y vinculación aplicable.
2. Capturar una solicitud de operación real por WhatsApp y conservar los mensajes aceptados.
3. Recibir archivos (p. ej., identificaciones, factura o remisión si aplica); clasificar, verificar integridad y solicitar faltantes. La lista exacta depende de la tipología y normativa vigente.
4. Extraer candidatos de campos, revisar inconsistencias y pedir confirmación al solicitante. La extracción no autoriza ni demuestra autenticidad del documento.
5. Validar reglas, identidad, vehículo, vinculación, carga, condiciones económicas/documentales y habilitación. Si hay dudas, revisión por operador autorizado; no se omiten requisitos por aprobación manual.
6. Persistir autorización y versión de datos; tramitar los procesos previos y remesas que correspondan y después el manifiesto. Revalidar antes de cada operación oficial.
7. Si la respuesta es incierta, suspender nuevas creaciones relacionadas y conciliar de forma segura; si se confirma, conservar número y evidencia del RNDC.
8. Notificar estado real y entregar documento oficial por medio autorizado; registrar entrega aparte de expedición.
9. Registrar novedades, cumplidos, liquidación y cierre conforme a obligaciones aplicables. El responsable verifica tareas pendientes.

## 1.7 Requerimientos funcionales
Los IDs anteriores se mantienen como referencias de la nueva versión, no como equivalencias exactas con la anterior; toda la trazabilidad se actualiza en conjunto.
| ID | Requerimiento | Prioridad |
|---|---|---|
| RF-01 | Registrar y verificar conductor y propietario/tenedor. | Alta |
| RF-02 | Registrar y validar vehículo y su relación con las personas. | Alta |
| RF-03 | Registrar y comprobar vinculación vigente y tipo de operación. | Alta |
| RF-04 | Recibir solicitudes y mensajes por WhatsApp con identificador único. | Alta |
| RF-05 | Recibir, almacenar y clasificar archivos con acceso controlado. | Alta |
| RF-06 | Extraer candidatos de datos de documentos con referencia al original. | Alta |
| RF-07 | Detectar faltantes e inconsistencias y pedir corrección. | Alta |
| RF-08 | Validar identidad, vehículo, carga, vinculación y reglas vigentes. | Alta |
| RF-09 | Solicitar confirmación de datos y conservar su versión. | Alta |
| RF-10 | Gestionar revisiones humanas por personal autorizado. | Alta |
| RF-11 | Integrarse con el RNDC exclusivamente con habilitación y credenciales autorizadas. | Alta |
| RF-12 | Gestionar terceros, información previa y remesas según proceso aplicable. | Alta |
| RF-13 | Solicitar expedición del manifiesto de operaciones autorizadas. | Alta |
| RF-14 | Conciliar resultados inciertos sin reenvíos inseguros. | Alta |
| RF-15 | Obtener y entregar el resultado oficial; verificar destinatario. | Alta |
| RF-16 | Consultar estados e historial según permisos. | Alta |
| RF-17 | Gestionar seguimiento, novedades, cumplidos y cierre según obligaciones. | Alta |
| RF-18 | Auditar acciones, versiones, intentos y evidencias. | Alta |
| RF-19 | Configurar reglas versionadas con aprobación y vigencia. | Media |
| RF-20 | Gestionar servicios adicionales por suscripción legalmente viables. | Futuro, condicionado |
| RF-21 | Gestionar cobros/renovaciones de esos servicios, independientes de la expedición. | Futuro, condicionado |
| RF-22 | Monitorear integraciones, trabajos, errores y alertas. | Alta |

## 1.8 Restricciones y supuestos
| ID | Tipo | Descripción |
|---|---|---|
| RT-01 | Legal/externa | No expedir sin habilitación activa, operación real, vinculación/contrato y autorizaciones aplicables; RNDC es fuente oficial. |
| RT-02 | Externa | WhatsApp Business Platform es el canal principal; se respetan políticas y límites. |
| RT-03 | Legal | Proteger datos personales conforme a Ley 1581; definir base, finalidad, acceso, conservación y derechos. |
| RT-04 | Externa | Respetar límites RNDC; no reintentar creaciones inciertas ni inventar mecanismos de contingencia. |
| RT-05 | Diseño | Equipo inicial pequeño (supuesto de 2–4 desarrolladores, por validar); minimizar carga operativa. |
| RT-06 | Legal/comercial | Expedición gratuita; no bloquearla por suscripción, ni realizar cobros/traslados prohibidos. Revisar negocio con asesoría. |
| RT-07 | Académica | Simuladores y datos sintéticos; integración real desactivada hasta autorización verificable. |
| SP-01 | Confirmado por negocio | VIVO todavía no está habilitada; objetivo futuro de empresa transportadora. |
| SP-02 | Por validar | Contratos, tipologías, requisitos, credenciales, permisos, semántica de consulta y aceptación RNDC. |
| SP-03 | Por validar | Volúmenes, picos, tamaño documental, horarios, infraestructura y soporte. |
| SP-04 | Por validar | Política de aprobación automática, controles humanos, conservación, proveedor de extracción y viabilidad comercial. |

## 1.9 Métricas y carga de diseño
No hay históricos ni demanda contratada. Para diseñar pruebas se propone una carga de 1.500 solicitudes/día, 10–15 mensajes por solicitud, 40% concentrado en cuatro horas (150 solicitudes/hora promedio en esa franja) y ráfagas de 50 eventos simultáneos. No representan previsiones de ventas ni datos reales; el volumen y tamaño de archivos y el tiempo por extracción se calibrarán con datos sintéticos y piloto. Un RNDC caído 30 min a ese promedio acumularía unas 75 solicitudes, antes de considerar ráfagas y múltiples operaciones por solicitud.

| Indicador | Objetivo de diseño, no SLA |
|---|---|
| Recepción interna de evento ya autenticado y persistido | p95 ≤ 3 s; excluye entrega WhatsApp y descarga/extracción del archivo, que tienen métricas separadas. |
| Disponibilidad de recepción interna | ≥ 99,5% mensual, por acordar; registrar interrupciones de WhatsApp por separado. |
| Integridad | 0 solicitudes aceptadas perdidas y 0 duplicados en pruebas controladas; 0 estados de expedición sin evidencia. |
| Recuperación | Reanudar trabajos elegibles ≤ 15 min tras recuperación confirmada, no prometer finalizar todo en 15 min. |
| Seguridad | 100% de los casos no autorizados del conjunto de pruebas bloqueados y auditados. |
| Línea base pendiente | Tiempo manual/automático, tasas de corrección, porcentaje de revisión, antigüedad de cola, tiempo de expedición, entrega y cierre. |

Los objetivos se revisarán antes de compromiso contractual y no prueban funcionamiento real. Ver [referencias](../REFERENCIAS.md).

## 1.10 Precisiones operativas de la revisión
- La unidad de negocio es la operación real de transporte, no el mensaje ni el identificador de solicitud. RF-13/14 requieren detectar solicitudes distintas potencialmente referidas al mismo viaje, con regla de identidad de operación aprobada por operación y cumplimiento.
- La alta de una identidad requiere verificación y vinculación por un procedimiento autorizado. El cambio de número, la recuperación de cuenta y la revocación deben invalidar sesiones/permisos según riesgo; un WhatsApp verificado no reemplaza el control de autorización.
- Los datos restaurados de VIVO pueden ser anteriores al estado oficial del RNDC. RF-14/18 exigen bloquear creaciones hasta conciliar la ventana afectada.
- Los trabajos de documentos, notificaciones y trámites se controlan por tipo y prioridad; la recepción no depende de su finalización.
- Los procedimientos de anulación, corrección, cierre y contingencia oficial requieren contrato y reglas reales; no se inventan capacidades del RNDC. Los objetivos RTO/RPO y límites de antigúedad de cada trabajo se acuerdan con negocio. Ver [controles refinados](../05_Diseno_de_Arquitectura_ADD/5.6_Controles_de_Arquitectura.md).
