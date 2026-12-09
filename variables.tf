variable "vpc_ipv4_cidr_block_associations" {
  description = <<EOT
Map of vpc_ipv4_cidr_block_associations, attributes below
Required:
    - vpc_id
Optional:
    - cidr_block
    - ipv4_ipam_pool_id
    - ipv4_netmask_length
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    vpc_id              = string
    cidr_block          = optional(string)
    ipv4_ipam_pool_id   = optional(string)
    ipv4_netmask_length = optional(number)
    region              = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

