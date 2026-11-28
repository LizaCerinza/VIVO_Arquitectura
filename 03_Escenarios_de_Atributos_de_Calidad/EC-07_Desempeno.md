# EC-07 | Desempeño ante extracción lenta

**Drivers:** D-03/D-05. **Origen:** MN-01/02, RF-05/06/22, R-05/16/17.

```mermaid
%%{init: {"theme":"base","themeVariables":{"fontFamily":"Inter, Segoe UI, Arial, sans-serif","fontSize":"14px","primaryColor":"#e8f0ff","primaryTextColor":"#16253b","primaryBorderColor":"#91add8","lineColor":"#64748b","secondaryColor":"#e7f7f4","tertiaryColor":"#f8fafc","clusterBkg":"#f8fafc","clusterBorder":"#cbd5e1"}}}%%
flowchart LR
    A["💬 Ráfaga de mensajes"] --> B["API y persistencia"] --> C["Trabajos por clase"]
    C --> D["Descarga y extracción limitada"]
    C --> E["Trámite y conciliación reservados"]
    C --> F["Notificación"]
    D --> G["📊 Antigúedad y capacidad"]
    E --> G
    F --> G
    class A external; class B,C app; class D,E,F control; class G data;
    classDef person fill:#f1f5f9,stroke:#94a3b8,color:#1e293b;
    classDef app fill:#e8f0ff,stroke:#6489d5,color:#152c56;
    classDef data fill:#e7f7f4,stroke:#5caaa1,color:#134e4a;
    classDef external fill:#f3e8ff,stroke:#b197d8,color:#3b205e;
    classDef risk fill:#fff2e8,stroke:#d99762,color:#78350f;
    classDef control fill:#e8f4ed,stroke:#6da68a,color:#14532d;
```

| Parte | Definición |
|---|---|
| Fuente del estímulo | Solicitantes y proveedor de extracción |
| Estímulo | Se reciben ráfagas de eventos y archivos mientras el extractor se demora o falla. |
| Artefacto | API, BD, cola o tabla de trabajos, worker y almacén. |
| Ambiente | Carga sintética propuesta: 50 eventos simultáneos y mezcla de documentos y trámites; RNDC simulado disponible. |
| Respuesta | Persistir eventos, separar cupos por tipo de trabajo, priorizar descarga con vencimiento y trámite autorizado, aplicar tiempos límite y alertar sobre antigúedad; evitar inanición de otras clases. |
| Medida de respuesta | p95 de recepción interna <= 3 s (objetivo existente); 0 eventos aceptados perdidos; medir p95 por clase, tasa, antigúedad, CPU/BD y costo; definir umbrales de trámite con negocio. |

**Validación propuesta:** VAL-08/12/14. No se han ejecutado pruebas. Los valores de diseño no representan SLA.
