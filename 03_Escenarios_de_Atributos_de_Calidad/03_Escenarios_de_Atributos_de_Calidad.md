# 3. Escenarios de atributos de calidad

El enunciado exige tres atributos y sus seis partes. Se conservan los IDs EC-01, EC-02 y EC-03 para mantener historial; su prioridad deriva del nuevo negocio. Las medidas son objetivos de diseño a comprobar, no resultados medidos.

| Escenario | Driver | Evidencia esperada |
|---|---|---|
| [EC-01 – Disponibilidad](EC-01_Disponibilidad.md) | D-03 | Recepción persistente en falla externa. |
| [EC-02 – Integridad](EC-02_Integridad_de_los_Datos.md) | D-01 | No duplicar ni afirmar expedición sin evidencia. |
| [EC-03 – Seguridad](EC-03_Seguridad.md) | D-02 | Rechazo de operaciones sobre personas/vehículos ajenos. |

D-04 y D-05 se atienden transversalmente con bitácoras, adaptadores y pruebas de contrato. Ver [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).
