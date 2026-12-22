## IP sets (allow and block lists), regex pattern sets and API keys: the objects that rules refer to, and the keys of other AWS WAF
## resources. An ARN of a set made here is looked up by its key (ip_set_key, regex_pattern_set_key) in the rules of a web ACL rule.
locals {
  ip-sets                = try(var.wafv2.ip_sets, {})
  regex-pattern-sets     = try(var.wafv2.regex_pattern_sets, {})
  api-keys               = try(var.wafv2.api_keys, {})
  ip_set_arns            = { for k, s in aws_wafv2_ip_set.this : k => s.arn }
  regex_pattern_set_arns = { for k, s in aws_wafv2_regex_pattern_set.this : k => s.arn }
}

resource "aws_wafv2_ip_set" "this" {
  for_each = local.ip-sets

  name               = local.ip-set-names[each.key]
  scope              = each.value.scope
  ip_address_version = each.value.ip_address_version
  addresses          = try(each.value.addresses, null)
  description        = try(each.value.description, null)
  region             = try(each.value.region, null)

  # Tags - Merging tags provided by ESLZ with tags provided by the user. Name is last so the naming standard wins.
  tags = merge(var.tags, try(each.value.tags, {}), local.module_tag, { Name = local.ip-set-names[each.key] })
}

resource "aws_wafv2_regex_pattern_set" "this" {
  for_each = local.regex-pattern-sets

  name        = local.regex-pattern-set-names[each.key]
  scope       = each.value.scope
  description = try(each.value.description, null)
  region      = try(each.value.region, null)

  dynamic "regular_expression" {
    for_each = toset([for r in try(each.value.regular_expressions, []) : try(r.regex_string, r)])

    content {
      regex_string = regular_expression.value
    }
  }

  tags = merge(var.tags, try(each.value.tags, {}), local.module_tag, { Name = local.regex-pattern-set-names[each.key] })
}

resource "aws_wafv2_api_key" "this" {
  for_each = local.api-keys

  scope         = each.value.scope
  token_domains = each.value.token_domains
  region        = try(each.value.region, null)
}
