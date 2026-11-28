# EC-05 | Trazabilidad de una operación

**Drivers:** D-04. **Origen:** MN-06, RF-16/18/22, R-07/13.

```mermaid
%%{init: {"theme":"base","themeVariables":{"fontFamily":"Inter, Segoe UI, Arial, sans-serif","fontSize":"14px","primaryColor":"#e8f0ff","primaryTextColor":"#16253b","primaryBorderColor":"#91add8","lineColor":"#64748b","secondaryColor":"#e7f7f4","tertiaryColor":"#f8fafc","clusterBkg":"#f8fafc","clusterBorder":"#cbd5e1"}}}%%
flowchart LR
    A["👤 Cumplimiento"] --> B["🔒 Autorización"] --> C["Correlación de operación"]
    C --> D["Datos y reglas versionadas"] & E["Intentos y resultados"] & F["Entrega y auditoría"]
    D & E & F --> G["Historia verificable"]
    class A person; class B,G control; class C app; class D,E,F data;
    classDef person fill:#f1f5f9,stroke:#94a3b8,color:#1e293b;
    classDef app fill:#e8f0ff,stroke:#6489d5,color:#152c56;
    classDef data fill:#e7f7f4,stroke:#5caaa1,color:#134e4a;
    classDef external fill:#f3e8ff,stroke:#b197d8,color:#3b205e;
    classDef risk fill:#fff2e8,stroke:#d99762,color:#78350f;
    classDef control fill:#e8f4ed,stroke:#6da68a,color:#14532d;
```

| Parte | Definición |
|---|---|
| Fuente del estímulo | Responsable de cumplimiento autorizado |
| Estímulo | Solicita reconstruir la historia de una operación con cambios, autorizaciones e intentos. |
| Artefacto | Auditoría, BD, referencias de evidencias y consola. |
| Ambiente | Operación normal; datos sintéticos, versiones anteriores disponibles. |
| Respuesta | Consultar por identificador de negocio y correlación, reconstruir datos/reglas vigentes, identidad, permiso, estados, intentos, resultado y entrega; impedir acceso ajeno. |
| Medida de respuesta | 100% de eventos requeridos del conjunto de prueba reconstruidos; 0 exposiciones ajenas; medir tiempo de reconstrucción y acordar umbral. |

**Validación propuesta:** VAL-03/13. No se han ejecutado pruebas. Los valores de diseño no representan SLA.
