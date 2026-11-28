# 4. Tácticas y patrones

Una táctica influye en la respuesta de un atributo de calidad; un patrón resuelve un problema recurrente y puede combinar varias tácticas. Se distinguen las tácticas del catálogo de Bass, los patrones y mecanismos del dominio. Outbox, Idempotent Receiver y Queue-Based Load Leveling se apoyan en literatura complementaria, no se presentan como patrones exclusivos de clase.

| Escenario | Documento | Decisión principal |
| --- | --- | --- |
| EC-01 | [Disponibilidad](Tacticas_Disponibilidad.md) | Recepción desacoplada, circuito y degradación. |
| EC-02 | [Integridad de los Datos](Tacticas_Integridad_de_los_Datos.md) | Unicidad, transacciones, evidencia y conciliación. |
| EC-03 | [Seguridad](Tacticas_Seguridad.md) | Validación, autorización contextual, privacidad y auditoría. |

La extracción documental opera mediante un adaptador aislado: candidatos con fuente, sin credenciales RNDC, reglas deterministas y revisión ante duda. Un documento puede ser falso aun con extracción correcta. El diseño de auditoría no equivale a no repudio y el cifrado por sí solo no demuestra cumplimiento legal. Ver [referencias](../REFERENCIAS.md).

---
[Volver al índice general](../README.md)
