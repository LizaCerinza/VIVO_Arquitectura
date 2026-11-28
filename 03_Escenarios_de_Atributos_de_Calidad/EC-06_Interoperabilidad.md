# EC-06 | Interoperabilidad ante cambio de contrato

**Drivers:** D-05. **Origen:** MN-05, RF-11/19, R-10.

![EC-06 · Interoperabilidad](diagramas/EC-06_Interoperabilidad.svg)

[Ampliar diagrama](diagramas/EC-06_Interoperabilidad.svg)

| Parte | Definición |
|---|---|
| Fuente del estímulo | Proveedor de integración / RNDC |
| Estímulo | Publica una versión incompatible del contrato o modifica un código de respuesta. |
| Artefacto | Adaptador, contratos internos, simulador y pipeline. |
| Ambiente | Antes de desplegar; sin llamadas oficiales. |
| Respuesta | Ejecutar pruebas de contrato; aislar traducción en adaptador; bloquear activación del nuevo contrato si falla; revisar reglas y compatibilidad con trabajos existentes. |
| Medida de respuesta | 100% de casos de incompatibilidad sembrados detectados; 0 llamadas reales en prueba; medir cambios requeridos fuera del adaptador y tiempo de ajuste, umbrales por acordar. |

**Validación:** VAL-06/09.  Los valores de diseño no representan SLA.

---
[Volver al índice general](../README.md)
