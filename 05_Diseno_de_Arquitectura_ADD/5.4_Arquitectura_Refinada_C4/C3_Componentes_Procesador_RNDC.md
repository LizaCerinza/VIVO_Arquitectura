# C4 · Nivel 3 · Worker

El **planificador** toma los trabajos de la tabla de trabajos con bloqueo de fila (`FOR UPDATE SKIP LOCKED`) y los reparte con cupos y prioridad por clase (ADR-009). El **orquestador** revalida antes de cada trámite y el **conciliador** verifica los resultados inciertos antes de recrear (ADR-005). Todo acceso al RNDC pasa por el **adaptador** (ADR-003).

![C4 · Nivel 3 · Worker](imagenes/C3_Componentes_Procesador_RNDC.svg)

[Ampliar diagrama](imagenes/C3_Componentes_Procesador_RNDC.svg)

## Elementos
Cada componente es un **módulo de Spring Modulith** (Java 21 + Spring Boot 3), con límites verificados por una prueba automática ([ADR-010](../../06_Decisiones_de_Arquitectura_ADR/ADR-010_Stack_tecnologico.md)).

| Nombre | Tipo | Responsabilidad |
| --- | --- | --- |
| Planificador de trabajos | Módulo de control | Toma trabajos con bloqueo de fila, aplica cupos y prioridad por clase. |
| Procesamiento documental | Módulo | Descarga, pone en cuarentena, analiza y extrae candidatos; nunca autoriza. |
| Orquestador de trámite | Módulo de control | Revalida permiso, versión y habilitación; registra el intento antes de llamar. |
| Adaptador RNDC | Módulo | Capa anticorrupción: tiempo límite, Circuit Breaker, límite de ritmo y simulador. |
| Conciliador | Módulo de control | Verifica resultados inciertos con el RNDC antes de recrear; deriva a revisión. |
| Notificador | Módulo | Entrega resultados al destinatario verificado. |

## Relaciones
| Origen | Destino | Interacción | Interfaz |
| --- | --- | --- | --- |
| Planificador de trabajos | Base de datos | Toma trabajos (FOR UPDATE SKIP LOCKED) | SQL |
| Planificador de trabajos | Procesamiento documental | Asigna descargas y extracción | Interna |
| Planificador de trabajos | Orquestador de trámite | Asigna trámite | Interna |
| Planificador de trabajos | Conciliador | Asigna conciliación | Interna |
| Planificador de trabajos | Notificador | Asigna avisos | Interna |
| Procesamiento documental | WhatsApp Business Platform | Descarga el documento | HTTPS |
| Procesamiento documental | Almacén documental | Guarda el documento | API privada |
| Procesamiento documental | Extracción documental | Solicita candidatos | HTTPS |
| Procesamiento documental | Base de datos | Guarda candidatos | SQL |
| Orquestador de trámite | Base de datos | Revalida y registra el intento | SQL |
| Orquestador de trámite | Adaptador RNDC | Envía comando autorizado | Interna |
| Orquestador de trámite | Conciliador | Deriva resultado incierto | Interna |
| Conciliador | Adaptador RNDC | Consulta el estado (solo lectura) | Interna |
| Conciliador | Base de datos | Registra evidencia o revisión | SQL |
| Adaptador RNDC | RNDC | Crea o consulta | Servicio web autorizado |
| Notificador | Base de datos | Verifica destinatario y registra entrega | SQL |
| Notificador | WhatsApp Business Platform | Entrega el resultado | HTTPS |

Ver [estados e interfaces](../5.5_Estados_Interfaces_y_Datos.md) y [controles](../5.6_Controles_de_Arquitectura.md).

---
[Volver al índice general](../../README.md)
