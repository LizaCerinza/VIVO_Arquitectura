# EC-01 · Disponibilidad ante caída del RNDC

**Driver:** D-03. **Origen:** MN-01, RF-04/05/14/22.

```mermaid
%%{init: {"theme":"base","themeVariables":{"fontFamily":"Inter, Segoe UI, Arial, sans-serif","fontSize":"14px","primaryColor":"#e8f0ff","primaryTextColor":"#16253b","primaryBorderColor":"#91add8","lineColor":"#64748b","secondaryColor":"#e7f7f4","tertiaryColor":"#f8fafc","clusterBkg":"#f8fafc","clusterBorder":"#cbd5e1"}}}%%
flowchart LR
    A["💬 Eventos WhatsApp"] --> B["💾 Persistir antes del ACK"] --> C["Trabajo pendiente"]
    D["⚠ RNDC no responde"] --> E["Circuito abierto"] --> F["Mantener trámites pendientes"]
    C --> F --> G["Reanudar elegibles al recuperar"]
    F --> H["📊 Alertar y medir atraso"]
    class A,D external; class B data; class C,E,F app; class G,H control;
    classDef person fill:#f1f5f9,stroke:#94a3b8,color:#1e293b;
    classDef app fill:#e8f0ff,stroke:#6489d5,color:#152c56;
    classDef data fill:#e7f7f4,stroke:#5caaa1,color:#134e4a;
    classDef external fill:#f3e8ff,stroke:#b197d8,color:#3b205e;
    classDef risk fill:#fff2e8,stroke:#d99762,color:#78350f;
    classDef control fill:#e8f4ed,stroke:#6da68a,color:#14532d;
```

| Parte | Definición |
|---|---|
| Fuente del estímulo | RNDC |
| Estímulo | El servicio no responde durante 30 minutos. |
| Artefacto | Recepción, persistencia y procesador de trámites. |
| Ambiente | Pico de diseño; WhatsApp y almacenamiento interno disponibles. |
| Respuesta | Persistir eventos aceptados, descargar soportes de forma diferida y no confirmar documento recibido hasta guardarlo. Mantener solicitudes pendientes, abrir circuito y alertar. Al recuperarse, reanudar solo trabajos elegibles; no repetir creaciones inciertas. |
| Medida de respuesta | 0 eventos aceptados perdidos en la prueba; p95 de recepción interna ≤ 3 s; alerta ≤ 5 min; iniciar reanudación de trabajos elegibles ≤ 15 min desde recuperación confirmada; objetivo mensual interno ≥ 99,5%, no medible en una prueba de 30 min. |

**Validación propuesta:** VAL-01, VAL-04, VAL-08. No se han ejecutado pruebas. Los tiempos son umbrales iniciales por validar con operación. Ver [referencias del curso](../REFERENCIAS.md).

**Refinamiento:** probar indisponibilidad del broker por separado, expiración de medios y saturación del extractor (VAL-04/12/14). No confundir ACK del evento con archivo guardado ni disponibilidad interna con disponibilidad del canal.
