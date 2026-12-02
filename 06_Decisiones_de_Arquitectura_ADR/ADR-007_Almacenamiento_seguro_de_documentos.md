# ADR-007 · Almacenamiento seguro y ciclo de vida documental

## Estado
**Aprobado** · 2026-12-01.

## Contexto
VIVO guarda documentos sensibles: identificaciones, facturas, manifiestos y evidencias (RF-05, RF-15, RF-18). Estos documentos:

- contienen **datos personales** protegidos por la Ley 1581 (RT-03, D-02);
- son **evidencia** de lo que pasó en cada operación (D-04 Trazabilidad);
- deben **conservarse** un tiempo y luego archivarse o eliminarse (archivabilidad, Punto 2), con un plazo que el negocio aún no ha aprobado (SP-04).

**Alternativas evaluadas:**

| Alternativa | Patrón / táctica relacionada | A favor | En contra | Resultado |
|---|---|---|---|---|
| (a) Guardar los archivos dentro de la base de datos | Archivos como BLOB en la base de datos | Una sola copia de seguridad. | La base de datos crece mucho, se vuelve lenta y más cara de respaldar. | Descartada |
| (b) Enlaces públicos en un almacenamiento externo | Contenedor de acceso público (antipatrón: exposición de datos sensibles) | Fácil de compartir. | Cualquiera con el enlace ve datos personales. | Descartada |
| (c) **Almacén de objetos privado y cifrado, con referencia en la base de datos** | *Claim Check* (Hohpe & Woolf): la BD y los trabajos llevan solo la referencia; *Valet Key* (Microsoft): enlaces temporales autorizados; cuarentena de archivos; tácticas de Bass: **cifrar datos**, **limitar exposición**, **verificar la integridad** (hash) y **auditoría** | Aísla los archivos, controla el acceso y no carga la BD. | Hay que mantener coherentes la BD y el almacén. | **Elegida** |

## Decisión
1. Los documentos se guardan en un **almacén de objetos privado y cifrado**. La base de datos guarda los metadatos, la referencia y un **hash** de integridad.
2. Antes de aceptarlo, cada archivo pasa por **validación de tipo y tamaño** y queda en **cuarentena** hasta su análisis.
3. El acceso se da solo con **enlaces temporales autorizados** y queda **auditado**. **Nunca** hay enlaces públicos permanentes, y los trabajos pendientes no llevan documentos ni secretos, solo referencias.
4. **Retención:** el plazo se fija **por tipo de documento** y lo aprueba el responsable de cumplimiento (SP-04). **Mientras no haya un plazo aprobado, VIVO no elimina ningún documento** y el acceso queda restringido. Una vez aprobado el plazo, los documentos vencidos se archivan o eliminan de forma automática y auditada.
5. Al restaurar una copia de seguridad, se **verifica la coherencia** entre la base de datos y el almacén (ADR-008).

**Por qué:** un almacén privado separado protege los datos personales y no satura la base de datos. Además, la regla de «no eliminar sin plazo aprobado» evita perder evidencias por una política que aún no existe.

## Consecuencias
- (+) Exposición mínima de datos personales.
- (+) Evidencia verificable con el hash.
- (+) La BD queda liviana.
- (−) Hay que coordinar las referencias y limpiar los archivos huérfanos.
- (−) Mientras no haya plazo aprobado, el almacenamiento crece sin depuración.
- El hash prueba que el archivo no cambió, pero **no prueba quién lo creó**. La bitácora no equivale a no repudio.

## Cumplimiento
- **Pruebas** (VAL-03/04/07/13/15): acceso ajeno bloqueado, archivos hostiles aislados en cuarentena, verificación de hash, restauración coherente y logs sin datos sensibles.
- **Revisión de cumplimiento:** aprobación del plazo de retención por tipo de documento antes de producción.

## Notas
- **Autoras:** Liza Cerinza, Valentina Luna · **Aprobado:** 2026-12-01.
- **Fuentes de patrones y tácticas:** Bass, Clements & Kazman (catálogo de tácticas de clase); Nygard, *Release It!*; Hohpe & Woolf, *Enterprise Integration Patterns*; Evans, *Domain-Driven Design*; Microsoft, *Cloud Design Patterns*; OWASP.
- **Relacionado con:** ADR-002 (descarga de documentos), ADR-004 (autorización), ADR-008 (restauración); riesgos R-04, R-07 y R-11.
- El cifrado, por sí solo, no acredita el cumplimiento de la Ley 1581. Ver [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
