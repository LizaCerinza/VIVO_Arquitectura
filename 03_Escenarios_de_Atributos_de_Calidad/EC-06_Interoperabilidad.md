# EC-06 | Interoperabilidad ante cambio de contrato

**Drivers:** D-05. **Origen:** MN-05, RF-11/19, R-10.

```mermaid
%%{init: {"theme":"base","themeVariables":{"fontFamily":"Inter, Segoe UI, Arial, sans-serif","fontSize":"14px","primaryColor":"#e8f0ff","primaryTextColor":"#16253b","primaryBorderColor":"#91add8","lineColor":"#64748b","secondaryColor":"#e7f7f4","tertiaryColor":"#f8fafc","clusterBkg":"#f8fafc","clusterBorder":"#cbd5e1"}}}%%
flowchart LR
    A["📦 Contrato cambiado"] --> B["Pruebas con simulador"] --> C{"Compatible?"}
    C -->|Si| D["Despliegue controlado"]
    C -->|No| E["Bloquear y ajustar adaptador"] --> B
    class A external; class B,C app; class D control; class E risk;
    classDef person fill:#f1f5f9,stroke:#94a3b8,color:#1e293b;
    classDef app fill:#e8f0ff,stroke:#6489d5,color:#152c56;
    classDef data fill:#e7f7f4,stroke:#5caaa1,color:#134e4a;
    classDef external fill:#f3e8ff,stroke:#b197d8,color:#3b205e;
    classDef risk fill:#fff2e8,stroke:#d99762,color:#78350f;
    classDef control fill:#e8f4ed,stroke:#6da68a,color:#14532d;
```

| Parte | Definición |
|---|---|
| Fuente del estímulo | Proveedor de integración / RNDC |
| Estímulo | Publica una versión incompatible del contrato o modifica un código de respuesta. |
| Artefacto | Adaptador, contratos internos, simulador y pipeline. |
| Ambiente | Antes de desplegar; sin llamadas oficiales. |
| Respuesta | Ejecutar pruebas de contrato; aislar traducción en adaptador; bloquear activación del nuevo contrato si falla; revisar reglas y compatibilidad con trabajos existentes. |
| Medida de respuesta | 100% de casos de incompatibilidad sembrados detectados; 0 llamadas reales en prueba; medir cambios requeridos fuera del adaptador y tiempo de ajuste, umbrales por acordar. |

**Validación propuesta:** VAL-06/09. No se han ejecutado pruebas. Los valores de diseño no representan SLA.
