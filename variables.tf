variable "location" {
  description = "The name of the location to provision the resources to"
  type        = string
}

variable "subscription_id" {
  type = string
}

variable "sharepoint_target" {
  description = "SharePoint Online target URL for the connection (typically the SharePoint site/list endpoint used by AI Foundry Classic)."
  type        = string
}

variable "sharepoint_tenant_id" {
  description = "Microsoft Entra tenant ID for the SharePoint OAuth2 app registration."
  type        = string
}

variable "sharepoint_client_id" {
  description = "Client (application) ID for the SharePoint OAuth2 app registration."
  type        = string
}

variable "sharepoint_client_secret" {
  description = "Client secret for the SharePoint OAuth2 app registration."
  type        = string
  sensitive   = true
}