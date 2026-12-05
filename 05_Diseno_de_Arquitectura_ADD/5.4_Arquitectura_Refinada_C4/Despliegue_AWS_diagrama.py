# Diagrama de despliegue de VIVO en AWS con íconos oficiales (diagrama como código).
# Requiere: pip install diagrams  y  Graphviz instalado.
# Uso: python Despliegue_AWS_diagrama.py  -> genera imagenes/Despliegue_AWS_iconos.png
from diagrams import Cluster, Diagram, Edge
from diagrams.aws.compute import ElasticContainerServiceService, Fargate
from diagrams.aws.database import RDSPostgresqlInstance
from diagrams.aws.general import Users
from diagrams.aws.management import Cloudwatch
from diagrams.aws.ml import Textract
from diagrams.aws.network import APIGateway, CloudFront, ElbApplicationLoadBalancer
from diagrams.aws.security import Cognito, KeyManagementService, SecretsManager, WAF
from diagrams.aws.storage import Backup, SimpleStorageServiceS3Bucket
from diagrams.generic.device import Mobile
from diagrams.onprem.client import User
from diagrams.onprem.network import Internet
from diagrams.generic.place import Datacenter

graph_attr = {"fontsize": "22", "pad": "0.4", "nodesep": "0.55", "ranksep": "1.1", "splines": "spline"}

with Diagram("VIVO · Despliegue en AWS (sa-east-1)", filename="imagenes/Despliegue_AWS_iconos",
             direction="LR", show=False, outformat="png", graph_attr=graph_attr):

    conductor = Mobile("Conductor / generador\n(WhatsApp)")
    operador = User("Operador VIVO\n(navegador)")
    meta = Internet("WhatsApp Cloud API\n(Meta)")
    rndc = Datacenter("RNDC\n(Ministerio de Transporte)")

    with Cluster("AWS Cloud"):
        with Cluster("Región sa-east-1 (São Paulo)"):

            with Cluster("Borde público"):
                waf = WAF("AWS WAF")
                apigw = APIGateway("API Gateway\n(HTTP API)")
                cdn = CloudFront("CloudFront")
                spa = SimpleStorageServiceS3Bucket("S3 · consola (SPA)")
                cognito = Cognito("Cognito\n(MFA)")

            with Cluster("VPC · subredes privadas"):
                alb = ElbApplicationLoadBalancer("Application\nLoad Balancer")

                with Cluster("ECS on Fargate"):
                    with Cluster("Zona A"):
                        api_a = ElasticContainerServiceService("API · tarea 1")
                        worker = Fargate("Procesador de fondo")
                    with Cluster("Zona B"):
                        api_b = ElasticContainerServiceService("API · tarea 2")

                with Cluster("RDS PostgreSQL Multi-AZ"):
                    bd = RDSPostgresqlInstance("Primaria (zona A)\nsolicitudes + tabla de trabajos")
                    bd_standby = RDSPostgresqlInstance("En espera (zona B)")

            with Cluster("Servicios administrados"):
                docs = SimpleStorageServiceS3Bucket("S3 · documentos\n(SSE-KMS, versionado)")
                textract = Textract("Textract (OCR)")
                cw = Cloudwatch("CloudWatch\n(métricas, logs, alarmas)")

            with Cluster("Seguridad y respaldo"):
                secrets = SecretsManager("Secrets Manager")
                kms = KeyManagementService("KMS")
                backup = Backup("AWS Backup\n(copia a otra región)")

    # Canal WhatsApp
    conductor >> Edge(label="mensajes y archivos") >> meta
    meta >> Edge(label="webhook HTTPS") >> waf >> apigw
    apigw >> Edge(label="VPC Link") >> alb
    alb >> [api_a, api_b]

    # Consola
    operador >> Edge(label="HTTPS") >> cdn >> spa
    operador >> Edge(label="inicio de sesión") >> cognito
    operador >> Edge(label="API consola") >> waf

    # Datos
    [api_a, api_b] >> Edge(label="guarda solicitud + trabajo\n(una transacción)") >> bd
    bd >> Edge(label="toma trabajos\n(SKIP LOCKED)", dir="back") >> worker
    bd >> Edge(style="dashed", label="réplica síncrona") >> bd_standby
    worker >> Edge(label="guarda archivos") >> docs
    worker >> Edge(label="extrae datos") >> textract
    worker >> Edge(label="trámites y consultas\n(HTTPS, circuito)") >> rndc
    worker >> Edge(label="respuestas al usuario", constraint="false") >> meta

    # Soporte (no ordenan el diagrama)
    worker >> Edge(style="dotted", label="credenciales RNDC / WhatsApp") >> secrets
    secrets >> Edge(style="dotted", label="cifra") >> kms
    worker >> Edge(style="dotted", label="logs y métricas") >> cw
    backup >> Edge(style="dashed", label="copias") >> [bd, docs]
