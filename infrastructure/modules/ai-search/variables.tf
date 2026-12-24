variable "name" {
  type = string
}

variable "resource_group_name" {
  type = string
}

variable "location" {
  type = string
}

variable "sku" {
  type    = string
  default = "basic"
}

variable "replica_count" {
  type    = number
  default = 1
}

variable "partition_count" {
  type    = number
  default = 1
}

variable "enable_local_auth" {
  type    = bool
  default = false
}

variable "public_network_access_enabled" {
  type    = bool
  default = false
}

variable "tags" {
  type    = map(string)
  default = {}
}
