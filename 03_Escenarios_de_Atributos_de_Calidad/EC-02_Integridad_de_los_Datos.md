# EC-02 · Integridad ante resultado incierto de expedición

**Driver:** D-01. **Origen:** MN-04, RF-08/12/13/14/18.

```mermaid
%%{init: {"theme":"base","themeVariables":{"fontFamily":"Inter, Segoe UI, Arial, sans-serif","fontSize":"14px","primaryColor":"#e8f0ff","primaryTextColor":"#16253b","primaryBorderColor":"#91add8","lineColor":"#64748b","secondaryColor":"#e7f7f4","tertiaryColor":"#f8fafc","clusterBkg":"#f8fafc","clusterBorder":"#cbd5e1"}}}%%
flowchart LR
    A["Operación autorizada"] --> B["💾 Registrar intento antes de enviar"] --> C["RNDC"] --> D{"Respuesta verificable?"}
    D -->|Si| E["Guardar evidencia y estado"]
    D -->|No| F["🔒 Bloquear nueva creación"] --> G["Consultar o revisar"]
    G -->|Confirmada| E
    G -->|Incierta| H["Escalar sin reenviar"]
    class A,B data; class C external; class D,G app; class E control; class F,H risk;
    classDef person fill:#f1f5f9,stroke:#94a3b8,color:#1e293b;
    classDef app fill:#e8f0ff,stroke:#6489d5,color:#152c56;
    classDef data fill:#e7f7f4,stroke:#5caaa1,color:#134e4a;
    classDef external fill:#f3e8ff,stroke:#b197d8,color:#3b205e;
    classDef risk fill:#fff2e8,stroke:#d99762,color:#78350f;
    classDef control fill:#e8f4ed,stroke:#6da68a,color:#14532d;
```

| Parte | Definición |
|---|---|
| Fuente del estímulo | RNDC o red |
| Estímulo | Se pierde la respuesta tras enviar una creación oficial. |
| Artefacto | Orquestador, adaptador RNDC y persistencia de operaciones. |
| Ambiente | Solicitud autorizada, remesas previas verificadas y operación en trámite. |
| Respuesta | Marcar resultado incierto y conservar referencia/intento; bloquear nueva creación. Consultar usando mecanismo oficial confirmado; si existe resultado verificable, registrar número y evidencia; si sigue incierto, revisión manual sin reenvío. Solo se habilita otro intento con evidencia autorizada de no ejecución o idempotencia externa probada. |
| Medida de respuesta | 0 duplicados y 0 estados Emitida sin evidencia en casos de prueba; 100% de intentos auditados; asignar a conciliación/revisión ≤ 30 min (objetivo de diseño, no resolución oficial). |

**Validación propuesta:** VAL-02, VAL-05, VAL-06. No se han ejecutado pruebas. Los tiempos son umbrales iniciales por validar con operación. Ver [referencias del curso](../REFERENCIAS.md).

**Refinamiento:** incluir solicitudes con IDs diferentes que representan la misma operación (VAL-11), y la restauración de estado antiguo (EC-04/VAL-15). Una clave por solicitud/etapa/versión no resuelve por sí sola duplicidad del negocio.
