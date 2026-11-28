# Vista de despliegue complementaria

```mermaid
%%{init: {"theme":"base","themeVariables":{"fontFamily":"Inter, Segoe UI, Arial, sans-serif","fontSize":"14px","primaryColor":"#e8f0ff","primaryTextColor":"#16253b","primaryBorderColor":"#91add8","lineColor":"#64748b","secondaryColor":"#e7f7f4","tertiaryColor":"#f8fafc","clusterBkg":"#f8fafc","clusterBorder":"#cbd5e1"}}}%%
flowchart LR
    WA["💬 WhatsApp"] --> G["Gateway redundante candidato"]
    UI["Consola"] --> G
    subgraph VIVO["Zona de ejecución"]
      G --> A1["API instancia 1"] & A2["API instancia 2"]
      A1 & A2 --> DB[("BD transaccional<br/>HA por validar")]
      A1 & A2 --> Q["Trabajos durables"]
      Q --> W["Worker<br/>Cupos por clase"]
      W --> DB
      W --> OBJ[("Objetos privados")]
      A1 & A2 & W --> M["📊 Monitoreo"]
      DB & OBJ --> BK["Respaldo cifrado"]
      BK -. Restauración .-> REC["🔒 Modo recuperación<br/>Conciliar antes de crear"]
      REC -. Control .-> W
    end
    W --> RN["RNDC"]
    W --> WA
    class G,A1,A2,Q,W app; class DB,OBJ,BK data; class M control; class REC risk; class WA,RN external;
    classDef person fill:#f1f5f9,stroke:#94a3b8,color:#1e293b;
    classDef app fill:#e8f0ff,stroke:#6489d5,color:#152c56;
    classDef data fill:#e7f7f4,stroke:#5caaa1,color:#134e4a;
    classDef external fill:#f3e8ff,stroke:#b197d8,color:#3b205e;
    classDef risk fill:#fff2e8,stroke:#d99762,color:#78350f;
    classDef control fill:#e8f4ed,stroke:#6da68a,color:#14532d;
```


Topología propuesta; no define proveedor, región ni SLA. Separar red pública y privada, secretos y ambientes. Gateway, BD y almacenamiento requieren análisis propio de fallas; el broker no sustituye backup. Si falla BD, no se confirma recepción. Si falla broker, el outbox conserva trabajos. Si falla WhatsApp, se registra indisponibilidad del canal; no se promete recepción extremo a extremo. Si falla RNDC, se conserva recepción y no se expide. RTO/RPO pendientes de acuerdo. VAL-04, VAL-08 y VAL-09 validarán el diseño antes de dimensionarlo.

La redundancia de API no sustituye redundancia y restauración de BD/objetos. El modo de recuperación es un control de operación del worker, no un nuevo servicio obligatorio. Los RTO de recepción y de reactivación oficial se miden por separado; la segunda exige conciliación. Ver [ADR-008](../../06_Decisiones_de_Arquitectura_ADR/ADR-008_Recuperacion_con_conciliacion.md).
