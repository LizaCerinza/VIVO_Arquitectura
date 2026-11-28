# 1. Contexto del problema

## 1.1 Necesidad del negocio y estado actual
VIVO busca facilitar el transporte público terrestre de carga a conductores y propietarios de vehículos mediante WhatsApp. En el proceso manual, el conductor comunica los datos del viaje y reúne soportes antes de que una empresa transportadora habilitada tramite el manifiesto electrónico de carga. Los mensajes dispersos, la digitación repetida y la falta de claridad del estado generan errores, esperas y consultas adicionales. La línea base manual se utiliza como referencia a medir durante el piloto.

VIVO pretende operar como su propia empresa transportadora. La habilitación ante el Ministerio de Transporte es una condición de entrada a producción. No es una plataforma SaaS multiempresa ni un revendedor de documentos. La empresa habilitada responde por la operación y la expedición a través del Registro Nacional de Despachos de Carga (RNDC); VIVO no sustituye al RNDC ni crea documentos oficiales por sí sola.

El contexto normativo de la propuesta se basa en el Decreto 1079 de 2015, su modificación por el Decreto 1017 de 2025 y la documentación RNDC. Se considera la habilitación, la vinculación contractual, la tipología de transporte, la gratuidad del manifiesto y las restricciones a cobros y descuentos. Los servicios adicionales por suscripción se excluyen del núcleo y requieren revisión jurídica. Las obligaciones no desaparecen al automatizar el proceso. Ver [referencias F1–F4](../REFERENCIAS.md).

## 1.2 Problema de arquitectura
¿Cómo recibir, validar y tramitar solicitudes de manifiestos de operaciones reales de transporte vinculadas a VIVO mediante WhatsApp, de manera disponible, segura y verificable, sin perder información ni duplicar operaciones oficiales ante fallas del RNDC, y sin permitir expediciones con datos incompletos o identidades no autorizadas?

## 1.3 Metas de negocio
| ID | Meta | Indicador |
| --- | --- | --- |
| MN-01 | Recibir solicitudes y soportes 24/7 sin depender de la disponibilidad inmediata del RNDC. | Disponibilidad y tiempo de recepción internos, separados del canal. |
| MN-02 | Reducir digitación y tiempos de atención. | Tiempo activo del operador por solicitud frente a línea base manual. |
| MN-03 | Proteger identidades, documentos y credenciales; tramitar solo operaciones autorizadas. | Casos no autorizados bloqueados y auditados. |
| MN-04 | Informar estados reales y evitar expediciones erradas o duplicadas. | Cero estados oficiales sin evidencia y cero duplicados en pruebas controladas. |
| MN-05 | Adaptar la integración y los requisitos documentales a cambios RNDC. | Cambios aislados y pruebas de contrato. |
| MN-06 | Disponer de evidencias para control operativo, novedades y cierre. | Solicitudes trazables de origen a cierre. |

## 1.4 Actores y partes interesadas
| Actor | Responsabilidad |
| --- | --- |
| Conductor | Solicita, aporta documentos, confirma datos y consulta sus operaciones autorizadas. |
| Propietario, poseedor o tenedor | Acredita relación con vehículo y vinculación; puede ser el conductor. |
| Generador de carga / remitente / destinatario | Aportan datos reales y soportes; no necesariamente usan la aplicación. |
| Operador VIVO | Revisa excepciones, corrige información con evidencia y gestiona trámites posteriores. |
| Responsable de cumplimiento | Aprueba reglas y habilitación; revisa incidencias y evidencias. |
| Administrador VIVO | Configura permisos, reglas, servicios y alertas; no obtiene permiso automático de expedición. |
| WhatsApp Business Platform | Canal externo de mensajes y documentos. |
| RNDC | Sistema oficial de registro y autoridad sobre resultados. |

## 1.5 Alcance y exclusiones
**Primera versión:** alta y verificación de personas y vehículos; vinculación; recepción de mensajes y soportes; extracción asistida; validaciones, confirmación, revisión humana, remesas y manifiesto; entrega segura; novedades, cumplidos y cierre mediante automatización o procedimiento manual autorizado; auditoría y monitoreo.

**Fuera del alcance:** suscripciones y pagos; gestión integral de flota, GPS y liquidación; mercado de manifiestos; habilitación administrativa en línea; automatización de todos los tipos de carga y contingencias. Las obligaciones no automatizadas deben cubrirse mediante procedimientos operativos aprobados antes de producción. Las pruebas académicas emplean datos sintéticos y simulador.

## 1.6 Flujo del negocio
1. Registrar y verificar al solicitante, vehículo y vinculación aplicable. Los cambios de número o recuperación de cuenta requieren verificación independiente y revocación de sesiones según riesgo.
2. Capturar solicitud de operación real por WhatsApp y persistir eventos aceptados. Detectar coincidencias con otras solicitudes del mismo viaje.
3. Descargar y clasificar soportes (identificaciones, factura o remisión cuando apliquen); validar archivo y pedir faltantes.
4. Extraer candidatos, revisar inconsistencias y pedir confirmación; el OCR no acredita autenticidad ni autoriza.
5. Validar reglas, identidad, vehículo, vinculación, carga, condiciones económicas/documentales y habilitación. Las dudas pasan a un operador autorizado; no se omiten requisitos por aprobación manual.
6. Persistir autorización y versión de datos; tramitar etapas previas y remesas y luego manifiesto. Revalidar antes de cada acción.
7. Ante respuesta incierta, suspender nuevas creaciones de la operación y conciliar. Conservar número y evidencia verificables al confirmar.
8. Notificar estado real y entregar documento al destinatario autorizado; registrar entrega aparte de expedición.
9. Gestionar novedades, cumplidos y cierre conforme a obligaciones aplicables. Si hay restauración de datos, conciliar la ventana afectada antes de reactivar creaciones.

## 1.7 Requerimientos funcionales
| ID | Requerimiento | Prioridad |
| --- | --- | --- |
| RF-01 | Registrar y verificar conductor y propietario/tenedor. | Alta |
| RF-02 | Registrar y validar vehículo y su relación con personas. | Alta |
| RF-03 | Registrar y comprobar vinculación vigente y tipo de operación. | Alta |
| RF-04 | Recibir solicitudes y mensajes por WhatsApp con identificador único. | Alta |
| RF-05 | Recibir, almacenar y clasificar archivos con acceso controlado. | Alta |
| RF-06 | Extraer candidatos de datos con referencia al original. | Alta |
| RF-07 | Detectar faltantes e inconsistencias y pedir corrección. | Alta |
| RF-08 | Validar identidad, vehículo, carga, vinculación y reglas vigentes. | Alta |
| RF-09 | Solicitar confirmación de datos y conservar su versión. | Alta |
| RF-10 | Gestionar revisiones humanas por personal autorizado. | Alta |
| RF-11 | Integrarse con RNDC exclusivamente con habilitación y credenciales autorizadas. | Alta |
| RF-12 | Gestionar terceros, información previa y remesas según proceso aplicable. | Alta |
| RF-13 | Solicitar expedición del manifiesto de operaciones autorizadas, con identidad de negocio estable. | Alta |
| RF-14 | Conciliar resultados inciertos, sin reenvíos inseguros; conciliar tras restauración. | Alta |
| RF-15 | Obtener y entregar resultado oficial; verificar destinatario. | Alta |
| RF-16 | Consultar estados e historial según permisos. | Alta |
| RF-17 | Gestionar seguimiento, novedades, cumplidos y cierre según obligaciones. | Alta |
| RF-18 | Auditar acciones, versiones, intentos y evidencias. | Alta |
| RF-19 | Configurar reglas versionadas con aprobación y vigencia. | Media |
| RF-20 | Gestionar servicios adicionales por suscripción legalmente viables. | Futuro, condicionado |
| RF-21 | Gestionar cobros y renovaciones de esos servicios, independientes de la expedición. | Futuro, condicionado |
| RF-22 | Monitorear integraciones, trabajos, errores y alertas. | Alta |

## 1.8 Restricciones y supuestos
| ID | Tipo | Descripción |
| --- | --- | --- |
| RT-01 | Legal / externa | Solo expedir con habilitación activa, operación real, vínculo y autorizaciones aplicables; RNDC es fuente oficial. |
| RT-02 | Externa | WhatsApp Business Platform como canal principal; respetar políticas y límites. |
| RT-03 | Legal | Proteger datos personales; definir finalidad, acceso, conservación y derechos. |
| RT-04 | Externa | Respetar límites RNDC; no repetir creaciones inciertas ni inventar contingencias. |
| RT-05 | Diseño | Equipo inicial de 2–4 desarrolladores como supuesto de dimensionamiento. |
| RT-06 | Legal / comercial | Expedición gratuita, no condicionada a suscripciones ni cobros prohibidos. |
| RT-07 | Académica | Simuladores y datos sintéticos; integración real desactivada hasta autorización. |
| SP-01 | Negocio | Futura transportadora; habilitación requerida para operación real. |
| SP-02 | Externa | Contrato, tipologías, credenciales, permisos y semántica RNDC son entradas de la implementación. |
| SP-03 | Carga | Volúmenes, picos, tamaños de archivos, infraestructura y soporte se calibran en piloto. |
| SP-04 | Operación | Política de aprobación, retención, proveedor de extracción y modelo comercial sujetos a aprobación del negocio. |

## 1.9 Métricas y carga de diseño
Carga sintética de referencia: 1.500 solicitudes/día; 10–15 mensajes por solicitud; 40% concentrado en cuatro horas (150 solicitudes/hora promedio); ráfagas de 50 eventos simultáneos. Una caída de RNDC de 30 minutos acumularía aproximadamente 75 solicitudes a ese promedio, antes de considerar ráfagas o múltiples etapas. No son datos de demanda real ni previsiones comerciales.

| Indicador | Objetivo de diseño |
| --- | --- |
| Recepción interna autenticada y persistida | p95 ≤ 3 s; excluye WhatsApp y descarga/extracción. |
| Disponibilidad interna | ≥ 99,5% mensual como objetivo; medir canal por separado. |
| Integridad | 0 eventos aceptados perdidos, 0 duplicados y 0 estados oficiales sin evidencia en pruebas controladas. |
| Recuperación | Comenzar reanudación de trabajos elegibles ≤ 15 min tras recuperación confirmada, no finalizar todos. |
| Seguridad | 100% de casos negativos del conjunto de prueba bloqueados y auditados. |
| Mediciones de piloto | Tiempo manual y automático, correcciones, revisión, edad de trabajos, expedición, entrega, cierre, RTO/RPO y costos. |

Los criterios son hipótesis de diseño, no SLA ni resultados operativos. Los objetivos RTO de recepción/reactivación y RPO se fijan con el negocio según el impacto de interrupción y pérdida de datos.

---
[Volver al índice general](../README.md)
