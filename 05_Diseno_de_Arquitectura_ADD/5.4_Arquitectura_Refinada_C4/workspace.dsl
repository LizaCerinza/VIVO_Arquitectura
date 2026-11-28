workspace "VIVO" "Arquitectura objetivo; no implementada ni habilitada para producción" {
  !identifiers hierarchical
  model {
    conductor = person "Conductor / propietario" "Solicita, confirma y consulta operaciones autorizadas."
    operador = person "Operador VIVO" "Revisa excepciones y seguimiento."
    cumplimiento = person "Responsable de cumplimiento / administrador" "Configura reglas y permisos; controla habilitación."
    whatsapp = softwareSystem "WhatsApp Business Platform" "Canal externo de mensajes y medios." "Externo"
    rndc = softwareSystem "RNDC" "Sistema oficial de registro de operaciones." "Externo"
    extractor = softwareSystem "Extracción documental (opcional)" "OCR/IA de candidatos; sin autoridad ni credenciales RNDC." "Externo"
    vivo = softwareSystem "VIVO" "Gestiona operaciones reales de una futura empresa transportadora habilitada." {
      gateway = container "Gateway" "Valida firma, entrada, TLS y límites." "Gateway / proxy"
      api = container "API de recepción y gestión" "Monolito modular: identidad, vinculación, operación de transporte, solicitud, reglas compartidas y auditoría." "Aplicación web" {
        webhook = component "Recepción y conversación" "Verifica eventos únicos; conserva progreso." "Componente lógico"
        identidad = component "Identidad y vinculación" "Personas, vehículos, relaciones y vigencia." "Componente lógico"
        documental = component "Gestión documental" "Metadatos, solicitudes de descarga y candidatos." "Componente lógico"
        validacion = component "Validación y autorización" "Reglas versionadas compartidas con el worker, permiso por operación y confirmación." "Componente lógico"
        solicitudes = component "Gestión de solicitudes" "Máquina de estados y seguimiento." "Componente lógico"
        auditoria = component "Auditoría" "Registra decisiones y cambios protegidos." "Componente lógico"
        relay = component "Relay de outbox" "Publica trabajo confirmado y tolera duplicados." "Componente lógico"
      }
      consola = container "Consola operativa" "Revisión, seguimiento y configuración autorizada." "SPA web"
      worker = container "Procesador de fondo" "Descarga/extracción, trámites, conciliación y notificaciones." "Worker separado" {
        consumidor = component "Consumidor y reserva" "Deduplica, reserva atómicamente y distribuye cupos por clase de trabajo." "Componente lógico"
        procesar_docs = component "Procesamiento documental" "Descarga, analiza y extrae candidatos, nunca autoriza." "Componente lógico"
        orquestador = component "Orquestador de trámite" "Valida permiso, habilitación, identidad de operación y versión usando reglas compartidas." "Componente lógico"
        adaptador = component "Adaptador RNDC" "Traduce contrato; timeouts, circuito y límites." "Componente lógico"
        conciliador = component "Conciliador" "Consulta segura, resultados inciertos y conciliación de recuperación." "Componente lógico"
        notificador = component "Notificador" "Entrega estado/documento al destinatario verificado." "Componente lógico"
      }
      bd = container "Base de datos" "Estados, versiones, permisos, outbox, intentos y evidencias." "Relacional ACID"
      docs = container "Almacén documental" "Archivos privados, cifrados y controlados." "Objetos privados"
      cola = container "Cola durable" "Trabajos persistentes y DLQ; entrega al menos una vez." "Broker"
      monitor = container "Monitor y alertas" "Métricas, circuitos, trabajos y alertas sin datos personales." "Observabilidad"
    }
    conductor -> whatsapp "Solicita y confirma" "Chat"
    operador -> vivo.consola "Revisa excepciones" "HTTPS"
    cumplimiento -> vivo.consola "Administra reglas y permisos" "HTTPS"
    whatsapp -> vivo.gateway "Envía eventos firmados" "HTTPS"
    vivo.consola -> vivo.gateway "Consulta y modifica según permiso" "HTTPS/JSON"
    vivo.gateway -> vivo.api "Enruta entrada verificada" "HTTPS/JSON"
    vivo.api -> vivo.bd "Persiste estado, evidencia y outbox" "SQL"
    vivo.api -> vivo.docs "Consulta soportes autorizados" "API privada"
    vivo.api -> vivo.cola "Publica trabajos del outbox si se elige broker" "Mensajería"
    vivo.api -> whatsapp "Responde estado de conversación" "HTTPS"
    vivo.worker -> vivo.cola "Consume trabajos" "Mensajería"
    vivo.worker -> vivo.bd "Reserva, revalida y actualiza estado" "SQL"
    vivo.worker -> vivo.docs "Guarda y obtiene soportes" "API privada"
    vivo.worker -> extractor "Extrae candidatos si está autorizado" "Adaptador"
    vivo.worker -> rndc "Tramita y consulta solo con permiso" "Servicio web autorizado"
    vivo.worker -> whatsapp "Descarga medios y notifica" "HTTPS"
    vivo.api -> vivo.monitor "Envía métricas y alertas" "Telemetría"
    vivo.worker -> vivo.monitor "Reporta errores y pendientes" "Telemetría"
    vivo.monitor -> operador "Alerta incidencias" "Canal operativo"
    vivo.gateway -> vivo.api.webhook "Enruta eventos y solicitudes" "HTTPS"
    vivo.api.webhook -> vivo.api.identidad "Identifica solicitante" "Llamada interna"
    vivo.api.webhook -> vivo.api.solicitudes "Registra evento y captura" "Llamada interna"
    vivo.api.solicitudes -> vivo.api.documental "Gestiona soportes" "Llamada interna"
    vivo.api.solicitudes -> vivo.api.validacion "Evalúa versión y reglas" "Llamada interna"
    vivo.api.validacion -> vivo.api.identidad "Comprueba vigencia y permiso" "Llamada interna"
    vivo.api.solicitudes -> vivo.api.auditoria "Registra cambios" "Llamada interna"
    vivo.api.solicitudes -> vivo.bd "Persiste estado y outbox" "SQL"
    vivo.api.identidad -> vivo.bd "Consulta identidades y vínculos" "SQL"
    vivo.api.documental -> vivo.bd "Registra metadatos" "SQL"
    vivo.api.documental -> vivo.docs "Consulta archivos autorizados" "API privada"
    vivo.api.validacion -> vivo.bd "Consulta reglas y guarda decisión" "SQL"
    vivo.api.auditoria -> vivo.bd "Agrega evidencia" "SQL"
    vivo.api.relay -> vivo.bd "Lee pendientes y marca confirmación" "SQL"
    vivo.api.relay -> vivo.cola "Publica trabajo" "Mensajería"
    vivo.worker.consumidor -> vivo.cola "Consume y confirma tras persistir" "Mensajería"
    vivo.worker.consumidor -> vivo.bd "Reserva y verifica versión" "SQL"
    vivo.worker.consumidor -> vivo.worker.procesar_docs "Asigna trabajo documental" "Interna"
    vivo.worker.consumidor -> vivo.worker.orquestador "Asigna trámite" "Interna"
    vivo.worker.consumidor -> vivo.worker.notificador "Asigna notificación" "Interna"
    vivo.worker.consumidor -> vivo.worker.conciliador "Asigna trabajo de conciliación" "Interna"
    vivo.worker.procesar_docs -> whatsapp "Descarga medio" "HTTPS"
    vivo.worker.procesar_docs -> vivo.docs "Guarda archivo analizado" "API privada"
    vivo.worker.procesar_docs -> extractor "Solicita candidatos" "Adaptador"
    vivo.worker.procesar_docs -> vivo.bd "Guarda candidatos y estado documental" "SQL"
    vivo.worker.orquestador -> vivo.bd "Revalida permiso y persiste intento/resultado" "SQL"
    vivo.worker.orquestador -> vivo.worker.adaptador "Ejecuta comando autorizado" "Interna"
    vivo.worker.orquestador -> vivo.worker.conciliador "Deriva resultado incierto" "Interna"
    vivo.worker.conciliador -> vivo.bd "Consulta y registra evidencia" "SQL"
    vivo.worker.conciliador -> vivo.worker.adaptador "Consulta oficial segura" "Interna"
    vivo.worker.adaptador -> rndc "Registra o consulta según autorización" "Servicio web"
    vivo.worker.notificador -> vivo.bd "Verifica destinatario y guarda entrega" "SQL"
    vivo.worker.notificador -> vivo.docs "Lee documento autorizado" "API privada"
    vivo.worker.notificador -> whatsapp "Entrega estado/documento" "HTTPS"
  }
  views {
    systemContext vivo "C1_Contexto" {
      include * conductor
      autoLayout lr
    }
    container vivo "C2_Contenedores" {
      include * conductor
      autoLayout lr
    }
    component vivo.api "C3_Componentes_API" {
      include *
      autoLayout lr
    }
    component vivo.worker "C3_Componentes_Procesador_RNDC" {
      include *
      autoLayout lr
    }
    styles {
      element "Person" {
        shape Person
        background #08427b
        color #ffffff
      }
      element "Software System" {
        background #1168bd
        color #ffffff
      }
      element "Externo" {
        background #64748b
        color #ffffff
      }
      element "Container" {
        background #438dd5
        color #ffffff
      }
      element "Component" {
        background #b9dcf5
        color #0b2742
      }
    }
  }
}
