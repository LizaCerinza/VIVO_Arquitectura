workspace "VIVO" "Arquitectura objetivo - topología candidata con broker" {
  !identifiers hierarchical
  model {
    conductor = person "Conductor / propietario" "Solicita, confirma y consulta sus operaciones."
    operador = person "Operador VIVO" "Revisa excepciones y seguimiento."
    cumplimiento = person "Cumplimiento / administración" "Configura reglas, permisos y habilitación."
    whatsapp = softwareSystem "WhatsApp Business Platform" "Canal de mensajes y medios." "Externo"
    rndc = softwareSystem "RNDC" "Fuente oficial de resultados." "Externo"
    extractor = softwareSystem "Extracción documental" "OCR/IA de candidatos, opcional, sin autoridad." "Externo"
    vivo = softwareSystem "VIVO" "Gestión de operaciones de transporte" {
      gateway = container "Gateway" "Firma, TLS, validación y límites." "Proxy / Gateway"
      api = container "API de recepción y gestión" "Monolito modular; identidad, reglas, solicitudes." "Aplicación web" {
        webhook = component "Recepción y conversación" "Verifica eventos únicos y conserva progreso." "Módulo lógico"
        identidad = component "Identidad y vinculación" "Personas, vehículos, relaciones y vigencia." "Módulo lógico"
        documental = component "Gestión documental" "Metadatos, descargas y candidatos." "Módulo lógico"
        validacion = component "Validación y autorización" "Reglas compartidas, versión, permiso y confirmación." "Módulo lógico"
        solicitudes = component "Gestión de solicitudes" "Estado, identidad de negocio y seguimiento." "Módulo lógico"
        auditoria = component "Auditoría" "Decisiones y cambios protegidos." "Módulo lógico"
        relay = component "Relay de outbox" "Publicación confirmada si se usa broker." "Módulo lógico"
      }
      consola = container "Consola operativa" "Revisión, seguimiento y configuración." "SPA web"
      worker = container "Procesador de fondo" "Descarga, extracción, trámite, conciliación y avisos." "Proceso de fondo" {
        consumidor = component "Consumidor y reserva" "Deduplica, reserva atómicamente y asigna cupos." "Módulo lógico"
        procesar_docs = component "Procesamiento documental" "Descarga, analiza, extrae candidatos; nunca autoriza." "Módulo lógico"
        orquestador = component "Orquestador de trámite" "Revalida identidad, permiso, versión y habilitación." "Módulo lógico"
        adaptador = component "Adaptador RNDC" "Traduce contrato, timeout, circuito y límites." "Módulo lógico"
        conciliador = component "Conciliador" "Consulta segura y recuperación conciliada." "Módulo lógico"
        notificador = component "Notificador" "Entrega a destinatario verificado." "Módulo lógico"
      }
      bd = container "Base de datos" "Relacional ACID; estado, intentos, versiones y trabajo." "Relacional ACID"
      docs = container "Almacén documental" "Objetos privados, cifrados y verificados." "Objetos privados"
      cola = container "Cola durable" "Broker candidato; entrega al menos una vez y DLQ." "Broker"
      monitor = container "Monitor y alertas" "Métricas y alertas sin datos personales." "Observabilidad"
    }
    conductor -> whatsapp "Solicita y confirma" "Chat"
    operador -> vivo.consola "Revisa excepciones" "HTTPS"
    cumplimiento -> vivo.consola "Controla reglas y permisos" "HTTPS"
    whatsapp -> vivo.gateway "Eventos firmados" "HTTPS"
    vivo.consola -> vivo.gateway "Consulta y modifica" "HTTPS/JSON"
    vivo.gateway -> vivo.api "Entrada verificada" "HTTPS/JSON"
    vivo.api -> vivo.bd "Persiste evento, estado y trabajo" "SQL"
    vivo.api -> vivo.docs "Consulta soportes autorizados" "API privada"
    vivo.api -> vivo.cola "Registra trabajo / relay" "Mensajería"
    vivo.worker -> vivo.cola "Consume y confirma" "Mensajería"
    vivo.worker -> vivo.bd "Reserva, revalida, actualiza" "SQL"
    vivo.worker -> vivo.docs "Guarda y obtiene soportes" "API privada"
    vivo.worker -> extractor "Extrae candidatos" "Adaptador opcional"
    vivo.worker -> rndc "Tramita y consulta" "Servicio autorizado"
    vivo.worker -> whatsapp "Descarga medios y notifica" "HTTPS"
    vivo.api -> vivo.monitor "Métricas y alertas" "Telemetría"
    vivo.worker -> vivo.monitor "Errores, trabajos y circuitos" "Telemetría"
    vivo.monitor -> operador "Alerta incidencias" "Canal operativo"
    vivo.gateway -> vivo.api.webhook "Enruta eventos" "HTTPS"
    vivo.api.webhook -> vivo.api.identidad "Identifica solicitante" "Interna"
    vivo.api.webhook -> vivo.api.solicitudes "Registra evento y captura" "Interna"
    vivo.api.solicitudes -> vivo.api.documental "Gestiona soportes" "Interna"
    vivo.api.solicitudes -> vivo.api.validacion "Evalúa versión y reglas" "Interna"
    vivo.api.validacion -> vivo.api.identidad "Comprueba vigencia" "Interna"
    vivo.api.solicitudes -> vivo.api.auditoria "Registra cambios" "Interna"
    vivo.api.solicitudes -> vivo.bd "Persiste estado y trabajo" "SQL"
    vivo.api.identidad -> vivo.bd "Consulta vínculos" "SQL"
    vivo.api.documental -> vivo.bd "Registra metadatos" "SQL"
    vivo.api.documental -> vivo.docs "Consulta archivos" "API privada"
    vivo.api.validacion -> vivo.bd "Consulta reglas y guarda decisión" "SQL"
    vivo.api.auditoria -> vivo.bd "Agrega evidencia" "SQL"
    vivo.api.relay -> vivo.bd "Lee pendientes / confirma" "SQL"
    vivo.api.relay -> vivo.cola "Publica si broker" "Mensajería"
    vivo.worker.consumidor -> vivo.cola "Consume y confirma" "Mensajería"
    vivo.worker.consumidor -> vivo.bd "Reserva y verifica versión" "SQL"
    vivo.worker.consumidor -> vivo.worker.procesar_docs "Asigna documentos" "Interna"
    vivo.worker.consumidor -> vivo.worker.orquestador "Asigna trámite" "Interna"
    vivo.worker.consumidor -> vivo.worker.notificador "Asigna aviso" "Interna"
    vivo.worker.consumidor -> vivo.worker.conciliador "Asigna conciliación" "Interna"
    vivo.worker.procesar_docs -> whatsapp "Descarga medio" "HTTPS"
    vivo.worker.procesar_docs -> vivo.docs "Guarda archivo analizado" "API privada"
    vivo.worker.procesar_docs -> extractor "Solicita candidatos" "Adaptador"
    vivo.worker.procesar_docs -> vivo.bd "Guarda candidatos" "SQL"
    vivo.worker.orquestador -> vivo.bd "Revalida y registra intento" "SQL"
    vivo.worker.orquestador -> vivo.worker.adaptador "Comando autorizado" "Interna"
    vivo.worker.orquestador -> vivo.worker.conciliador "Deriva resultado incierto" "Interna"
    vivo.worker.conciliador -> vivo.bd "Registra evidencia" "SQL"
    vivo.worker.conciliador -> vivo.worker.adaptador "Consulta segura" "Interna"
    vivo.worker.adaptador -> rndc "Registra o consulta" "Servicio autorizado"
    vivo.worker.notificador -> vivo.bd "Verifica destinatario y guarda entrega" "SQL"
    vivo.worker.notificador -> vivo.docs "Lee documento autorizado" "API privada"
    vivo.worker.notificador -> whatsapp "Entrega resultado" "HTTPS"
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
        background #334155
        color #ffffff
      }
      element "Software System" {
        background #1d4ed8
        color #ffffff
      }
      element "Externo" {
        background #6d28d9
        color #ffffff
      }
      element "Container" {
        background #dbeafe
        color #172554
      }
      element "Component" {
        background #eff6ff
        color #172554
      }
    }
  }
}
