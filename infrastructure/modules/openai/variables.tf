variable "name" {
  description = "Azure OpenAI account name"
  type        = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

# Chat model configuration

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

# Embedding model configuration

variable "enable_embeddings" {
  type    = bool
  default = false
}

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

# Security configuration

variable "enable_local_auth" {
  description = "Enable API key authentication"
  type        = bool
  default     = false
}

variable "public_network_access_enabled" {
  type    = bool
  default = false
}

variable "tags" {
  type    = map(string)
  default = {}
}
