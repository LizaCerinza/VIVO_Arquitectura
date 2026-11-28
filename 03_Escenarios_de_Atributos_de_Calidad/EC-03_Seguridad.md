# EC-03 · Seguridad ante operación no autorizada

**Driver:** D-02 · **Origen:** MN-03, RF-01/02/03/08/10/18

![Escenario EC-03](diagramas/EC-03_Seguridad.svg)

[Ampliar diagrama](diagramas/EC-03_Seguridad.svg)

| Parte | Definición |
| --- | --- |
| Fuente del estímulo | Usuario registrado, legítimo o comprometido |
| Estímulo | Intenta consultar o expedir sobre otra persona, vehículo o solicitud sin permiso, o después de revocación. |
| Artefacto | Identidad, autorización, consola, worker y documentos. |
| Ambiente | Operación normal; usuarios con permisos distintos y trabajos en espera. |
| Respuesta | Denegar sin revelar datos, auditar intento y revalidar permiso antes de actuar. Si una llamada pudo salir, conciliar y bloquear nuevas creaciones. Alertar por abuso. |
| Medida de respuesta | 100% casos negativos bloqueados y auditados; 0 datos ajenos y 0 llamadas oficiales no autorizadas; alerta ≤ 5 min tras 3 intentos según umbral de diseño. |

**Validación:** VAL-03/07/09. Ver [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
