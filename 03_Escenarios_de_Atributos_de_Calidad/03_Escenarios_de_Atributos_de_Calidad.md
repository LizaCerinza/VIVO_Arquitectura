# 3. Escenarios de atributos de calidad

El enunciado exige tres atributos y sus seis partes. Se conservan los IDs EC-01, EC-02 y EC-03 para mantener historial; su prioridad deriva del nuevo negocio. Las medidas son objetivos de diseño a comprobar, no resultados medidos.

| Escenario | Driver | Evidencia esperada |
|---|---|---|
| [EC-01 – Disponibilidad](EC-01_Disponibilidad.md) | D-03 | Recepción persistente en falla externa. |
| [EC-02 – Integridad](EC-02_Integridad_de_los_Datos.md) | D-01 | No duplicar ni afirmar expedición sin evidencia. |
| [EC-03 – Seguridad](EC-03_Seguridad.md) | D-02 | Rechazo de operaciones sobre personas/vehículos ajenos. |

D-04 y D-05 se atienden transversalmente con bitácoras, adaptadores y pruebas de contrato. Ver [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

## Escenarios complementarios de evaluación
Los tres escenarios anteriores satisfacen el alcance de tres atributos del entregable. Los siguientes permiten evaluar riesgos transversales sin aumentar los cinco drivers.

| Escenario | Driver | Evidencia esperada |
|---|---|---|
| [EC-04 - Recuperabilidad](EC-04_Recuperabilidad.md) | D-01/D-03 | Restauración con bloqueo y conciliación previa a expedición. |
| [EC-05 - Trazabilidad](EC-05_Trazabilidad.md) | D-04 | Reconstruir una operación y sus decisiones sin exponer datos ajenos. |
| [EC-06 - Interoperabilidad](EC-06_Interoperabilidad.md) | D-05 | Cambio incompatible detectado antes de activar el adaptador. |
| [EC-07 - Desempeño](EC-07_Desempeno.md) | D-03/D-05 | Extracción lenta no monopoliza los trabajos prioritarios. |
