# Integridad de los datos · EC-02

**Driver:** D-01. Las tácticas se seleccionan por su efecto en el escenario y no por cantidad de patrones. Ver [escenarios](../03_Escenarios_de_Atributos_de_Calidad/03_Escenarios_de_Atributos_de_Calidad.md).

```mermaid
%%{init: {"theme":"base","themeVariables":{"fontFamily":"Inter, Segoe UI, Arial, sans-serif","fontSize":"14px","primaryColor":"#e8f0ff","primaryTextColor":"#16253b","primaryBorderColor":"#91add8","lineColor":"#64748b","secondaryColor":"#e7f7f4","tertiaryColor":"#f8fafc","clusterBkg":"#f8fafc","clusterBorder":"#cbd5e1"}}}%%
flowchart TB
    Q["🎯 EC-02 Integridad"] --> A["Unicidad de negocio y evento"] & B["Transacciones y reserva"] & C["Validación de estados"]
    A --> D["Receptor idempotente"]
    B --> E["Transactional Outbox"]
    C --> F["Conciliador y supervisor"]
    D & E & F --> G["Sin recreación ante incertidumbre"]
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
| T1 | Identificador interno y unicidad | Mecanismo | BD y API | Deduplicar eventos y trabajos dentro de VIVO; no implica idempotencia RNDC. | Índices y retención de claves. |
| T2 | Transacciones | Prevenir | BD | Cambios de estado, versión, evidencia y outbox atómicos; control de versión. | Contención y diseño de límites. |
| T3 | Sanity checking y secuencia/versiones | Detectar | Orquestador | Permite únicamente transiciones válidas; rechaza escritura desactualizada. | Mayor lógica y pruebas. |
| T4 | Conciliar antes de recrear | Mecanismo | Conciliador | No crear de nuevo si existe incertidumbre; consultar y escalar con evidencia. | Más espera y carga operativa. |
| T5 | Bitácora de solo agregado | Mecanismo | BD | Conserva historial protegido de estados, actor, correlación y evidencia. | Retención, controles y almacenamiento. |
| P1 | Receptor/consumidor idempotente | Patrón | API y worker | Llave única por evento/operación; reserva atómica y no reejecutar estado incierto. | Persistencia de deduplicación. |
| P2 | Transactional Outbox | Patrón | BD/relay | Guarda datos y trabajo juntos; publicación posterior con confirmación. | Entrega al menos una vez, requiere consumidor idempotente. |
| P3 | Scheduler Agent Supervisor | Patrón candidato simplificado | Conciliador | Supervisor revisa estados intermedios y vencidos; consulta o deriva a operador. | Complejidad; un proceso periódico basta al inicio. |

Los IDs de esta tabla son locales al escenario (p. ej., EC-02/T1). La disponibilidad depende de toda la cadena interna; la idempotencia externa y condiciones de consulta dependen del contrato RNDC. Validar con el plan del punto 8, no declarar garantías antes de probar.

### Refinamiento
La deduplicación técnica se complementa con identificación de la operación real y reserva de una identidad de negocio estable; las versiones no habilitan una segunda creación por sí solas. Los datos restaurados se concilian antes de reactivar el despacho oficial. Ver ADR-005/008 y VAL-11/15.
