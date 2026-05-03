output "container_app_name" {
  value = azurerm_container_app.app_utec.name
}

output "container_app_url" {
  description = "URL publica HTTPS de la Container App"
  value       = "https://${azurerm_container_app.app_utec.ingress[0].fqdn}"
}

output "environment_name" {
  value = azurerm_container_app_environment.cae_utec.name
}

output "log_analytics_workspace_id" {
  value = azurerm_log_analytics_workspace.law_utec.id
}
