terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.30"
    }
  }
  required_version = ">= 1.5.0"
}

provider "azurerm" {
  features {}
  skip_provider_registration = true
}

# Referencia al Resource Group existente del alumno
data "azurerm_resource_group" "utec_rg" {
  name = var.resource_group_name
}

# Log Analytics Workspace - requerido por el Container Apps Environment
resource "azurerm_log_analytics_workspace" "law_utec" {
  name                = "law-utec-${var.student_name}-${var.student_id}"
  location            = data.azurerm_resource_group.utec_rg.location
  resource_group_name = data.azurerm_resource_group.utec_rg.name
  sku                 = "PerGB2018"
  retention_in_days   = 30

  tags = {
    Entorno = "Laboratorio"
    Curso   = "Arquitectura Multinube"
    Alumno  = var.student_name
  }
}

# Container Apps Environment - el "cluster" logico donde corren las apps
resource "azurerm_container_app_environment" "cae_utec" {
  name                       = "cae-utec-${var.student_name}"
  location                   = data.azurerm_resource_group.utec_rg.location
  resource_group_name        = data.azurerm_resource_group.utec_rg.name
  log_analytics_workspace_id = azurerm_log_analytics_workspace.law_utec.id

  tags = {
    Entorno = "Laboratorio"
    Curso   = "Arquitectura Multinube"
    Alumno  = var.student_name
  }
}

# Container App - la aplicacion (equivale a ECS Service + Task Definition)
resource "azurerm_container_app" "app_utec" {
  name                         = "ca-utec-${var.student_name}"
  container_app_environment_id = azurerm_container_app_environment.cae_utec.id
  resource_group_name          = data.azurerm_resource_group.utec_rg.name
  revision_mode                = "Single"

  template {
    min_replicas = 1
    max_replicas = 3

    container {
      name   = "nginx"
      image  = var.container_image
      cpu    = 0.25
      memory = "0.5Gi"

      env {
        name  = "ENTORNO"
        value = "laboratorio"
      }
      env {
        name  = "CURSO"
        value = "Arquitectura Multinube"
      }
    }
  }

  ingress {
    external_enabled = true
    target_port      = 80
    transport        = "auto"

    traffic_weight {
      latest_revision = true
      percentage      = 100
    }
  }

  tags = {
    Entorno = "Laboratorio"
    Curso   = "Arquitectura Multinube"
    Alumno  = var.student_name
  }
}
