# 4. Tácticas y patrones

Una táctica influye en la respuesta a un atributo de calidad; un patrón resuelve un problema recurrente y puede combinar tácticas. Se distinguen los mecanismos específicos del dominio (p. ej., conciliación) de las tácticas del catálogo de Bass. Fuentes del curso: QA-Scenarios pp. 10–11, QA-Availability y QA-Security. Outbox, Idempotent Receiver y Queue-Based Load Leveling provienen de literatura complementaria; no se presentan como patrones exclusivos de clase.

| Escenario | Documento | Decisión principal |
|---|---|---|
| EC-01 | [Disponibilidad](Tacticas_Disponibilidad.md) | Separación de recepción/trámite, circuito y degradación. |
| EC-02 | [Integridad](Tacticas_Integridad_de_los_Datos.md) | Transacciones, unicidad, estados y conciliación sin reenvío incierto. |
| EC-03 | [Seguridad](Tacticas_Seguridad.md) | Validación de entrada, autorización por objeto, privacidad y auditoría. |

La extracción documental usa un adaptador aislado: texto candidato, sin credenciales RNDC, con validación determinista y revisión ante incertidumbre. Un documento puede ser falso incluso si el OCR es correcto. No se afirma que cifrado/auditoría por sí solos prueben cumplimiento de Ley 1581. No se promete no repudio por tener una bitácora. [Referencias](../REFERENCIAS.md).
