# C4 · Nivel 3 · API de recepción y gestión

Los componentes dentro del contenedor son módulos lógicos, no servicios independientes. Se muestran solo dependencias directas relevantes. Las interfaces y controles de concurrencia se detallan en [5.5](../5.5_Estados_Interfaces_y_Datos.md).

```mermaid
%%{init: {"theme":"base","themeVariables":{"fontFamily":"Inter, Segoe UI, Arial, sans-serif","fontSize":"14px","primaryColor":"#e8f0ff","primaryTextColor":"#16253b","primaryBorderColor":"#91add8","lineColor":"#64748b","secondaryColor":"#e7f7f4","tertiaryColor":"#f8fafc","clusterBkg":"#f8fafc","clusterBorder":"#cbd5e1"}}}%%
flowchart LR
    G["🔒 Gateway"] --> IN
    subgraph API["API | Monolito modular"]
      IN["Recepción y conversación"] --> ID["Identidad y vinculación"]
      IN --> SOL["Solicitudes y operación real"]
      SOL --> DOC["Gestión documental"]
      SOL --> AUT["Validación y autorización<br/>Reglas compartidas"]
      AUT --> ID
      SOL --> AUD["Auditoría"]
      REL["Relay de outbox<br/>Si se usa broker"]
    end
    SOL & ID & DOC & AUT & AUD --> DB[("💾 BD transaccional")]
    DOC --> OBJ[("Archivos privados")]
    REL --> DB
    REL --> Q["Broker durable opcional"]
    class G control; class IN,ID,SOL,DOC,AUT,AUD,REL,Q app; class DB,OBJ data;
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
| Gateway | Gateway / proxy | Valida firma, entrada, TLS y límites. |
| Base de datos | Relacional ACID | Estados, versiones, permisos, outbox, intentos y evidencias. |
| Almacén documental | Objetos privados | Archivos privados, cifrados y controlados. |
| Cola durable | Broker | Trabajos persistentes y DLQ; entrega al menos una vez. |
| Recepción y conversación | Componente | Verifica eventos únicos; conserva progreso. |
| Identidad y vinculación | Componente | Personas, vehículos, relaciones y vigencia. |
| Gestión documental | Componente | Metadatos, solicitudes de descarga y candidatos. |
| Validación y autorización | Componente | Reglas versionadas compartidas con el worker, permiso por operación y confirmación. |
| Gestión de solicitudes | Componente | Máquina de estados y seguimiento. |
| Auditoría | Componente | Registra decisiones y cambios protegidos. |
| Relay de outbox | Componente | Publica trabajo confirmado y tolera duplicados. |

## Relaciones
| Origen | Destino | Interacción | Interfaz |
|---|---|---|---|
| Gateway | Recepción y conversación | Enruta eventos y solicitudes | HTTPS |
| Recepción y conversación | Identidad y vinculación | Identifica solicitante | Llamada interna |
| Recepción y conversación | Gestión de solicitudes | Registra evento y captura | Llamada interna |
| Gestión de solicitudes | Gestión documental | Gestiona soportes | Llamada interna |
| Gestión de solicitudes | Validación y autorización | Evalúa versión y reglas | Llamada interna |
| Validación y autorización | Identidad y vinculación | Comprueba vigencia y permiso | Llamada interna |
| Gestión de solicitudes | Auditoría | Registra cambios | Llamada interna |
| Gestión de solicitudes | Base de datos | Persiste estado y outbox | SQL |
| Identidad y vinculación | Base de datos | Consulta identidades y vínculos | SQL |
| Gestión documental | Base de datos | Registra metadatos | SQL |
| Gestión documental | Almacén documental | Consulta archivos autorizados | API privada |
| Validación y autorización | Base de datos | Consulta reglas y guarda decisión | SQL |
| Auditoría | Base de datos | Agrega evidencia | SQL |
| Relay de outbox | Base de datos | Lee pendientes y marca confirmación | SQL |
| Relay de outbox | Cola durable | Publica trabajo | Mensajería |

## Precisiones de la vista
Gestión de solicitudes verifica la identidad de operación de transporte y posibles duplicados antes de reservar. Identidad registra vigencia y revocación. Validación y autorización consume la misma librería de reglas versionadas que el orquestador de fondo. Relay se instancia solo para la alternativa broker/outbox; si se elige tabla BD, la recepción persiste el trabajo directamente en la transacción.
