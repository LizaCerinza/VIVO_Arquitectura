# C4 · Nivel 3 · Procesador de fondo

Consumidor asigna cupos y prioridades; orquestador verifica reglas vigentes e identidad estable de etapa. Conciliación cubre respuestas inciertas y restauración. Los cupos son lógicos, no microservicios.

![C4 · Nivel 3 · Procesador de fondo](imagenes/C3_Componentes_Procesador_RNDC.svg)

[Ampliar diagrama SVG](imagenes/C3_Componentes_Procesador_RNDC.svg)

## Elementos
| Nombre | Tipo | Responsabilidad |
| --- | --- | --- |
| Consumidor y reserva | Control / módulo | Deduplica, reserva atómicamente y asigna cupos. |
| Procesamiento documental | Sistema / aplicación / módulo | Descarga, analiza, extrae candidatos; nunca autoriza. |
| Orquestador de trámite | Control / módulo | Revalida identidad, permiso, versión y habilitación. |
| Adaptador RNDC | Sistema / aplicación / módulo | Traduce contrato, timeout, circuito y límites. |
| Conciliador | Control / módulo | Consulta segura y recuperación conciliada. |
| Notificador | Sistema / aplicación / módulo | Entrega a destinatario verificado. |
| WhatsApp Business Platform | Sistema externo | Canal de mensajes y medios. |
| RNDC | Sistema externo | Fuente oficial de resultados. |
| Extracción documental | Sistema externo | OCR/IA de candidatos, opcional, sin autoridad. |
| Base de datos | Almacén / trabajos | Relacional ACID; estado, intentos, versiones y trabajo. |
| Almacén documental | Almacén / trabajos | Objetos privados, cifrados y verificados. |
| Trabajos persistentes | Almacén / trabajos | Tabla BD o broker con outbox, según VAL-08/12. |

## Relaciones
| Origen | Destino | Interacción | Interfaz |
| --- | --- | --- | --- |
| Consumidor y reserva | Trabajos persistentes | Consume y confirma | SQL o mensajería |
| Consumidor y reserva | Base de datos | Reserva y verifica versión | SQL |
| Consumidor y reserva | Procesamiento documental | Asigna documentos | Interna |
| Consumidor y reserva | Orquestador de trámite | Asigna trámite | Interna |
| Consumidor y reserva | Notificador | Asigna aviso | Interna |
| Consumidor y reserva | Conciliador | Asigna conciliación | Interna |
| Procesamiento documental | WhatsApp Business Platform | Descarga medio | HTTPS |
| Procesamiento documental | Almacén documental | Guarda archivo analizado | API privada |
| Procesamiento documental | Extracción documental | Solicita candidatos | Adaptador |
| Procesamiento documental | Base de datos | Guarda candidatos | SQL |
| Orquestador de trámite | Base de datos | Revalida y registra intento | SQL |
| Orquestador de trámite | Adaptador RNDC | Comando autorizado | Interna |
| Orquestador de trámite | Conciliador | Deriva resultado incierto | Interna |
| Conciliador | Base de datos | Registra evidencia | SQL |
| Conciliador | Adaptador RNDC | Consulta segura | Interna |
| Adaptador RNDC | RNDC | Registra o consulta | Servicio autorizado |
| Notificador | Base de datos | Verifica destinatario y guarda entrega | SQL |
| Notificador | Almacén documental | Lee documento autorizado | API privada |
| Notificador | WhatsApp Business Platform | Entrega resultado | HTTPS |

Ver [estados e interfaces](../5.5_Estados_Interfaces_y_Datos.md) y [controles](../5.6_Controles_de_Arquitectura.md).

---
[Volver al índice general](../../README.md)
