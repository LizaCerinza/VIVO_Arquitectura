# C4 · Nivel 1 · Contexto

VIVO es el software de la futura transportadora, no un intermediario para empresas ajenas. La extracción externa es opcional y solo se activa después de validar privacidad y condiciones del proveedor.

![C4 · Nivel 1 · Contexto](imagenes/C1_Contexto.svg)

## Elementos
| Nombre | Tipo | Responsabilidad |
|---|---|---|
| Conductor / propietario | Persona | Solicita, confirma y consulta operaciones autorizadas. |
| Operador VIVO | Persona | Revisa excepciones y seguimiento. |
| Responsable de cumplimiento / administrador | Persona | Configura reglas y permisos; controla habilitación. |
| WhatsApp Business Platform | Sistema externo | Canal externo de mensajes y medios. |
| RNDC | Sistema externo | Sistema oficial de registro de operaciones. |
| Extracción documental (opcional) | Sistema externo | OCR/IA de candidatos; sin autoridad ni credenciales RNDC. |
| VIVO | Sistema de software | Gestiona operaciones de transporte y trámites autorizados. |

## Relaciones
| Origen | Destino | Interacción | Interfaz |
|---|---|---|---|
| Conductor / propietario | WhatsApp Business Platform | Solicita y confirma | Chat |
| WhatsApp Business Platform | VIVO | Entrega mensajes y medios | HTTPS |
| VIVO | WhatsApp Business Platform | Notifica estado y resultado | HTTPS |
| Operador VIVO | VIVO | Revisa y gestiona excepciones | HTTPS |
| Responsable de cumplimiento / administrador | VIVO | Controla permisos y reglas | HTTPS |
| VIVO | RNDC | Tramita y consulta | Servicio web |
| VIVO | Extracción documental (opcional) | Extrae candidatos opcionalmente | Adaptador |
