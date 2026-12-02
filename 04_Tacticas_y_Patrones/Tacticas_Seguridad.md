# Seguridad · EC-02

**Driver:** D-02. Las tácticas se seleccionan por su efecto sobre el escenario.

![Tácticas EC-02](diagramas/T_EC-02_Seguridad.svg)

[Ampliar diagrama](diagramas/T_EC-02_Seguridad.svg)

| ID local | Concepto | Tipo / categoría | Dónde | Mecanismo | Trade-off |
| --- | --- | --- | --- | --- | --- |
| T1 | Identificar y autenticar actores | Resistir | Identidad | Alta verificada, recuperación independiente y MFA de consola. | Fricción y soporte. |
| T2 | Autorizar y separar entidades | Resistir | API/worker | Actor, vehículo, vínculo, recurso, operación y vigencia; reglas compartidas. | Latencia y pruebas de aislamiento. |
| T3 | Validar entrada e integridad | Resistir/detectar | Gateway/documentos | Firma, tamaño/tipo, cuarentena y análisis; extracción no autoriza. | Costo y falsos rechazos. |
| T4 | Limitar exposición y cifrar | Resistir | BD/objetos | Cifrado en tránsito/reposo, secretos gestionados, logs sin datos personales. | Gestión de claves. |
| T5 | Detectar intrusión y restringir acceso | Detectar/reaccionar | Gateway/monitor | Limitar abuso, auditar, alertar y revocar sesiones. | Falsos positivos. |
| T6 | Auditoría e informar a actores | Reaccionar/recuperar | Auditoría/monitor | Evidencia protegida y atención de incidentes; no equivale a no repudio. | Costo y retención. |
| P1 | Security Gateway | Patrón | Entrada | Políticas comunes y entrada segura; autorización contextual en dominio. | Dependencia del gateway. |
| P2 | Intercepting Validator | Patrón | Entrada | Validar mensajes antes del dominio. | Latencia y mantenimiento. |

Los IDs son locales al escenario. Consultar [escenarios](../03_Escenarios_de_Atributos_de_Calidad/03_Escenarios_de_Atributos_de_Calidad.md) y [validaciones](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
