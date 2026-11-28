# EC-04 | Recuperabilidad ante restauración antigua

**Drivers:** D-01/D-03. **Origen:** MN-01/04, RF-14/18, R-04/14.

```mermaid
%%{init: {"theme":"base","themeVariables":{"fontFamily":"Inter, Segoe UI, Arial, sans-serif","fontSize":"14px","primaryColor":"#e8f0ff","primaryTextColor":"#16253b","primaryBorderColor":"#91add8","lineColor":"#64748b","secondaryColor":"#e7f7f4","tertiaryColor":"#f8fafc","clusterBkg":"#f8fafc","clusterBorder":"#cbd5e1"}}}%%
flowchart LR
    A["💾 Respaldo antiguo"] --> B["🔒 Bloquear creaciones"] --> C["Reconstruir ventana afectada"] --> D{"Evidencia suficiente?"}
    D -->|Si| E["Conciliar y aprobar reactivación"]
    D -->|No| F["Mantener bloqueo y escalar"]
    class A data; class B,F risk; class C,D app; class E control;
    classDef person fill:#f1f5f9,stroke:#94a3b8,color:#1e293b;
    classDef app fill:#e8f0ff,stroke:#6489d5,color:#152c56;
    classDef data fill:#e7f7f4,stroke:#5caaa1,color:#134e4a;
    classDef external fill:#f3e8ff,stroke:#b197d8,color:#3b205e;
    classDef risk fill:#fff2e8,stroke:#d99762,color:#78350f;
    classDef control fill:#e8f4ed,stroke:#6da68a,color:#14532d;
```

| Parte | Definición |
|---|---|
| Fuente del estímulo | Equipo de operación |
| Estímulo | Se restaura una copia anterior a una expedición confirmada fuera de VIVO. |
| Artefacto | BD, archivos, outbox, worker y conciliador. |
| Ambiente | Simulación, servicios internos recuperados; RNDC simulado conserva el efecto. |
| Respuesta | Mantener modo solo recepción/consulta local cuando sea seguro; bloquear creaciones; reconstruir ventana de operaciones desde evidencias y consultas permitidas, conciliar y aprobar reactivación. Si no hay evidencia concluyente, mantener bloqueo. |
| Medida de respuesta | 0 nuevas creaciones de operaciones inciertas; 0 estados oficiales sin evidencia; 100% de casos sembrados en la ventana de prueba revisados; medir RTO/RPO por separado, metas por acordar. |

**Validación propuesta:** VAL-04/09/15. No se han ejecutado pruebas. Los valores de diseño no representan SLA.
