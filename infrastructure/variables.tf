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