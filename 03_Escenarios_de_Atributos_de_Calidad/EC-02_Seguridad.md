# EC-02 · Seguridad ante operación no autorizada

**Driver:** D-02 · **Origen:** MN-03, RF-01/02/03/08/10/18

![Escenario EC-02](diagramas/EC-02_Seguridad.svg)

[Ampliar diagrama](diagramas/EC-02_Seguridad.svg)

| Parte | Definición |
| --- | --- |
| Fuente del estímulo | Usuario interno registrado e identificado (conductor de otra operación) |
| Estímulo | Intenta consultar o expedir sobre un vehículo o una solicitud que no le pertenece. |
| Artefacto | Servicios de consulta y expedición, y los datos de solicitudes ajenas. |
| Ambiente | Operación normal; usuarios con permisos distintos y trabajos en espera. |
| Respuesta | Deniega sin revelar datos, audita el intento, revalida el permiso antes de cualquier acción y alerta ante abuso. |
| Medida de respuesta | 100% casos negativos bloqueados y auditados; 0 datos ajenos y 0 llamadas oficiales no autorizadas; alerta ≤ 5 min tras 3 intentos según umbral de diseño. |

**Validación:** VAL-03/07/09. Ver [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
