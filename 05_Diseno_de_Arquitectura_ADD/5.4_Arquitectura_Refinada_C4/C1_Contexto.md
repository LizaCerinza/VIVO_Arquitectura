# C4 · Nivel 1 · Contexto

VIVO es el software de la futura transportadora, no un intermediario para empresas ajenas. La extracción externa es opcional y solo se activa después de validar privacidad y condiciones del proveedor.

```mermaid
%%{init: {"theme":"base","themeVariables":{"fontFamily":"Inter, Segoe UI, Arial, sans-serif","fontSize":"14px","primaryColor":"#e8f0ff","primaryTextColor":"#16253b","primaryBorderColor":"#91add8","lineColor":"#64748b","secondaryColor":"#e7f7f4","tertiaryColor":"#f8fafc","clusterBkg":"#f8fafc","clusterBorder":"#cbd5e1"}}}%%
flowchart LR
    P["👤 Conductor / propietario"] -->|Solicita y confirma| WA["💬 WhatsApp Business"]
    O["👤 Operador VIVO"] -->|Revisa y gestiona| V["VIVO<br/>Plataforma de la transportadora"]
    S["👤 Cumplimiento / administrador"] -->|Controla permisos y reglas| V
    WA -->|Eventos y medios| V
    V -->|Estado y resultado| WA
    V -->|Trámites y consultas autorizados| RN["RNDC<br/>Sistema oficial"]
    V -->|Extracción opcional| OCR["OCR / IA<br/>Candidatos de datos"]
    class P,O,S person; class V app; class WA,RN,OCR external;
    classDef person fill:#f1f5f9,stroke:#94a3b8,color:#1e293b;
    classDef app fill:#e8f0ff,stroke:#6489d5,color:#152c56;
    classDef data fill:#e7f7f4,stroke:#5caaa1,color:#134e4a;
    classDef external fill:#f3e8ff,stroke:#b197d8,color:#3b205e;
    classDef risk fill:#fff2e8,stroke:#d99762,color:#78350f;
    classDef control fill:#e8f4ed,stroke:#6da68a,color:#14532d;
```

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
