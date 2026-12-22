terraform {
  required_version = ">= 1.9"
}

variable "wafv2s" {
  description = "AWS WAF configurations to deploy, keyed by name"
  type        = any
  default     = {}
}

module "wafv2" {
  source   = "github.com/canada-ca-terraform-modules/terraform-aws-caf-wafv2.git?ref=v1.0.0"
  for_each = var.wafv2s

  userDefinedString = each.key
  env               = var.env
  wafv2             = each.value
  tags              = var.tags
}
