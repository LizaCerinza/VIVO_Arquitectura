# C4 · Nivel 2 · Contenedores

Cada contenedor es una unidad ejecutable/desplegable o un almacén, no necesariamente un contenedor Docker. La aplicación principal y el worker se ejecutan por separado. El almacén documental es nuevo respecto del diseño original.

```mermaid
%%{init: {"theme":"base","themeVariables":{"fontFamily":"Inter, Segoe UI, Arial, sans-serif","fontSize":"14px","primaryColor":"#e8f0ff","primaryTextColor":"#16253b","primaryBorderColor":"#91add8","lineColor":"#64748b","secondaryColor":"#e7f7f4","tertiaryColor":"#f8fafc","clusterBkg":"#f8fafc","clusterBorder":"#cbd5e1"}}}%%
flowchart LR
    P["👤 Conductor / propietario"] --> WA["💬 WhatsApp"]
    O["👤 Operador / cumplimiento"] --> UI
    subgraph VIVO["VIVO | Sistema de software"]
      direction TB
      G["🔒 Gateway / proxy"] --> API["API modular<br/>Recepción, reglas, estados"]
      UI["Consola web"] --> G
      API --> DB[("💾 BD relacional<br/>Estados, reglas y trabajos")]
      API --> Q["Trabajos durables<br/>Broker + outbox o tabla BD"]
      Q --> W["⚙ Worker independiente<br/>Cupos por clase y conciliación"]
      W --> DB
      W --> FS[("Almacén privado de archivos")]
      API --> FS
      API --> M["📊 Monitoreo y alertas"]
      W --> M
    end
    WA --> G
    API -. Estado de conversación .-> WA
    W -->|Medios y notificación| WA
    W -->|Trámite autorizado| RN["RNDC"]
    W -->|Candidatos, sin permisos| OCR["OCR / IA opcional"]
    M --> O
    class P,O person; class G,API,UI,W,Q app; class DB,FS data; class M control; class WA,RN,OCR external;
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
| Gateway | Gateway / proxy | Valida firma, entrada, TLS y límites. |
| API de recepción y gestión | Aplicación web | Monolito modular: identidad, vinculación, solicitud, validación y auditoría. |
| Consola operativa | SPA web | Revisión, seguimiento y configuración autorizada. |
| Procesador de fondo | Worker separado | Descarga/extracción, trámites, conciliación y notificaciones; cupos por clase. |
| Base de datos | Relacional ACID | Estados, versiones, permisos, outbox, intentos y evidencias. |
| Almacén documental | Objetos privados | Archivos privados, cifrados y controlados. |
| Cola durable | Broker | Alternativa broker con DLQ y entrega al menos una vez; tabla BD como alternativa condicionada. |
| Monitor y alertas | Observabilidad | Métricas, circuitos, trabajos y alertas sin datos personales. |

## Relaciones
| Origen | Destino | Interacción | Interfaz |
|---|---|---|---|
| Conductor / propietario | WhatsApp Business Platform | Solicita y confirma | Chat |
| Operador VIVO | Consola operativa | Revisa excepciones | HTTPS |
| Responsable de cumplimiento / administrador | Consola operativa | Administra reglas y permisos | HTTPS |
| WhatsApp Business Platform | Gateway | Envía eventos firmados | HTTPS |
| Consola operativa | Gateway | Consulta y modifica según permiso | HTTPS/JSON |
| Gateway | API de recepción y gestión | Enruta entrada verificada | HTTPS/JSON |
| API de recepción y gestión | Base de datos | Persiste estado, evidencia y outbox | SQL |
| API de recepción y gestión | Almacén documental | Consulta soportes autorizados | API privada |
| API de recepción y gestión | Cola durable | Publica trabajos del outbox | Mensajería |
| API de recepción y gestión | WhatsApp Business Platform | Responde estado de conversación | HTTPS |
| Procesador de fondo | Cola durable | Consume trabajos | Mensajería |
| Procesador de fondo | Base de datos | Reserva, revalida y actualiza estado | SQL |
| Procesador de fondo | Almacén documental | Guarda y obtiene soportes | API privada |
| Procesador de fondo | Extracción documental (opcional) | Extrae candidatos si está autorizado | Adaptador |
| Procesador de fondo | RNDC | Tramita y consulta solo con permiso | Servicio web autorizado |
| Procesador de fondo | WhatsApp Business Platform | Descarga medios y notifica | HTTPS |
| API de recepción y gestión | Monitor y alertas | Envía métricas y alertas | Telemetría |
| Procesador de fondo | Monitor y alertas | Reporta errores y pendientes | Telemetría |
| Monitor y alertas | Operador VIVO | Alerta incidencias | Canal operativo |

## Precisiones de la vista
El broker y el outbox representan la alternativa objetivo condicionada a comparación con tabla BD; no se despliegan ambas alternativas necesariamente. El worker asigna cupos por clase, y API/worker comparten una librería de reglas versionadas (no un servicio remoto nuevo). La respuesta de recepción HTTP no espera respuestas del RNDC ni de WhatsApp; las notificaciones que requieran llamada externa se difieren. Ver [controles](../5.6_Controles_de_Arquitectura.md).
