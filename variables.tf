variable "name" {
  description = "The private DNS zone virtual network link name."
  type        = string
}

variable "private_dns_zone_name" {
  description = "The private DNS zone name."
  type        = string
}

variable "resource_group_name" {
  description = "The resource group that contains the private DNS zone."
  type        = string
}

variable "virtual_network_id" {
  description = "The virtual network ID to link to the private DNS zone."
  type        = string
}

variable "registration_enabled" {
  description = "Whether auto-registration is enabled for the virtual network link."
  type        = bool
  default     = null
}

variable "resolution_policy" {
  description = "The DNS resolution policy for the virtual network link."
  type        = string
  default     = null

  validation {
    condition     = var.resolution_policy == null || contains(["Default", "NxDomainRedirect"], var.resolution_policy)
    error_message = "resolution_policy must be Default or NxDomainRedirect when specified."
  }
}

variable "tags" {
  description = "Tags to apply to the private DNS zone virtual network link."
  type        = map(string)
  default     = {}
}

variable "timeouts" {
  description = "Optional custom timeouts for the private DNS zone virtual network link."
  type = object({
    create = optional(string)
    read   = optional(string)
    update = optional(string)
    delete = optional(string)
  })
  default = null
}
