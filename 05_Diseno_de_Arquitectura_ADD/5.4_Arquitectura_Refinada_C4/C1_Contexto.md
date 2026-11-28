# C4 · Nivel 1 · Contexto

VIVO es el sistema de la futura transportadora. La extracción externa es opcional y carece de autoridad para expedir.

![C4 · Nivel 1 · Contexto](imagenes/C1_Contexto.svg)

[Ampliar diagrama SVG](imagenes/C1_Contexto.svg)

## Elementos
| Nombre | Tipo | Responsabilidad |
| --- | --- | --- |
| Conductor / propietario | Persona | Solicita, confirma y consulta sus operaciones. |
| Operador VIVO | Persona | Revisa excepciones y seguimiento. |
| Cumplimiento / administración | Persona | Configura reglas, permisos y habilitación. |
| WhatsApp Business Platform | Sistema externo | Canal de mensajes y medios. |
| RNDC | Sistema externo | Fuente oficial de resultados. |
| Extracción documental | Sistema externo | OCR/IA de candidatos, opcional, sin autoridad. |
| VIVO | Sistema / aplicación / módulo | Gestión de operaciones reales de transporte. |

## Relaciones
| Origen | Destino | Interacción | Interfaz |
| --- | --- | --- | --- |
| Conductor / propietario | WhatsApp Business Platform | Solicita y confirma | Chat |
| WhatsApp Business Platform | VIVO | Envía eventos y medios | HTTPS |
| VIVO | WhatsApp Business Platform | Notifica y entrega | HTTPS |
| Operador VIVO | VIVO | Revisa excepciones | HTTPS |
| Cumplimiento / administración | VIVO | Controla reglas y permisos | HTTPS |
| VIVO | RNDC | Tramita y consulta | Servicio web autorizado |
| VIVO | Extracción documental | Solicita candidatos | Adaptador opcional |

---
[Volver al índice general](../../README.md)
