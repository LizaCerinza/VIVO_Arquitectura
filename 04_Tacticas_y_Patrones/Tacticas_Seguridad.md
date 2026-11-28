# Seguridad · EC-03

**Driver:** D-02. Las tácticas se seleccionan por su efecto en el escenario y no por cantidad de patrones. Ver [escenarios](../03_Escenarios_de_Atributos_de_Calidad/03_Escenarios_de_Atributos_de_Calidad.md).

![Tácticas y patrones EC-03](diagramas/T_EC-03_Seguridad.svg)

| ID local | Concepto | Tipo/categoría | Dónde | Mecanismo / justificación | Trade-off |
|---|---|---|---|---|---|
| T1 | Identificar y autenticar actores | Resistir | Identidad | Alta verificada; canal no prueba identidad por sí solo; consola con MFA. | Fricción y soporte. |
| T2 | Autorizar actores y separar entidades | Resistir | Autorización, consultas y worker | Permiso por persona, vínculo, vehículo, solicitud y operación; mínimo privilegio y revocación. | Latencia y pruebas de aislamiento. |
| T3 | Validar entrada e integridad del mensaje | Resistir/detectar | Gateway y documentos | Firma webhook, tamaño/tipo, cuarentena y análisis; datos extraídos no son autoridad. | Costo de procesamiento; falsos rechazos. |
| T4 | Limitar exposición y cifrar | Resistir | BD y almacén documental | Acceso privado, cifrado en tránsito/reposo, credenciales en gestor de secretos; sin datos personales en logs. | Gestión de claves y permisos. |
| T5 | Detectar intrusión y restringir acceso | Detectar/reaccionar | Gateway, identidad y monitor | Registrar abuso, limitar intentos y alertar con revisión; evitar bloqueo abusivo. | Falsos positivos. |
| T6 | Auditoría e informar a actores | Recuperar/reaccionar | Auditoría y monitor | Evidencias protegidas y revisión de incidentes; no confundir auditoría con no repudio. | Costo y retención; no prueba identidad por sí sola. |
| P1 | Security Gateway | Patrón | Entrada | Control de entrada y políticas comunes; no sustituye autorización de negocio. | Punto de falla; redundancia según objetivo. |
| P2 | Intercepting Validator | Patrón | Entrada | Validar mensajes antes de llegar al dominio. | Latencia y mantenimiento de reglas. |

Los IDs de esta tabla son locales al escenario (p. ej., EC-03/T1). La disponibilidad depende de toda la cadena interna; la idempotencia externa y condiciones de consulta dependen del contrato RNDC. Validar con el plan del punto 8, no declarar garantías antes de probar.
