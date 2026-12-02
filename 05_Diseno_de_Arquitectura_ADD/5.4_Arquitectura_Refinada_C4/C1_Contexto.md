# C4 · Nivel 1 · Contexto

VIVO es el sistema de la futura transportadora. Los conductores no usan una aplicación propia: interactúan por **WhatsApp**. El **RNDC** es la fuente oficial de los manifiestos y la **extracción documental** solo propone datos, sin autoridad para expedir.

![C4 · Nivel 1 · Contexto](imagenes/C1_Contexto.svg)

[Ampliar diagrama](imagenes/C1_Contexto.svg)

## Elementos
| Nombre | Tipo | Responsabilidad |
| --- | --- | --- |
| Conductor / propietario | Persona | Solicita, confirma y consulta sus operaciones por WhatsApp. |
| Operador VIVO | Persona | Revisa excepciones y hace seguimiento. |
| Cumplimiento / administración | Persona | Configura reglas, permisos y habilitación. |
| VIVO | Sistema | Gestión de manifiestos electrónicos de carga por WhatsApp. |
| WhatsApp Business Platform | Sistema externo | Canal de mensajes y documentos (enlaces temporales). |
| RNDC | Sistema externo | Registro oficial de manifiestos; intermitente y con límites de uso. |
| Extracción documental (OCR/IA) | Sistema externo | Propone candidatos de datos; no tiene autoridad para expedir. |

## Relaciones
| Origen | Destino | Interacción | Interfaz |
| --- | --- | --- | --- |
| Conductor / propietario | WhatsApp Business Platform | Solicita y confirma | Chat |
| WhatsApp Business Platform | VIVO | Envía eventos firmados | HTTPS / webhook |
| VIVO | WhatsApp Business Platform | Descarga documentos y notifica | HTTPS |
| Operador VIVO | VIVO | Revisa excepciones | HTTPS |
| Cumplimiento / administración | VIVO | Configura reglas y permisos | HTTPS |
| VIVO | RNDC | Tramita y consulta | Servicio web autorizado |
| VIVO | Extracción documental (OCR/IA) | Solicita candidatos | HTTPS |
| VIVO | Operador VIVO | Alerta incidencias | Correo / chat |

---
[Volver al índice general](../../README.md)
