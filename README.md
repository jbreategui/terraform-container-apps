# EJ-AZ-04: Desplegar una aplicacion en Azure Container Apps

## 🎯 Objetivo
Aprovisionar una aplicacion contenerizada (nginx) en **Azure Container Apps** usando Terraform.
Container Apps es la oferta serverless de Azure para correr contenedores sin gestionar nodos
ni clusters de Kubernetes (equivalente a AWS Fargate / Google Cloud Run).

## 📋 Conceptos Clave
- **Log Analytics Workspace:** repositorio de logs y metricas. Es un requisito previo del Environment.
- **Container Apps Environment:** "cluster" logico aislado que aloja una o varias Container Apps y comparte red y logging.
- **Container App:** la aplicacion en si (imagen, replicas, ingress, variables de entorno, escalado).
- **Ingress externo:** expone la app en una URL publica HTTPS gestionada por Azure (`*.azurecontainerapps.io`).

## 📁 Archivos
```
ej-az-04-container-apps/
├── main.tf
├── variables.tf
├── outputs.tf
└── README.md
```

## 🚀 Pasos

### Paso 1: Asegurate de tener el RG asignado
Este ejercicio depende del Resource Group asignado a cada alumno (por ejm `mod3lab2`).

### Paso 2: Inicializar y aplicar
Pasa tu nombre, tu ID y el nombre exacto de tu RG.
```bash
terraform init

terraform plan \
  -var="student_name=XXXX" \
  -var="student_id=XX" \
  -var="resource_group_name=XXXX"

terraform apply \
  -var="student_name=XXXX" \
  -var="student_id=XX" \
  -var="resource_group_name=XXXX" \
  -auto-approve
```

### Paso 3: Verificar en Azure Portal
1. Ir a **Container Apps**
2. Seleccionar `ca-utec-tu_nombre`.
3. En la pestana **Overview**, copiar la **Application Url** y abrirla en el navegador.
4. Deberias ver la pagina de bienvenida de nginx ("Welcome to nginx!").

### Paso 4: Explorar con Terraform
```bash
terraform output
terraform output container_app_url   # URL publica de la app
terraform show
```

### Paso 5: Destruir
```bash
terraform destroy \
  -var="student_name=XXXX" \
  -var="student_id=XX" \
  -var="resource_group_name=XXXX" \
  -auto-approve
```

## ✅ Resultado Esperado
```
Apply complete! Resources: 3 added, 0 changed, 0 destroyed.

Outputs:
container_app_name         = "ca-utec-jose"
container_app_url          = "https://ca-utec-jose.<random>.eastus.azurecontainerapps.io"
environment_name           = "cae-utec-jose"
log_analytics_workspace_id = "/subscriptions/.../workspaces/law-utec-jose-01"
```

## 📝 Notas
- La primera vez que se crea un Container Apps Environment en una suscripcion puede tardar 3-5 min.
- Si recibes el error `MissingSubscriptionRegistration` para `Microsoft.App` o `Microsoft.OperationalInsights`,
  pide al docente que registre el provider o ejecuta:
  `az provider register --namespace Microsoft.App`
  `az provider register --namespace Microsoft.OperationalInsights`
- Para cambiar la imagen del contenedor, sobreescribe `container_image`:
  `terraform apply -var="container_image=httpd:latest" ...`
- El `min_replicas = 1` evita el "cold start". Bajalo a `0` si quieres escalar a cero
  (la app se duerme cuando no hay trafico).
