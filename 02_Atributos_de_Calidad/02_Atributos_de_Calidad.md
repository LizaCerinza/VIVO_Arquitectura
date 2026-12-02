# 2. Identificación de atributos de calidad

Se distinguen atributos explícitos (necesidades y metas del caso) e implícitos (inferidos del dominio), con clasificación operacional, estructural y transversal según SA-20262-Characteristics y QA-Scenarios.

| Atributo | Familia | Origen | Evidencia / razón |
| --- | --- | --- | --- |
| Integridad de datos | Transversal | Explícito | MN-04, RF-08/13/14; datos verificables, sin duplicados ni estados falsos. |
| Seguridad | Transversal | Explícito | MN-03, RT-01/03; identidad, permiso y datos personales. |
| Disponibilidad | Operacional | Explícito | MN-01; recepción 24/7 independiente del RNDC. |
| Trazabilidad | Transversal | Explícito | MN-06, RF-18; reconstruir decisiones y resultados. |
| Interoperabilidad | Estructural | Explícito | RF-04/11, MN-05; contratos externos. |
| Desempeño | Operacional | Explícito | MN-02; reducir tiempos sin bloqueo por archivos. |
| Usabilidad | Transversal | Explícito | WhatsApp familiar y confirmaciones comprensibles. |
| Privacidad | Transversal | Explícito | RT-03; limitar exposición y tratamiento. |
| Archivabilidad | Transversal | Implícito | RF-05, MN-06, RT-03, SP-04; soportes, documentos y evidencias se conservan el tiempo exigido y luego se archivan o eliminan de forma controlada. |
| Recuperabilidad | Operacional | Implícito | RF-14, MN-01; restaurar y conciliar. |
| Observabilidad | Operacional | Implícito | RF-22; detectar pendientes y fallas. |
| Configurabilidad | Estructural | Implícito | RF-19; reglas versionadas. |
| Modificabilidad/mantenibilidad | Estructural | Implícito | MN-05, RT-05; adaptar con equipo pequeño. |
| Testabilidad | Estructural | Implícito | RT-07; probar sin efectos oficiales. |
| Escalabilidad | Operacional | Implícito | SP-03; crecer según demanda. |
| Desplegabilidad | Estructural | Implícito | MN-01; actualizar con bajo impacto. |

## Cinco atributos prioritarios
| Prioridad | Driver | Atributo | Consecuencia estructural |
| --- | --- | --- | --- |
| 1 | D-01 | Integridad de los datos | Estados, transacciones, identidad estable y conciliación; evitar efectos económicos y legales. |
| 2 | D-02 | Seguridad | Identidad verificada y autorización por recurso y ejecución; archivos privados. |
| 3 | D-03 | Disponibilidad | Recepción desacoplada, recuperación y aislamiento de trabajo. |
| 4 | D-04 | Trazabilidad | Versiones, evidencias y auditoría protegida. |
| 5 | D-05 | Interoperabilidad | Adaptadores y pruebas de contratos externos. |

La selección se fundamenta en impacto sobre el negocio y riesgo. La integridad se diferencia de la seguridad: una operación puede estar autorizada y aun así quedar duplicada. Recuperabilidad y desempeño son preocupaciones transversales: no se convierten en drivers adicionales ni tienen escenario propio, y se atienden dentro de los escenarios de integridad (EC-01) y disponibilidad (EC-03). La archivabilidad tampoco se prioriza como driver: su efecto estructural (almacén documental privado, ciclo de vida y retención) se resuelve con políticas de conservación y depende de la política de retención aún pendiente (SP-04). Se atiende desde D-04 Trazabilidad, que exige conservar las evidencias, y desde D-02 Seguridad, con la privacidad, que exige no conservar datos personales más de lo necesario (PA-05). Un QAW con interesados permite confirmar prioridades y umbrales durante la preparación del piloto; esta priorización corresponde al análisis documental de las autoras, no a una votación realizada.

---
[Volver al índice general](../README.md)
