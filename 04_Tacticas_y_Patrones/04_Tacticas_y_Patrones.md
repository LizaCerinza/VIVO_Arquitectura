# 4. Tácticas y patrones

Una táctica influye en la respuesta de un atributo de calidad; un patrón resuelve un problema recurrente y puede combinar varias tácticas. Para cada escenario del Punto 3 se identifican las tácticas y patrones que permiten lograr la respuesta esperada. En cada tabla:

- **Categoría:** la del catálogo de clase. En disponibilidad: detectar, recuperar, prevenir. En seguridad: detectar, resistir, reaccionar, recuperar.
- **Fuente:** si sale de las diapositivas de clase (Bass) o de la literatura complementaria (Hohpe & Woolf, Richardson, Microsoft, Nygard).
- **Atiende:** qué parte de la respuesta y qué medida del escenario ayuda a cumplir.

| Escenario | Documento | Decisión principal |
| --- | --- | --- |
| EC-01 | [Integridad de los Datos](Tacticas_Integridad_de_los_Datos.md) | Transacciones, máquina de estados, idempotencia y conciliación antes de recrear. |
| EC-02 | [Seguridad](Tacticas_Seguridad.md) | Autorización por recurso en cada acción, separación de entidades, exposición mínima y auditoría. |
| EC-03 | [Disponibilidad](Tacticas_Disponibilidad.md) | Recepción en modo degradado, Circuit Breaker y cola de trabajos. |

La extracción documental opera mediante un adaptador aislado: candidatos con fuente, sin credenciales RNDC, reglas deterministas y revisión ante duda. Un documento puede ser falso aun con extracción correcta. El diseño de auditoría no equivale a no repudio y el cifrado por sí solo no demuestra cumplimiento legal. Ver [referencias](../REFERENCIAS.md).

---
[Volver al índice general](../README.md)
