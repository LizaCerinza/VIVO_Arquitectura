# Vista dinámica complementaria · EC-02

```mermaid
sequenceDiagram
    participant W as Worker / orquestador
    participant B as Base de datos
    participant A as Adaptador RNDC
    participant R as RNDC
    participant C as Conciliador
    W->>B: Reserva atómica + revalidar permiso y versión
    W->>B: Persistir intento como posible envío
    W->>A: Comando autorizado
    A->>R: Crear operación oficial
    alt Respuesta confirmada
        R-->>A: Número y evidencia
        A-->>W: Confirmado
        W->>B: Guardar evidencia y estado en transacción
    else Timeout o caída después de posible envío
        A-->>W: Resultado incierto
        W->>B: Pendiente de conciliación
        W->>C: Derivar consulta
        C->>A: Consultar con referencia oficial validada
        A->>R: Consulta autorizada
        alt Confirmación verificable
            R-->>A: Resultado oficial
            A-->>C: Evidencia
            C->>B: Registrar resultado; Emitida si manifiesto confirmado
        else No hay evidencia concluyente
            C->>B: En revisión de conciliación; bloquear recreación
        end
    end
```

Si el proceso se cae sin actualizar estado, el intento persistido como posible envío activa conciliación en recuperación. Solo una prueba de no ejecución o idempotencia externa demostrada permite un nuevo envío. Una consulta negativa no es automáticamente prueba de no ejecución.
