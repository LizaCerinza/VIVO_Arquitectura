# C4 · Nivel 3 · Procesador de fondo

Los componentes dentro del contenedor son módulos lógicos, no servicios independientes. Se muestran solo dependencias directas relevantes. Las interfaces y controles de concurrencia se detallan en [5.5](../5.5_Estados_Interfaces_y_Datos.md).

```mermaid
%%{init: {"theme":"base","themeVariables":{"fontFamily":"Inter, Segoe UI, Arial, sans-serif","fontSize":"14px","primaryColor":"#e8f0ff","primaryTextColor":"#16253b","primaryBorderColor":"#91add8","lineColor":"#64748b","secondaryColor":"#e7f7f4","tertiaryColor":"#f8fafc","clusterBkg":"#f8fafc","clusterBorder":"#cbd5e1"}}}%%
flowchart LR
    Q["Trabajos persistentes<br/>por clase"] --> IN
    subgraph W["Worker | Procesamiento de fondo"]
      IN["Consumidor y reserva<br/>Cupos y antigúedad"] --> DOC["Documentos / OCR"]
      IN --> ORQ["Orquestador de trámite<br/>Reglas compartidas"]
      IN --> NOT["Notificador"]
      IN --> CON["Conciliador<br/>Capacidad reservada"]
      ORQ --> AD["Adaptador RNDC<br/>Timeout y circuito"]
      ORQ --> CON --> AD
    end
    IN & DOC & ORQ & CON & NOT --> DB[("💾 BD y evidencias")]
    DOC & NOT --> OBJ[("Archivos privados")]
    DOC --> WA["💬 WhatsApp"]
    NOT --> WA
    DOC --> OCR["OCR / IA opcional"]
    AD --> RN["RNDC"]
    class Q,IN,DOC,ORQ,NOT,CON,AD app; class DB,OBJ data; class WA,OCR,RN external;
    classDef person fill:#f1f5f9,stroke:#94a3b8,color:#1e293b;
    classDef app fill:#e8f0ff,stroke:#6489d5,color:#152c56;
    classDef data fill:#e7f7f4,stroke:#5caaa1,color:#134e4a;
    classDef external fill:#f3e8ff,stroke:#b197d8,color:#3b205e;
    classDef risk fill:#fff2e8,stroke:#d99762,color:#78350f;
    classDef control fill:#e8f4ed,stroke:#6da68a,color:#14532d;
```

## Elementos
| Nombre | Tipo | Responsabilidad |
|---|---|---|
| WhatsApp Business Platform | Sistema externo | Canal externo de mensajes y medios. |
| RNDC | Sistema externo | Sistema oficial de registro de operaciones. |
| Extracción documental (opcional) | Sistema externo | OCR/IA de candidatos; sin autoridad ni credenciales RNDC. |
| Base de datos | Relacional ACID | Estados, versiones, permisos, outbox, intentos y evidencias. |
| Almacén documental | Objetos privados | Archivos privados, cifrados y controlados. |
| Cola durable | Broker | Trabajos persistentes y DLQ; entrega al menos una vez. |
| Consumidor y reserva | Componente | Deduplica, reserva atómicamente y asigna cupos por clase. |
| Procesamiento documental | Componente | Descarga, analiza y extrae candidatos, nunca autoriza. |
| Orquestador de trámite | Componente | Valida permiso, habilitación, identidad de operación y versión con reglas compartidas. |
| Adaptador RNDC | Componente | Traduce contrato; timeouts, circuito y límites. |
| Conciliador | Componente | Consulta segura, revisión de resultados inciertos y conciliación de recuperación. |
| Notificador | Componente | Entrega estado/documento al destinatario verificado. |

## Relaciones
| Origen | Destino | Interacción | Interfaz |
|---|---|---|---|
| Consumidor y reserva | Cola durable | Consume y confirma tras persistir | Mensajería |
| Consumidor y reserva | Base de datos | Reserva y verifica versión | SQL |
| Consumidor y reserva | Procesamiento documental | Asigna trabajo documental | Interna |
| Consumidor y reserva | Orquestador de trámite | Asigna trámite | Interna |
| Consumidor y reserva | Notificador | Asigna notificación | Interna |
| Consumidor y reserva | Conciliador | Asigna trabajo de conciliación | Interna |
| Procesamiento documental | WhatsApp Business Platform | Descarga medio | HTTPS |
| Procesamiento documental | Almacén documental | Guarda archivo analizado | API privada |
| Procesamiento documental | Extracción documental (opcional) | Solicita candidatos | Adaptador |
| Procesamiento documental | Base de datos | Guarda candidatos y estado documental | SQL |
| Orquestador de trámite | Base de datos | Revalida permiso y persiste intento/resultado | SQL |
| Orquestador de trámite | Adaptador RNDC | Ejecuta comando autorizado | Interna |
| Orquestador de trámite | Conciliador | Deriva resultado incierto | Interna |
| Conciliador | Base de datos | Consulta y registra evidencia | SQL |
| Conciliador | Adaptador RNDC | Consulta oficial segura | Interna |
| Adaptador RNDC | RNDC | Registra o consulta según autorización | Servicio web |
| Notificador | Base de datos | Verifica destinatario y guarda entrega | SQL |
| Notificador | Almacén documental | Lee documento autorizado | API privada |
| Notificador | WhatsApp Business Platform | Entrega estado/documento | HTTPS |

## Precisiones de la vista
Consumidor y reserva administra prioridades, cupos, expiración y antigúedad y puede asignar conciliación directamente a su componente. El orquestador aplica las mismas reglas versionadas que la API, verifica identidad de negocio, vigencia y habilitación. Conciliación también se activa tras restauración; el bloqueo de nuevas creaciones no impide consultas seguras permitidas. Los pools son lógicos, no servicios adicionales obligatorios. Ver [controles](../5.6_Controles_de_Arquitectura.md).
