# 2. Identificación de atributos de calidad

Se distinguen los explícitos (derivados de la necesidad y metas) y los implícitos (inferidos del dominio y pendientes de validación). Clasificación operacional, estructural y transversal según SA-20262-Characteristics y QA-Scenarios.

| Atributo | Familia | Origen | Evidencia / razón |
|---|---|---|---|
| Integridad de datos | Transversal | Explícito | MN-04, RF-08, RF-13–14: datos verificables, sin duplicados ni estados falsos. |
| Seguridad | Transversal | Explícito | MN-03, RT-01/03: identidad, permiso y datos personales. |
| Disponibilidad | Operacional | Explícito | MN-01: recepción 24/7 separada del RNDC. |
| Trazabilidad | Transversal | Explícito | MN-06, RF-18: reconstruir autorizaciones y resultados. |
| Interoperabilidad | Estructural | Explícito | RF-04/11, MN-05: integración con contratos externos. |
| Desempeño | Operacional | Explícito | MN-02: reducir tiempos, evitar bloqueo por archivos y RNDC. |
| Usabilidad | Transversal | Explícito | WhatsApp familiar para conductor; confirmaciones comprensibles. |
| Privacidad | Transversal | Explícito | RT-03: limitar exposición y tratamiento. |
| Recuperabilidad | Operacional | Implícito | RF-14, MN-01: restaurar solicitudes y documentos. |
| Observabilidad | Operacional | Implícito | RF-22: detectar pendientes y fallas. |
| Configurabilidad | Estructural | Implícito | RF-19: reglas versionadas; no todo cambio es configurable. |
| Modificabilidad/mantenibilidad | Estructural | Implícito | MN-05, RT-05: adaptar integración con equipo reducido. |
| Testabilidad | Estructural | Implícito | RT-07: probar sin expedición real. |
| Escalabilidad | Operacional | Implícito | SP-03: crecer según demanda observada. |
| Desplegabilidad | Estructural | Implícito | MN-01: actualizar con bajo impacto. |

## Cinco prioritarios (orden propuesto)
| Prioridad | ID | Atributo | Impacto y consecuencia estructural |
|---|---|---|---|
| 1 | D-01 | Integridad de los datos | Un error oficial puede tener efectos económicos y legales; exige estados, transacciones, control concurrente y conciliación. |
| 2 | D-02 | Seguridad | La autorización depende de persona, vehículo y operación; requiere identidad verificada y permisos en cada acción, incluida ejecución diferida. |
| 3 | D-03 | Disponibilidad | El negocio necesita recibir solicitudes aunque no pueda expedir; separa ingreso, extracción y trámite. |
| 4 | D-04 | Trazabilidad | VIVO debe reconstruir datos, autorizaciones y trámites; exige versiones, evidencias y auditoría protegida. |
| 5 | D-05 | Interoperabilidad | WhatsApp y RNDC tienen contratos propios; exige adaptadores y pruebas sin efectos oficiales. |

Integridad (consistencia y veracidad del proceso) se analiza por separado de seguridad (acceso y autorización), aunque ambas se relacionan. Los demás atributos se conservan como preocupaciones, no se descartan. El desempeño requiere prueba propia de recepción y extracción; separar trabajo no garantiza latencia. La selección corresponde al criterio de las autoras a partir del caso; se propone un mini-QAW con operación, cumplimiento y conductores para confirmar prioridades y umbrales. No se afirma haber realizado taller ni votación.

## Refinamiento de la priorización
Se conservan los cinco drivers para respetar el alcance académico. Recuperabilidad es una preocupación crítica de D-01/D-03: un respaldo antiguo no puede generar una nueva expedición. Trazabilidad e interoperabilidad mantienen su prioridad y cuentan con escenarios complementarios propios; desempeño se valida como restricción transversal, especialmente por la extracción documental. El orden es propuesto por el equipo de diseño; falta validación con participantes. No se agregan drivers artificialmente.
