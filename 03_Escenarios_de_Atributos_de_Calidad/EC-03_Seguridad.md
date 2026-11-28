# EC-03 · Seguridad ante operación no autorizada

**Driver:** D-02. **Origen:** MN-03, RF-01/02/03/08/10/18.

![EC-03 · Seguridad ante operación no autorizada](diagramas/EC-03_Seguridad.svg)

| Parte | Definición |
|---|---|
| Fuente del estímulo | Usuario registrado con una cuenta legítima o comprometida |
| Estímulo | Solicita, consulta o intenta expedir usando identidad, vehículo o solicitud de otro sin permiso; o la vinculación fue revocada. |
| Artefacto | Identidad, autorización, consola, procesador y almacenamiento documental. |
| Ambiente | Operación normal; varios transportadores y permisos distintos, incluso trabajos en cola. |
| Respuesta | Rechazar sin revelar existencia ni datos, registrar intento, revalidar permiso y vigencia antes de ejecutar; alertar ante abuso repetido. Nunca llamar al RNDC si no hay autorización válida. |
| Medida de respuesta | 100% de casos negativos del conjunto de pruebas rechazados y auditados, 0 datos ajenos expuestos, 0 llamadas oficiales no autorizadas; alerta ≤ 5 min después de 3 intentos (umbral propuesto). |

**Validación propuesta:** VAL-03, VAL-07. No se han ejecutado pruebas. Los tiempos son umbrales iniciales por validar con operación. Ver [referencias del curso](../REFERENCIAS.md).
