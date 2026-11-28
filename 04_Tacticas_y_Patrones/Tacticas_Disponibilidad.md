# Disponibilidad · EC-01

**Driver:** D-03. Las tácticas se seleccionan por su efecto en el escenario y no por cantidad de patrones. Ver [escenarios](../03_Escenarios_de_Atributos_de_Calidad/03_Escenarios_de_Atributos_de_Calidad.md).

```mermaid
%%{init: {"theme":"base","themeVariables":{"fontFamily":"Inter, Segoe UI, Arial, sans-serif","fontSize":"14px","primaryColor":"#e8f0ff","primaryTextColor":"#16253b","primaryBorderColor":"#91add8","lineColor":"#64748b","secondaryColor":"#e7f7f4","tertiaryColor":"#f8fafc","clusterBkg":"#f8fafc","clusterBorder":"#cbd5e1"}}}%%
flowchart TB
    Q["🎯 EC-01 Disponibilidad"] --> A["Detectar: timeout y monitoreo"] & B["Recuperar: degradación y reintento seguro"] & C["Prevenir: persistencia transaccional"]
    A --> D["Circuit Breaker"]
    B --> E["Cola de nivelación / trabajos BD"]
    C --> F["Outbox y respaldo"]
    D & E & F --> G["Recepción separada de expedición"]
    class Q app; class A,B,C,D,E,F control; class G data;
    classDef person fill:#f1f5f9,stroke:#94a3b8,color:#1e293b;
    classDef app fill:#e8f0ff,stroke:#6489d5,color:#152c56;
    classDef data fill:#e7f7f4,stroke:#5caaa1,color:#134e4a;
    classDef external fill:#f3e8ff,stroke:#b197d8,color:#3b205e;
    classDef risk fill:#fff2e8,stroke:#d99762,color:#78350f;
    classDef control fill:#e8f4ed,stroke:#6da68a,color:#14532d;
```

| ID local | Concepto | Tipo/categoría | Dónde | Mecanismo / justificación | Trade-off |
|---|---|---|---|---|---|
| T1 | Detección de excepciones y tiempo límite | Detectar | Adaptadores | Clasifica falla y resultado incierto; no confunde timeout con no ejecución. | Timeout corto aumenta casos inciertos. |
| T2 | Monitoreo y ping/eco | Detectar | Monitor y adaptador | Mide errores, latencia y antigüedad; prueba de salud solo si RNDC la autoriza. | Sondas y alertas consumen recursos; si no hay consulta segura, reanudación controlada. |
| T3 | Degradación controlada | Recuperar | API y procesador | Acepta eventos persistidos aunque RNDC falle; informa pendiente. | No garantiza expedición inmediata. |
| T4 | Reintento acotado con espera creciente | Recuperar | Procesador | Solo lectura, entrega interna idempotente o creación demostrablemente no ejecutada/externamente idempotente. | Mayor latencia; riesgo si se clasifica mal. |
| T5 | Transacciones | Prevenir | BD | Guarda ingreso y trabajo pendiente antes de confirmar. | Dependencia de la BD y contención. |
| T6 | Repuesto redundante | Recuperar | API, gateway y BD | Instancias sin estado y persistencia recuperable; dimensionar según SLO. | Costo y complejidad; no cubre fallas comunes. |
| P1 | Circuit Breaker | Patrón | Adaptador RNDC | Corta llamadas ante fallas; half-open solo con operación segura; reapertura controlada. | Calibración de umbrales. |
| P2 | Cola de nivelación de carga | Patrón | Cola/worker | Absorbe ráfagas y separa extracción de trámite oficial. | Consistencia eventual y monitoreo del atraso. |

Los IDs de esta tabla son locales al escenario (p. ej., EC-01/T1). La disponibilidad depende de toda la cadena interna; la idempotencia externa y condiciones de consulta dependen del contrato RNDC. Validar con el plan del punto 8, no declarar garantías antes de probar.

### Refinamiento
Asignar cupos por clase y preservar capacidad para descarga con expiración, trámite y conciliación. La cola durable no sustituye la disponibilidad de BD, ni la restauración consistente con el RNDC. Ver ADR-008/009 y EC-04/07.
