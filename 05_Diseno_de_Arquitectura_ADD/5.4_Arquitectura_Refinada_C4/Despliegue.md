# Vista de despliegue complementaria

```mermaid
flowchart LR
    WA[WhatsApp] --> G[Gateway redundante candidato]
    OP[Consola / personal] --> G
    G --> A1[API instancia 1]
    G --> A2[API instancia 2]
    A1 --> DB[(BD transaccional)]
    A2 --> DB
    A1 --> Q[(Cola durable)]
    A2 --> Q
    Q --> W[Worker]
    W --> DB
    W --> O[(Objetos privados)]
    W --> RN[RNDC]
    W --> WA
    DB --> BK[Backup cifrado y restauración]
    O --> BK
    A1 --> M[Monitor]
    A2 --> M
    W --> M
```

Topología propuesta; no define proveedor, región ni SLA. Separar red pública y privada, secretos y ambientes. Gateway, BD y almacenamiento requieren análisis propio de fallas; el broker no sustituye backup. Si falla BD, no se confirma recepción. Si falla broker, el outbox conserva trabajos. Si falla WhatsApp, se registra indisponibilidad del canal; no se promete recepción extremo a extremo. Si falla RNDC, se conserva recepción y no se expide. RTO/RPO pendientes de acuerdo. VAL-04, VAL-08 y VAL-09 validarán el diseño antes de dimensionarlo.
