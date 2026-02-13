output "synapse_workspace_url" {
  value = azurerm_synapse_workspace.synapse.connectivity_endpoints
}

output "storage_account_id" {
  value = azurerm_storage_account.datalake.id
}

output "resource_group_id" {
  value = azurerm_resource_group.rg.id
}
