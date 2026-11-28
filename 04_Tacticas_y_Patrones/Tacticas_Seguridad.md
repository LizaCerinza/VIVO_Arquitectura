# Seguridad · EC-03

**Driver:** D-02. Las tácticas se seleccionan por su efecto en el escenario y no por cantidad de patrones. Ver [escenarios](../03_Escenarios_de_Atributos_de_Calidad/03_Escenarios_de_Atributos_de_Calidad.md).

```mermaid
%%{init: {"theme":"base","themeVariables":{"fontFamily":"Inter, Segoe UI, Arial, sans-serif","fontSize":"14px","primaryColor":"#e8f0ff","primaryTextColor":"#16253b","primaryBorderColor":"#91add8","lineColor":"#64748b","secondaryColor":"#e7f7f4","tertiaryColor":"#f8fafc","clusterBkg":"#f8fafc","clusterBorder":"#cbd5e1"}}}%%
flowchart TB
    Q["🎯 EC-03 Seguridad"] --> A["Autenticar y autorizar recurso"] & B["Validar entrada y limitar exposición"] & C["Auditar y alertar"]
    A --> D["Reglas compartidas y revalidación"]
    B --> E["Security Gateway / Intercepting Validator"]
    C --> F["Monitoreo y respuesta"]
    D & E & F --> G["Denegar por defecto"]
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
| T1 | Identificar y autenticar actores | Resistir | Identidad | Alta verificada; canal no prueba identidad por sí solo; consola con MFA. | Fricción y soporte. |
| T2 | Autorizar actores y separar entidades | Resistir | Autorización, consultas y worker | Permiso por persona, vínculo, vehículo, solicitud y operación; mínimo privilegio y revocación. | Latencia y pruebas de aislamiento. |
| T3 | Validar entrada e integridad del mensaje | Resistir/detectar | Gateway y documentos | Firma webhook, tamaño/tipo, cuarentena y análisis; datos extraídos no son autoridad. | Costo de procesamiento; falsos rechazos. |
| T4 | Limitar exposición y cifrar | Resistir | BD y almacén documental | Acceso privado, cifrado en tránsito/reposo, credenciales en gestor de secretos; sin datos personales en logs. | Gestión de claves y permisos. |
| T5 | Detectar intrusión y restringir acceso | Detectar/reaccionar | Gateway, identidad y monitor | Registrar abuso, limitar intentos y alertar con revisión; evitar bloqueo abusivo. | Falsos positivos. |
| T6 | Auditoría e informar a actores | Recuperar/reaccionar | Auditoría y monitor | Evidencias protegidas y revisión de incidentes; no confundir auditoría con no repudio. | Costo y retención; no prueba identidad por sí sola. |
| P1 | Security Gateway | Patrón | Entrada | Control de entrada y políticas comunes; no sustituye autorización de negocio. | Punto de falla; redundancia según objetivo. |
| P2 | Intercepting Validator | Patrón | Entrada | Validar mensajes antes de llegar al dominio. | Latencia y mantenimiento de reglas. |

Los IDs de esta tabla son locales al escenario (p. ej., EC-03/T1). La disponibilidad depende de toda la cadena interna; la idempotencia externa y condiciones de consulta dependen del contrato RNDC. Validar con el plan del punto 8, no declarar garantías antes de probar.

### Refinamiento
Usar un módulo compartido de políticas y reglas versionadas en API y worker, sin confiar en verificaciones realizadas solo al ingresar. La identidad se verifica y puede revocarse. Controlar reautenticación de acciones sensibles y tratar cuenta comprometida/cambio de número como eventos de riesgo. Ver ADR-004 y VAL-03/07.
