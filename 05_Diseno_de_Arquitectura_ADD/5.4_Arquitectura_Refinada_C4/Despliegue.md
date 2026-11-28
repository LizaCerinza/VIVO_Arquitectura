# Vista de despliegue

![Despliegue](imagenes/Despliegue.svg)

[Ampliar diagrama](imagenes/Despliegue.svg)

Topología objetivo sin proveedor ni región prescritos. Separar red pública/privada y ambientes, con TLS y secretos gestionados. API sin estado: dos instancias candidatas para redundancia; dimensionar gateway, BD, objetos y worker de acuerdo con pruebas. La tabla de trabajos o broker y los respaldos se ubican en la red privada. El monitor registra latencia, errores, circuito y antigüedad sin datos personales.

| Falla | Respuesta |
|---|---|
| BD | No confirmar recepción sin persistencia; activar recuperación. |
| Broker, si se utiliza | Outbox conserva trabajos; restablecer y deduplicar. |
| Objetos | No confirmar soporte hasta persistir; recuperar y verificar referencias. |
| WhatsApp | Registrar indisponibilidad del canal; no prometer recepción extremo a extremo. |
| RNDC | Conservar ingreso, circuito y conciliación; no crear resultados inciertos. |
| Restauración | Mantener bloqueo de creaciones; reconstruir ventana oficial, conciliar y aprobar reactivación. |

Medir RTO de recepción y de reactivación oficial por separado y RPO según clase de datos. Las metas se acuerdan con negocio. El rollback de código no deshace trámites oficiales. Ver [ADR-008](../../06_Decisiones_de_Arquitectura_ADR/ADR-008_Recuperacion_con_conciliacion.md) y VAL-04/08/09/15.

---
[Volver al índice general](../../README.md)
