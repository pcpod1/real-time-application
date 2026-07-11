# ── Core naming ────────────────────────────────────────────────────────────────

variable "app_name" {
  description = "Application name segment used in resource names (e.g. hostelapp)"
  type        = string
}

variable "environment" {
  description = "Deployment environment: dev or prod"
  type        = string
  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "environment must be 'dev' or 'prod'"
  }
}

variable "region" {
  description = "Region abbreviation used in resource names (e.g. azuw)"
  type        = string
  default     = "azuw"
}

# ── Resource names ─────────────────────────────────────────────────────────────

variable "identity_name" {
  description = "User-assigned managed identity name (e.g. id-hostelapp-d-azuw)"
  type        = string
}

variable "key_vault_name" {
  description = "Azure Key Vault name (e.g. KV-hostelapp-d-azuw)"
  type        = string
}

variable "storage_account_name" {
  description = "Storage account name: lowercase alphanumeric only, max 24 chars, globally unique"
  type        = string
}

variable "app_insights_name" {
  description = "Application Insights resource name (e.g. appi-hostelapp-d-azuw)"
  type        = string
}

variable "log_analytics_workspace_name" {
  description = "Log Analytics Workspace name (e.g. law-hostelapp-d-azuw)"
  type        = string
}

variable "web_app_plan_name" {
  description = "App Service Plan name for the Web App (e.g. asp-web-hostelapp-d-azuw)"
  type        = string
}

variable "web_app_name" {
  description = "Linux Web App name (e.g. app-hostelapp-d-azuw)"
  type        = string
}

variable "web_app_sku" {
  description = "App Service Plan SKU for the Web App (e.g. B2, P1v3)"
  type        = string
}

variable "function_app_plan_name" {
  description = "App Service Plan name for the Function App (e.g. asp-func-hostelapp-d-azuw)"
  type        = string
}

variable "function_app_name" {
  description = "Function App name (e.g. func-hostelapp-d-azuw)"
  type        = string
}

variable "function_app_sku" {
  description = "SKU for the Function App plan — use EP1/EP2/EP3 for VNet integration"
  type        = string
  default     = "EP1"
}

variable "psql_server_name" {
  description = "PostgreSQL Flexible Server name (e.g. psql-hostelapp-d-azuw)"
  type        = string
}

# ── Networking — pre-existing subnets ──────────────────────────────────────────

variable "psql_subnet_name" {
  description = "Name of the existing subnet delegated to PostgreSQL Flexible Server"
  type        = string
}

# ── Database ──────────────────────────────────────────────────────────────────

variable "db_admin_username" {
  type = string
}

variable "db_admin_password" {
  type      = string
  sensitive = true
}

variable "db_name" {
  type    = string
  default = "appdb"
}

variable "db_sku" {
  type = string
}

variable "db_storage_mb" {
  type = number
}

variable "db_version" {
  type    = string
  default = "16"
}

# ── Secrets & config ───────────────────────────────────────────────────────────

variable "jwt_secret" {
  type      = string
  sensitive = true
}
