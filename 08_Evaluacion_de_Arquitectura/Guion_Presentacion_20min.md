# Guion de la sustentación (20 minutos)

## 1. VIVO — 1 min
Presentar el proyecto como arquitectura objetivo de una futura empresa de transporte; no una venta de documentos.

**En pantalla:** PUJ · Maestría en Ingeniería de Software · Arquitectura de Software 2026-2; Liza Cerinza · Valentina Luna | Eduard Correa

## 2. El problema real — 2 min
Explicar el flujo manual, documentos y responsabilidad. VIVO está en trámite de habilitación; no se expide en pruebas. Diferenciar transporte público y privado.

**En pantalla:** Recepción por WhatsApp, validación documental y operación real.; RNDC es fuente oficial; VIVO responde por las operaciones que autoriza.; Expedición gratuita; suscripciones futuras fuera del alcance y sujetas a revisión.

## 3. Metas y alcance — 1 min
Presentar MN-01 a MN-06, actores y 22 RF agrupados. Carga es hipótesis, no estadística.

**En pantalla:** Registro y vinculación de conductor/vehículo; captura y validación.; Remesas, manifiesto, conciliación, entrega y seguimiento.; 1.500 solicitudes/día como carga de diseño; p95 interno ≤3 s propuesto.

## 4. Drivers — 1 min
Justificar orden por costo de falla, impacto estructural e incertidumbre; seguridad e integridad se distinguen.

**En pantalla:** D-01 Integridad · D-02 Seguridad · D-03 Disponibilidad; D-04 Trazabilidad · D-05 Interoperabilidad; Restricciones: RNDC autorizado, WhatsApp, privacidad, equipo pequeño y simulación.

## 5. Tres escenarios — 3 min
Recorrer las seis partes por escenario, con medidas controladas. No prometer resultados no probados.

**En pantalla:** EC-01: RNDC caído 30 min; recepción persistente, p95 interno ≤3 s.; EC-02: respuesta perdida; no recrear mientras incierta, cero duplicados en prueba.; EC-03: identidad/vehículo ajeno o revocado; negar y auditar.

## 6. ADD: alternativas y decisiones — 2 min
Comparar síncrono, modular con trabajos BD, modular con worker y cola, microservicios. Explicar I1–I5, interfaces y evidencias.

**En pantalla:** Monolito modular + worker separado; cola y outbox sujetos a prueba comparativa.; Adaptadores, autorización por operación, almacenamiento privado.; El OCR/IA propone campos; las reglas y los permisos autorizan.

## 7. C4 · contexto — 1 min
Mostrar límites y actores; RNDC y WhatsApp no están bajo control de VIVO.

**En pantalla:** VIVO es software de una sola futura transportadora.

## 8. C4 · contenedores — 2 min
Mostrar ocho contenedores, dependencia BD, outbox, archivos y monitoreo. Precisar que dos ejecutables no son un único despliegue.

**En pantalla:** API principal y worker independiente; cola durable; BD y almacén documental.

## 9. C4 · componentes de la API — 1 min
Identidad, vínculo, documentos, autorización, solicitudes, auditoría y relay. Explicar autorización contextual.

**En pantalla:** No confiar exclusivamente en el teléfono o en un filtro de pantalla.

## 10. C4 · componentes del worker — 1 min
Explicar reserva atómica, extracción separada, orquestador, adaptador, conciliador y notificaciones.

**En pantalla:** Resultado incierto → conciliación, nunca reenvío a ciegas.

## 11. ADR y compromisos — 2 min
Presentar ADR-001 a 007 y destacar consecuencias negativas y cómo se comprobarán.

**En pantalla:** Modular + worker; ingreso persistente; adaptador RNDC.; Autorización contextual; estados/conciliación; extracción separada; almacén seguro.; Costo: más espera en conciliación, infraestructura y revisión.

## 12. Riesgos y mitigación — 2 min
Mostrar matriz 3×3, riesgos altos y medidas; aclarar responsables y residual objetivo.

**En pantalla:** R-01/R-02: habilitación y duplicación externa.; R-03/R-07/R-11: identidad, datos, documentos y extracción.; R-04/R-05/R-08: pérdida, fallas y concurrencia.

## 13. Cierre — 1 min
Resumir VAL-01 a VAL-10; riesgos pendientes. Pedir al comité revisar los compromisos.

**En pantalla:** No se ejecutaron pruebas funcionales ni trámites reales.; Validar habilitación, contrato, reglas, privacidad y recuperación antes de producción.

Reparto propuesto: primera parte (diapositivas 1–6, 10 min) una integrante; segunda parte (7–13, 10 min) la otra. Ensayar y ajustar sin exceder 20 minutos. Los roles de exposición se acuerdan entre las integrantes.
