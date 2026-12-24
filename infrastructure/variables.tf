variable "subscription_id" {
  description = "Azure lab subscription ID"
  type        = string
}

variable "location" {
  description = "Azure deployment region"
  type        = string
  default     = "eastus"
}

variable "project_name" {
  type    = string
  default = "ent-ai"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "node_count" {
  type    = number
  default = 1
}

variable "vm_size" {
  type    = string
  default = "Standard_D2s_v5"
}

# =====================================
# Phase 2 - Azure AI Services
# =====================================

variable "enable_openai" {
  type    = bool
  default = false
}

variable "enable_embeddings" {
  type    = bool
  default = false
}

variable "enable_ai_search" {
  type    = bool
  default = false
}

variable "enable_local_auth" {
  type    = bool
  default = false
}

# Chat model

variable "chat_model_name" {
  type    = string
  default = "gpt-4o-mini"
}

variable "chat_model_version" {
  type    = string
  default = "2024-07-18"
}

variable "chat_deployment_sku" {
  type    = string
  default = "GlobalStandard"
}

variable "chat_capacity" {
  type    = number
  default = 1
}

# Embedding model

variable "embedding_model_name" {
  type    = string
  default = "text-embedding-3-small"
}

variable "embedding_model_version" {
  type    = string
  default = "1"
}

variable "embedding_deployment_sku" {
  type    = string
  default = "GlobalStandard"
}

variable "embedding_capacity" {
  type    = number
  default = 1
}

# AI Search

variable "search_sku" {
  type    = string
  default = "basic"
}

variable "search_replica_count" {
  type    = number
  default = 1
}

variable "search_partition_count" {
  type    = number
  default = 1
}

# =====================================
# Security Configuration
# =====================================

variable "public_network_access_enabled" {
  description = "Enable public network access for Azure services"
  type        = bool
  default     = false
}

variable "enable_role_assignments" {
  description = "Enable Azure RBAC role assignments"
  type        = bool
  default     = false
}
