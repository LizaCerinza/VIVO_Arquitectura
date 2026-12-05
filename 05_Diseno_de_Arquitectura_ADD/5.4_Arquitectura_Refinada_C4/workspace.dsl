workspace "VIVO" "Arquitectura de VIVO: monolito modular + worker con tabla de trabajos en la BD (ADR-001, ADR-002), con Java 21 + Spring Boot (ADR-010), desplegada en AWS." {

  !identifiers hierarchical

  model {
    # ---------- Personas ----------
    conductor = person "Conductor / propietario" "Solicita, confirma y consulta sus operaciones por WhatsApp."
    operador = person "Operador VIVO" "Revisa excepciones y hace seguimiento."
    cumplimiento = person "Cumplimiento / administración" "Configura reglas, permisos y habilitación."

    # ---------- Sistemas externos ----------
    whatsapp = softwareSystem "WhatsApp Business Platform" "Canal de mensajes y documentos (enlaces temporales)." "Externo"
    rndc = softwareSystem "RNDC" "Registro oficial de manifiestos. Intermitente y con límites de uso." "Externo"
    extractor = softwareSystem "Extracción documental (OCR/IA)" "Propone candidatos de datos; no tiene autoridad para expedir." "Externo"

    # ---------- Sistema VIVO ----------
    vivo = softwareSystem "VIVO" "Gestión de manifiestos electrónicos de carga por WhatsApp." {

      gateway = container "Gateway" "Verifica firma de WhatsApp, TLS, autenticación y límites de uso." "API Gateway + WAF" "Control"

      consola = container "Consola operativa" "Revisión de excepciones, seguimiento y configuración." "React + TypeScript (SPA)" "Web"

      api = container "API de recepción y gestión" "Monolito modular: recibe, valida, guarda solicitud y trabajo en una transacción y responde de inmediato." "Java 21 · Spring Boot 3 · Spring Modulith (modo API)" {
        recepcion = component "Recepción y conversación" "Recibe eventos de WhatsApp, descarta duplicados y conserva el progreso de la conversación." "Módulo Spring Modulith"
        identidad = component "Identidad y vinculación" "Personas, vehículos, vínculos y vigencia; MFA en la consola." "Módulo · Spring Security" "Control"
        validacion = component "Validación y autorización" "Autorización por recurso y reglas versionadas compartidas con el worker." "Módulo · Spring Security" "Control"
        solicitudes = component "Gestión de solicitudes" "Estado de la solicitud, identidad de la operación y registro del trabajo pendiente." "Módulo Spring Modulith"
        documental = component "Gestión documental" "Metadatos, candidatos y enlaces temporales a documentos." "Módulo Spring Modulith"
        auditoria = component "Auditoría" "Bitácora de solo agregado de decisiones y cambios." "Módulo Spring Modulith" "Control"
      }

      worker = container "Worker" "Toma trabajos de la tabla de trabajos y hace lo lento o externo: descarga, extracción, trámite, conciliación y avisos." "Java 21 · Spring Boot 3 (misma imagen, modo worker)" {
        planificador = component "Planificador de trabajos" "Toma trabajos con bloqueo de fila (SKIP LOCKED), aplica cupos y prioridad por clase." "Módulo · Spring JDBC" "Control"
        procesar_docs = component "Procesamiento documental" "Descarga, pone en cuarentena, analiza y extrae candidatos; nunca autoriza." "Módulo Spring Modulith"
        orquestador = component "Orquestador de trámite" "Revalida permiso, versión y habilitación; registra el intento antes de llamar." "Módulo Spring Modulith" "Control"
        adaptador = component "Adaptador RNDC" "Capa anticorrupción: tiempo límite, Circuit Breaker, límite de ritmo y simulador." "Módulo · Resilience4j"
        conciliador = component "Conciliador" "Verifica resultados inciertos con el RNDC antes de recrear; deriva a revisión." "Módulo Spring Modulith" "Control"
        notificador = component "Notificador" "Entrega resultados al destinatario verificado." "Módulo Spring Modulith"
      }

      bd = container "Base de datos" "Estado, intentos, evidencia, bitácora y tabla de trabajos (misma transacción)." "PostgreSQL 16" "Database"
      docs = container "Almacén documental" "Documentos privados y cifrados; acceso con enlaces temporales." "Amazon S3" "Storage"
      monitor = container "Monitor y alertas" "Métricas, trazas y alertas sin datos personales." "OpenTelemetry + CloudWatch" "Control"
    }

    # ---------- Relaciones de contexto y contenedores ----------
    conductor -> whatsapp "Solicita y confirma" "Chat"
    operador -> vivo.consola "Revisa excepciones" "HTTPS"
    cumplimiento -> vivo.consola "Configura reglas y permisos" "HTTPS"
    whatsapp -> vivo.gateway "Envía eventos firmados" "HTTPS / webhook"
    vivo.consola -> vivo.gateway "Consulta y modifica" "HTTPS / JSON"
    vivo.gateway -> vivo.api "Entrada verificada" "HTTPS / JSON"
    vivo.api -> vivo.bd "Guarda solicitud y trabajo en una transacción" "SQL"
    vivo.api -> vivo.docs "Genera enlaces temporales autorizados" "API privada"
    vivo.worker -> vivo.bd "Toma trabajos y registra resultados" "SQL"
    vivo.worker -> vivo.docs "Guarda y lee documentos" "API privada"
    vivo.worker -> extractor "Solicita candidatos" "HTTPS"
    vivo.worker -> rndc "Tramita y consulta" "Servicio web autorizado"
    vivo.worker -> whatsapp "Descarga documentos y notifica" "HTTPS"
    vivo.api -> vivo.monitor "Métricas y trazas" "Telemetría"
    vivo.worker -> vivo.monitor "Errores, antigüedad de trabajos y circuito" "Telemetría"
    vivo.monitor -> operador "Alerta incidencias" "Correo / chat"

    # ---------- Componentes de la API ----------
    vivo.gateway -> vivo.api.recepcion "Enruta eventos" "HTTPS"
    vivo.gateway -> vivo.api.identidad "Enruta acciones de la consola" "HTTPS"
    vivo.api.recepcion -> vivo.api.identidad "Identifica al solicitante" "Interna"
    vivo.api.recepcion -> vivo.api.solicitudes "Registra evento y captura" "Interna"
    vivo.api.solicitudes -> vivo.api.validacion "Autoriza por recurso y valida reglas" "Interna"
    vivo.api.validacion -> vivo.api.identidad "Comprueba vínculo y vigencia" "Interna"
    vivo.api.solicitudes -> vivo.api.documental "Asocia soportes" "Interna"
    vivo.api.solicitudes -> vivo.api.auditoria "Registra decisiones" "Interna"
    vivo.api.solicitudes -> vivo.bd "Guarda solicitud y trabajo (misma transacción)" "SQL"
    vivo.api.identidad -> vivo.bd "Consulta vínculos" "SQL"
    vivo.api.validacion -> vivo.bd "Consulta reglas vigentes" "SQL"
    vivo.api.documental -> vivo.bd "Registra metadatos" "SQL"
    vivo.api.documental -> vivo.docs "Genera enlaces temporales" "API privada"
    vivo.api.auditoria -> vivo.bd "Agrega a la bitácora" "SQL"

    # ---------- Componentes del worker ----------
    vivo.worker.planificador -> vivo.bd "Toma trabajos (FOR UPDATE SKIP LOCKED)" "SQL"
    vivo.worker.planificador -> vivo.worker.procesar_docs "Asigna descargas y extracción" "Interna"
    vivo.worker.planificador -> vivo.worker.orquestador "Asigna trámite" "Interna"
    vivo.worker.planificador -> vivo.worker.conciliador "Asigna conciliación" "Interna"
    vivo.worker.planificador -> vivo.worker.notificador "Asigna avisos" "Interna"
    vivo.worker.procesar_docs -> whatsapp "Descarga el documento" "HTTPS"
    vivo.worker.procesar_docs -> vivo.docs "Guarda el documento" "API privada"
    vivo.worker.procesar_docs -> extractor "Solicita candidatos" "HTTPS"
    vivo.worker.procesar_docs -> vivo.bd "Guarda candidatos" "SQL"
    vivo.worker.orquestador -> vivo.bd "Revalida y registra el intento" "SQL"
    vivo.worker.orquestador -> vivo.worker.adaptador "Envía comando autorizado" "Interna"
    vivo.worker.orquestador -> vivo.worker.conciliador "Deriva resultado incierto" "Interna"
    vivo.worker.conciliador -> vivo.worker.adaptador "Consulta el estado (solo lectura)" "Interna"
    vivo.worker.conciliador -> vivo.bd "Registra evidencia o revisión" "SQL"
    vivo.worker.adaptador -> rndc "Crea o consulta" "Servicio web autorizado"
    vivo.worker.notificador -> vivo.bd "Verifica destinatario y registra entrega" "SQL"
    vivo.worker.notificador -> whatsapp "Entrega el resultado" "HTTPS"

    # ---------- Despliegue en AWS ----------
    produccion = deploymentEnvironment "Producción" {
      deploymentNode "Meta" "" "Nube de Meta" {
        softwareSystemInstance whatsapp
      }
      deploymentNode "Ministerio de Transporte" "" "Servicio web oficial" {
        softwareSystemInstance rndc
      }
      navegador = deploymentNode "Navegador" "" "Chrome, Edge, Firefox" {
        consolaNavegador = containerInstance vivo.consola
      }

      aws = deploymentNode "Amazon Web Services" "" "" "Amazon Web Services - Cloud" {
        region = deploymentNode "sa-east-1 (São Paulo)" "" "" "Amazon Web Services - Region" {

          waf = infrastructureNode "AWS WAF" "Filtra ataques comunes y limita peticiones." "" "Amazon Web Services - WAF"
          cloudfront = infrastructureNode "Amazon CloudFront + S3" "Publica la consola (SPA)." "" "Amazon Web Services - CloudFront"
          cognito = infrastructureNode "Amazon Cognito" "Usuarios de la consola con MFA." "" "Amazon Web Services - Cognito"

          apigw = deploymentNode "Amazon API Gateway" "" "HTTP API" "Amazon Web Services - API Gateway" {
            gatewayInst = containerInstance vivo.gateway
          }

          vpc = deploymentNode "VPC" "" "Subredes privadas en 2 zonas de disponibilidad" "Amazon Web Services - Virtual private cloud VPC" {
            alb = infrastructureNode "Application Load Balancer" "Reparte tráfico entre tareas de la API." "" "Amazon Web Services - Elastic Load Balancing Application Load Balancer"

            fargate = deploymentNode "Amazon ECS on Fargate" "" "Contenedores sin servidores que administrar" "Amazon Web Services - Fargate" {
              servicioApi = deploymentNode "Servicio API" "" "2 tareas, una por zona" "Amazon Web Services - Elastic Container Service" 2 {
                apiInst = containerInstance vivo.api
              }
              servicioProcesador = deploymentNode "Servicio Worker" "" "Tarea con reinicio automático" "Amazon Web Services - Elastic Container Service" {
                workerInst = containerInstance vivo.worker
              }
            }

            rds = deploymentNode "Amazon RDS for PostgreSQL" "" "Multi-AZ, cifrada con KMS, copias automáticas" "Amazon Web Services - RDS" {
              bdInst = containerInstance vivo.bd
            }
          }

          s3 = deploymentNode "Amazon S3" "" "Bucket privado, SSE-KMS, versionado y ciclo de vida" "Amazon Web Services - Simple Storage Service" {
            docsInst = containerInstance vivo.docs
          }
          deploymentNode "Amazon CloudWatch" "" "Métricas, logs y alarmas" "Amazon Web Services - CloudWatch" {
            containerInstance vivo.monitor
          }
          deploymentNode "Amazon Textract" "" "OCR administrado" "Amazon Web Services - Textract" {
            softwareSystemInstance extractor
          }

          secrets = infrastructureNode "AWS Secrets Manager" "Credenciales del RNDC y de WhatsApp." "" "Amazon Web Services - Secrets Manager"
          kms = infrastructureNode "AWS KMS" "Llaves de cifrado de RDS y S3." "" "Amazon Web Services - Key Management Service"
          backup = infrastructureNode "AWS Backup" "Copias de RDS y S3 en otra región." "" "Amazon Web Services - Backup"
        }
      }

      navegador.consolaNavegador -> aws.region.cloudfront "Carga la consola" "HTTPS"
      navegador.consolaNavegador -> aws.region.cognito "Inicia sesión con MFA" "HTTPS"
      aws.region.waf -> aws.region.apigw.gatewayInst "Protege" ""
      aws.region.apigw.gatewayInst -> aws.region.vpc.alb "Enlaza con la red privada" "VPC Link"
      aws.region.vpc.alb -> aws.region.vpc.fargate.servicioApi.apiInst "Reparte tráfico" "HTTPS"
      aws.region.vpc.fargate.servicioApi.apiInst -> aws.region.secrets "Lee credenciales" ""
      aws.region.vpc.fargate.servicioProcesador.workerInst -> aws.region.secrets "Lee credenciales del RNDC" ""
      aws.region.secrets -> aws.region.kms "Cifra secretos" ""
      aws.region.backup -> aws.region.vpc.rds.bdInst "Copia la base de datos" ""
      aws.region.backup -> aws.region.s3.docsInst "Copia documentos" ""
    }
  }

  views {
    systemContext vivo "C1_Contexto" "C4 · Nivel 1 · Contexto de VIVO" {
      include *
      autoLayout tb 300 200
    }

    container vivo "C2_Contenedores" "C4 · Nivel 2 · Contenedores de VIVO" {
      include *
      autoLayout tb 300 200
    }

    component vivo.api "C3_Componentes_API" "C4 · Nivel 3 · Componentes de la API" {
      include *
      autoLayout tb 300 200
    }

    component vivo.worker "C3_Componentes_Procesador_RNDC" "C4 · Nivel 3 · Componentes del worker" {
      include *
      autoLayout tb 300 200
    }

    dynamic vivo "Secuencia_Recepcion_Tramite" "Flujo principal · Recepción de una solicitud y trámite ante el RNDC" {
      conductor -> whatsapp "Envía la solicitud y los documentos"
      whatsapp -> vivo.gateway "Envía el evento firmado"
      vivo.gateway -> vivo.api "Entrada verificada"
      vivo.api -> vivo.bd "Guarda solicitud y trabajo en una transacción; luego responde «recibido»"
      vivo.worker -> vivo.bd "Toma el trabajo (SKIP LOCKED)"
      vivo.worker -> whatsapp "Descarga los documentos"
      vivo.worker -> vivo.docs "Guarda los documentos"
      vivo.worker -> extractor "Solicita candidatos de datos"
      vivo.worker -> rndc "Tramita el manifiesto"
      vivo.worker -> vivo.bd "Registra resultado y evidencia"
      vivo.worker -> whatsapp "Envía el resultado al conductor"
      autoLayout lr
    }

    dynamic vivo.worker "Secuencia_Conciliacion" "EC-01 · Respuesta perdida del RNDC y conciliación" {
      vivo.worker.planificador -> vivo.worker.orquestador "Asigna el trámite"
      vivo.worker.orquestador -> vivo.bd "Revalida y registra el intento"
      vivo.worker.orquestador -> vivo.worker.adaptador "Envía la creación"
      vivo.worker.adaptador -> rndc "Crea (la respuesta se pierde: tiempo límite)"
      vivo.worker.orquestador -> vivo.worker.conciliador "Marca incierto y deriva"
      vivo.worker.conciliador -> vivo.worker.adaptador "Consulta el estado"
      vivo.worker.adaptador -> rndc "Consulta (solo lectura)"
      vivo.worker.conciliador -> vivo.bd "Registra evidencia o envía a revisión"
      autoLayout lr
    }

    deployment vivo produccion "Despliegue_AWS" "Despliegue en AWS · Producción" {
      include *
      autoLayout lr
    }

    styles {
      element "Element" {
        fontSize 22
      }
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
        background #6b6b6b
        color #ffffff
      }
      element "Container" {
        background #438dd5
        color #ffffff
      }
      element "Component" {
        background #85bbf0
        color #000000
      }
      element "Control" {
        background #2e8b57
        color #ffffff
      }
      element "Web" {
        shape WebBrowser
      }
      element "Database" {
        shape Cylinder
      }
      element "Storage" {
        shape Folder
      }
      element "Infrastructure Node" {
        background #ffffff
        color #000000
      }
      element "Amazon Web Services - Cloud" {
        stroke #232f3e
        color #232f3e
      }
      element "Amazon Web Services - Region" {
        stroke #147eba
        color #147eba
      }
      element "Amazon Web Services - Virtual private cloud VPC" {
        stroke #8c4fff
        color #8c4fff
      }
      element "Deployment Node" {
        stroke #ff9900
      }
      relationship "Relationship" {
        fontSize 20
      }
    }

    themes https://cdn.jsdelivr.net/gh/structurizr/themes@master/amazon-web-services-2023.01.31/theme.json
  }
}
