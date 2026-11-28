# Preguntas previstas del comité

| Pregunta | Respuesta defendible |
|---|---|
| ¿VIVO ya puede expedir manifiestos? | No. Está en trámite de habilitación; se diseña y prueba en simulación, con bloqueo productivo. |
| ¿Se venden manifiestos? | No es el modelo del núcleo. La expedición es gratuita y no puede condicionarse al pago; servicios adicionales solo después de revisión jurídica. |
| ¿Por qué no microservicios? | Equipo reducido y carga no demostrada. Módulos y worker separado cubren aislamiento inicial con menos operación. |
| ¿Por qué cola y outbox? | Persistir solicitud y trabajo juntos y separar procesamiento; se comparará con trabajos en BD antes de cerrar tecnología. |
| ¿El identificador interno impide duplicación RNDC? | No. Solo deduplicación local; una creación incierta se bloquea y concilia. |
| ¿Qué pasa si falla WhatsApp? | No se promete recepción extremo a extremo durante caída del canal. Medición separada y contingencia autorizada. |
| ¿Qué pasa si falla BD? | No se confirma recepción sin persistencia. Se requieren respaldo/restauración y RTO/RPO acordados. |
| ¿Quién autoriza? | Reglas verificables, permisos y vigencia bajo responsabilidad de VIVO; casos dudosos requieren revisión; IA solo extrae candidatos. |
| ¿Cómo evitan que dos workers expidan lo mismo? | Unicidad, reserva atómica, versión e intento persistido antes de red; recuperación incierta va a conciliación. |
| ¿Cómo cumplen la Ley 1581? | Controles de acceso, cifrado y retención contribuyen; falta revisión de finalidad, base, derechos y proveedor. No afirmamos cumplimiento certificado. |
| ¿Qué ocurre después del manifiesto? | Se conservan remesas, novedades y tareas de cumplido/cierre, inicialmente con procedimiento manual autorizado si no se automatizan. |
| ¿Cómo prueban los escenarios? | Plan VAL-01–10 con simuladores y criterios, pendiente de ejecución. |
