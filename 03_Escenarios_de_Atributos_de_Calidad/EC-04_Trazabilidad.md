# EC-04 | Trazabilidad de una operación

**Drivers:** D-04. **Origen:** MN-06, RF-16/18/22, R-07/13.

![EC-04 · Trazabilidad](diagramas/EC-04_Trazabilidad.svg)

[Ampliar diagrama](diagramas/EC-04_Trazabilidad.svg)

| Parte | Definición |
|---|---|
| Fuente del estímulo | Responsable de cumplimiento autorizado |
| Estímulo | Solicita reconstruir la historia de una operación con cambios, autorizaciones e intentos. |
| Artefacto | Auditoría, BD, referencias de evidencias y consola. |
| Ambiente | Operación normal; datos sintéticos, versiones anteriores disponibles. |
| Respuesta | Consultar por identificador de negocio y correlación, reconstruir datos/reglas vigentes, identidad, permiso, estados, intentos, resultado y entrega; impedir acceso ajeno. |
| Medida de respuesta | 100% de eventos requeridos del conjunto de prueba reconstruidos; 0 exposiciones ajenas; medir tiempo de reconstrucción y acordar umbral. |

**Validación:** VAL-03/13.  Los valores de diseño no representan SLA.

---
[Volver al índice general](../README.md)
