# ADR-004 · Autorización por persona, vehículo y operación

## Estado
**Aprobado** · 2026-12-01.

## Contexto
VIVO es una sola transportadora, pero atiende a **muchos conductores y propietarios**, cada uno con sus vehículos, vínculos y operaciones (EC-02). Un usuario registrado podría pedir datos o expedir sobre un vehículo u operación que no le pertenece. Es el riesgo más común en APIs según OWASP: acceder a un objeto ajeno cambiando su identificador. Además:

- El **número de WhatsApp no basta** para probar identidad: los números cambian de dueño y las cuentas se pueden comprometer.
- Entre que una solicitud queda en la tabla de trabajos y el procesador de fondo la ejecuta, el **permiso puede revocarse**.
- La API y el procesador de fondo son procesos distintos (ADR-002), así que podrían evaluar reglas distintas.

**Alternativas evaluadas:**

| Alternativa | Patrón / táctica relacionada | A favor | En contra | Resultado |
|---|---|---|---|---|
| (a) Solo roles generales (conductor, administrador) | RBAC: control de acceso basado en roles; deja abierto OWASP API1 (*Broken Object Level Authorization*) | Simple. | Un conductor podría actuar sobre cualquier vehículo: no evita el acceso cruzado. | Descartada |
| (b) Filtrar en la interfaz | Seguridad del lado del cliente (antipatrón, OWASP) | Fácil de implementar. | Se salta llamando directamente a la API. | Descartada |
| (c) **Autorización por recurso en cada acción, en API y procesador de fondo, con reglas compartidas** | Autorización a nivel de objeto (OWASP API1) basada en atributos (ABAC); **Security Gateway** e **Intercepting Validator** (clase); principios de **mediación completa** y **denegación por defecto** (Saltzer & Schroeder); tácticas de Bass: **autenticar actores**, **autorizar actores**, **limitar acceso** y **limitar exposición** | Evita el acceso cruzado y la ejecución de permisos revocados. | Más consultas y más casos de prueba. | **Elegida** |

## Decisión
Toda acción se autoriza **por actor, recurso (persona, vehículo, operación), acción, vínculo y vigencia**:

1. **En la API** al recibir la solicitud, y **otra vez en el procesador de fondo** justo antes de ejecutar (revalidación).
2. Con **denegación por defecto** y **filtro obligatorio por titular** en todas las consultas.
3. Con una **biblioteca de reglas versionada** que comparten la API y el procesador de fondo.
4. **Identidad:** alta verificada con un código de un solo uso y validación del documento; el cambio de número y la recuperación de cuenta requieren verificación independiente y revocan las sesiones anteriores. **MFA obligatorio** en la consola.
5. **Mínimo privilegio:** el administrador **no** tiene permiso automático para expedir.

**Por qué:** solo la autorización por recurso en cada acción cumple las medidas de EC-02 (0 datos ajenos y 0 llamadas oficiales no autorizadas). La revalidación en el procesador de fondo cubre el caso de un permiso revocado mientras el trabajo esperaba.

## Consecuencias
- (+) Bloquea el acceso cruzado y la ejecución de permisos revocados.
- (+) Una sola fuente de reglas evita que la API y el procesador de fondo decidan distinto.
- (−) Más consultas por acción (latencia) y más casos de prueba.
- (−) Más soporte: alta, cambio de número y recuperación de cuenta.
- (−) Si una llamada al RNDC alcanzó a salir antes de una revocación, no se puede deshacer localmente: se concilia (ADR-005).

## Cumplimiento
- **Matriz de pruebas negativas** de permisos (VAL-03/07/09): cada actor contra recursos ajenos, revocación entre el registro del trabajo y su ejecución, cuenta comprometida y cambio de versión de reglas. Meta: 0 datos ajenos y 0 llamadas no autorizadas.
- **Prueba automática:** ningún repositorio expone consultas sin filtro por titular.

## Notas
- **Autoras:** Liza Cerinza, Valentina Luna · **Aprobado:** 2026-12-01.
- **Fuentes de patrones y tácticas:** Bass, Clements & Kazman (catálogo de tácticas de clase); Nygard, *Release It!*; Hohpe & Woolf, *Enterprise Integration Patterns*; Evans, *Domain-Driven Design*; Microsoft, *Cloud Design Patterns*; OWASP.
- **Relacionado con:** ADR-005 (conciliación), ADR-007 (documentos); escenario EC-02; riesgos R-01, R-03, R-07, R-18 y R-19; controles en 5.6.
- Ver [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
