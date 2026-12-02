# Seguridad · EC-02

**Driver:** D-02 · **Escenario:** [EC-02](../03_Escenarios_de_Atributos_de_Calidad/EC-02_Seguridad.md).

**Fuentes:** tácticas de seguridad de clase (Bass, *QA-Security*), organizadas en **detectar, resistir, reaccionar y recuperarse** de ataques, y los patrones *Security Gateway* e *Intercepting Validator* de las mismas diapositivas. Como referencia complementaria, el estímulo corresponde al riesgo *API1: Broken Object Level Authorization* de OWASP API Security Top 10 (2023).

![Tácticas EC-02](diagramas/T_EC-02_Seguridad.svg)

[Ampliar diagrama](diagramas/T_EC-02_Seguridad.svg)

| ID | Táctica / patrón | Categoría | Fuente | Dónde se aplica | Atiende (respuesta → medida) | Trade-off |
| --- | --- | --- | --- | --- | --- | --- |
| T1 | Identificar actores | Resistir | Clase (Bass) | Identidad | Asocia el número a un usuario registrado y a sus vehículos y operaciones → base para revalidar el permiso | Alta y mantenimiento de datos. |
| T2 | Autenticar actores | Resistir | Clase (Bass) | Identidad y consola | Alta verificada, recuperación independiente y MFA en la consola → la identidad del intento es confiable | Fricción y soporte. |
| T3 | Autorizar actores | Resistir | Clase (Bass) | API y procesador de fondo | Revalida el permiso por actor, recurso, operación y vigencia antes de cualquier acción → 0 llamadas oficiales no autorizadas | Latencia; reglas compartidas entre API y procesador de fondo. |
| T4 | Separar entidades | Resistir | Clase (Bass) | Consultas y base de datos | Toda consulta filtra por el titular → 0 datos ajenos expuestos | Pruebas de aislamiento. |
| T5 | Limitar la exposición | Resistir | Clase (Bass) | API | Deniega con un mensaje genérico, sin confirmar si el recurso existe → 0 datos ajenos expuestos | Al usuario honesto le cuesta más entender el rechazo. |
| T6 | Cifrar datos | Resistir | Clase (Bass) | Base de datos y documentos | Protege los datos personales aunque otro control falle → 0 datos ajenos expuestos | Gestión de llaves. |
| T7 | Detectar intrusión | Detectar | Clase (Bass) | Monitor | Reconoce intentos repetidos sobre recursos ajenos → alerta ≤ 5 min tras 3 intentos | Falsos positivos. |
| T8 | Restringir inicio de sesión y revocar acceso | Reaccionar | Clase (Bass) | Identidad | Bloquea temporalmente ante abuso → alerta ante abuso | Puede bloquear a usuarios legítimos. |
| T9 | Informar a los actores | Reaccionar | Clase (Bass) | Monitor | Avisa al operador y a cumplimiento → alerta ≤ 5 min | Ruido de alertas. |
| T10 | Auditoría | Recuperar | Clase (Bass) | Auditoría | Audita el intento → 100 % de casos negativos auditados. No equivale a no repudio. | Costo y retención. |
| P1 | Security Gateway | Patrón | Clase (diapositivas) | Entrada | Único punto de entrada con TLS, firma del webhook y límites; el permiso se decide en T3 | Punto único de falla: se despliega redundante. |
| P2 | Intercepting Validator | Patrón | Clase (diapositivas) | Dentro del gateway | Valida firma y formato del mensaje antes de que llegue al dominio | Latencia y mantenimiento. |

La validación de archivos y la cuarentena de documentos son controles generales de la entrada (riesgo R-07). No responden a este escenario, cuyo estímulo es una solicitud sobre un recurso ajeno.

Los IDs son locales al escenario. Consultar [escenarios](../03_Escenarios_de_Atributos_de_Calidad/03_Escenarios_de_Atributos_de_Calidad.md) y [validaciones](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
