# ADR-006 · Separar extracción documental y autorización

## Estado
**Aprobado** · 2026-12-01.

## Contexto
Para reducir la digitación (MN-02), VIVO extrae datos de los soportes que envía el usuario: identificaciones, facturas y remisiones (RF-05 a RF-10). Pero:

- La extracción automática (OCR o IA) **se equivoca**, y un documento puede ser **falso aunque se lea bien**.
- Los archivos pueden ser **maliciosos** (D-02).
- Un dato mal extraído que llegue al RNDC produce un manifiesto erróneo (D-01).

**Alternativas evaluadas:**

| Alternativa | Patrón / táctica relacionada | A favor | En contra | Resultado |
|---|---|---|---|---|
| (a) Captura manual completa | Sin automatización: entrada manual | Sin errores de extracción automática. | Mucha digitación: no cumple MN-02. | Descartada como modo principal; queda como respaldo |
| (b) **Extracción asistida: OCR/IA propone, reglas y personas deciden** | Humano en el ciclo (*human-in-the-loop*); **Intercepting Validator** (clase) para las reglas deterministas; adaptador aislado del proveedor con concurrencia limitada (*Bulkhead*, Nygard); tácticas de Bass: **limitar acceso**, **separar entidades** y **validar entradas** | Reduce la digitación sin ceder la decisión. | Costo, latencia y una revisión cuando hay dudas. | **Elegida** |
| (c) Agente autónomo que extrae y tramita | Agente con herramientas y credenciales: riesgo de **agencia excesiva** (OWASP Top 10 para aplicaciones con LLM) | Mínima intervención humana. | Daría a un componente no determinista el poder de expedir; inaceptable para D-01 y D-02. | Descartada |

## Decisión
1. La extracción produce solo **candidatos**: cada valor guarda una referencia al documento, campo y versión de origen.
2. Los candidatos pasan por **reglas deterministas** y por la **confirmación del solicitante**. Si hay inconsistencias o baja confianza, van a **revisión humana**.
3. **Ningún candidato autoriza por sí solo.** El extractor no tiene credenciales del RNDC ni herramientas para tramitar.
4. El proveedor de extracción se usa a través de un **adaptador aislado**, con concurrencia limitada y **solo los datos mínimos** necesarios.
5. **Umbral de uso:** un campo se acepta como candidato automático si en el conjunto de prueba alcanza una exactitud de 95 % o más. Si queda por debajo, ese campo se captura de forma manual asistida.

**Por qué:** la extracción asistida es la única opción que reduce la digitación (MN-02) sin entregar la decisión de expedir a un componente que se equivoca (D-01) ni exponer credenciales (D-02).

## Consecuencias
- (+) Menos digitación para el operador y el usuario.
- (+) El extractor no puede expedir ni ver secretos.
- (−) Costo y latencia del proveedor de extracción.
- (−) Revisión humana cuando hay dudas.
- (−) Un cambio de modelo o de proveedor obliga a volver a medir la exactitud.
- La extracción **no certifica autenticidad**: un documento falso bien leído debe detectarse por reglas o revisión.

## Cumplimiento
- **Conjunto de documentos sintéticos** (VAL-07/12/14): legibles, incorrectos, hostiles y con enlaces vencidos. Se mide la exactitud por campo frente al umbral de 95 % y la tasa de revisión.
- **Prueba automática:** ningún candidato cambia un estado oficial sin pasar por reglas y confirmación.

## Notas
- **Autoras:** Liza Cerinza, Valentina Luna · **Aprobado:** 2026-12-01.
- **Fuentes de patrones y tácticas:** Bass, Clements & Kazman (catálogo de tácticas de clase); Nygard, *Release It!*; Hohpe & Woolf, *Enterprise Integration Patterns*; Evans, *Domain-Driven Design*; Microsoft, *Cloud Design Patterns*; OWASP.
- **Relacionado con:** ADR-004 (autorización), ADR-007 (almacenamiento), ADR-009 (prioridad de trabajos); riesgos R-03, R-07, R-09, R-11, R-16 y R-17.
- El 95 % es un umbral de diseño, no una medición. Ver [ADD](../05_Diseno_de_Arquitectura_ADD/05_Diseno_de_Arquitectura_ADD.md) y [plan de validación](../08_Evaluacion_de_Arquitectura/Plan_de_Validacion.md).

---
[Volver al índice general](../README.md)
