# EC-03 · Seguridad ante operación no autorizada

**Driver:** D-02. **Origen:** MN-03, RF-01/02/03/08/10/18.

```mermaid
%%{init: {"theme":"base","themeVariables":{"fontFamily":"Inter, Segoe UI, Arial, sans-serif","fontSize":"14px","primaryColor":"#e8f0ff","primaryTextColor":"#16253b","primaryBorderColor":"#91add8","lineColor":"#64748b","secondaryColor":"#e7f7f4","tertiaryColor":"#f8fafc","clusterBkg":"#f8fafc","clusterBorder":"#cbd5e1"}}}%%
flowchart LR
    A["👤 Solicitante"] --> B["Verificar identidad y vínculo"] --> C{"Permiso vigente y recurso autorizado?"}
    C -->|Si| D["Revalidar en worker"] --> E{"Permiso vigente?"}
    E -->|Si| F["Trámite permitido"]
    C -->|No| G["🔒 Denegar y auditar"]
    E -->|No| G
    class A person; class B,C,D,E app; class F control; class G risk;
    classDef person fill:#f1f5f9,stroke:#94a3b8,color:#1e293b;
    classDef app fill:#e8f0ff,stroke:#6489d5,color:#152c56;
    classDef data fill:#e7f7f4,stroke:#5caaa1,color:#134e4a;
    classDef external fill:#f3e8ff,stroke:#b197d8,color:#3b205e;
    classDef risk fill:#fff2e8,stroke:#d99762,color:#78350f;
    classDef control fill:#e8f4ed,stroke:#6da68a,color:#14532d;
```

| Parte | Definición |
|---|---|
| Fuente del estímulo | Usuario registrado con una cuenta legítima o comprometida |
| Estímulo | Solicita, consulta o intenta expedir usando identidad, vehículo o solicitud de otro sin permiso; o la vinculación fue revocada. |
| Artefacto | Identidad, autorización, consola, procesador y almacenamiento documental. |
| Ambiente | Operación normal; varios conductores y propietarios vinculados a VIVO con permisos distintos, incluso trabajos en cola. |
| Respuesta | Rechazar sin revelar existencia ni datos, registrar intento, revalidar permiso y vigencia antes de ejecutar; alertar ante abuso repetido. Nunca llamar al RNDC si no hay autorización válida. |
| Medida de respuesta | 100% de casos negativos del conjunto de pruebas rechazados y auditados, 0 datos ajenos expuestos, 0 llamadas oficiales no autorizadas; alerta ≤ 5 min después de 3 intentos (umbral propuesto). |

**Validación propuesta:** VAL-03, VAL-07. No se han ejecutado pruebas. Los tiempos son umbrales iniciales por validar con operación. Ver [referencias del curso](../REFERENCIAS.md).

**Refinamiento:** incluir cuenta previamente verificada comprometida, cambio de número, revocación concurrente y trabajos con versión de política obsoleta (VAL-03/07/15). Si una creación ya pudo salir, no prometer deshacerla: conciliar y gestionar por procedimiento oficial.
