# Vista dinámica complementaria · EC-02

```mermaid
%%{init: {"theme":"base","themeVariables":{"fontFamily":"Inter, Segoe UI, Arial, sans-serif","fontSize":"14px","primaryColor":"#e8f0ff","primaryTextColor":"#16253b","primaryBorderColor":"#91add8","lineColor":"#64748b","secondaryColor":"#e7f7f4","tertiaryColor":"#f8fafc","clusterBkg":"#f8fafc","clusterBorder":"#cbd5e1"}}}%%
sequenceDiagram
    participant W as Worker
    participant B as BD / evidencias
    participant A as Adaptador
    participant R as RNDC
    participant C as Conciliador
    W->>B: Reserva identidad de etapa y revalida permisos
    W->>B: Persiste intento y posible envío
    W->>A: Comando autorizado
    A->>R: Crear operación oficial
    alt Confirmación verificable
        R-->>A: Número y evidencia
        A-->>W: Confirmado
        W->>B: Persistir resultado y estado
    else Timeout o respuesta perdida
        A-->>W: Resultado incierto
        W->>B: Bloquear nueva creación equivalente
        W->>C: Derivar a conciliación
        C->>A: Consulta autorizada
        A->>R: Consultar con referencia válida
        alt Resultado verificable
            R-->>A: Evidencia
            A-->>C: Confirmación
            C->>B: Guardar estado y evidencia
        else Sin evidencia concluyente
            C->>B: Mantener bloqueo y escalar
        end
    end
```


Si el proceso se cae sin actualizar estado, el intento persistido como posible envío activa conciliación en recuperación. Solo una prueba de no ejecución o idempotencia externa demostrada permite un nuevo envío. Una consulta negativa no es automáticamente prueba de no ejecución.

La identidad de etapa es estable aun con cambio de versión de solicitud. El mismo principio se aplica a restauración: primero reconciliar la ventana afectada y solo después reactivar creaciones (VAL-15).
