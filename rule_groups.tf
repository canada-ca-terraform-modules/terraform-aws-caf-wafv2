## Rule groups. `rules_json` takes the rules in the AWS rule JSON (a list, or a string), at any statement depth; a rule group that
## another resource refers to by key (rule_group_key) is found in local.rule_group_arns. The capacity is fixed by AWS at creation.
locals {
  rule-groups = {
    for k, g in try(var.wafv2.rule_groups, {}) : k => merge(g, {
      visibility_config = [merge(local.visibility-defaults, { metric_name = local.rule-group-names[k] }, try(g.visibility_config, {}))]
    })
  }
  rule_group_arns = { for k, g in aws_wafv2_rule_group.this : k => g.arn }
}

resource "aws_wafv2_rule_group" "this" {
  for_each = local.rule-groups

  name        = local.rule-group-names[each.key]
  scope       = each.value.scope
  capacity    = each.value.capacity
  description = try(each.value.description, null)
  region      = try(each.value.region, null)
  rules_json  = try(each.value.rules_json, null) == null ? null : (can(tostring(each.value.rules_json)) ? tostring(each.value.rules_json) : jsonencode(each.value.rules_json))

  # BEGIN GENERATED: blocks
  dynamic "custom_response_body" {
    for_each = [for v in flatten([try(each.value.custom_response_body, [])]) : v if v != null]
    iterator = i1
    content {
      content      = try(i1.value.content, null)
      content_type = try(i1.value.content_type, null)
      key          = try(i1.value.key, null)
    }
  }
  dynamic "monetization_config" {
    for_each = [for v in flatten([try(each.value.monetization_config, [])]) : v if v != null]
    iterator = i1
    content {
      currency_mode = try(i1.value.currency_mode, null)
      dynamic "crypto_config" {
        for_each = [for v in flatten([try(i1.value.crypto_config, [])]) : v if v != null]
        iterator = i2
        content {
          dynamic "payment_network" {
            for_each = [for v in flatten([try(i2.value.payment_network, [])]) : v if v != null]
            iterator = i3
            content {
              chain          = try(i3.value.chain, null)
              wallet_address = try(i3.value.wallet_address, null)
              dynamic "prices" {
                for_each = [for v in flatten([try(i3.value.prices, [])]) : v if v != null]
                iterator = i4
                content {
                  amount   = try(i4.value.amount, null)
                  currency = try(i4.value.currency, null)
                }
              }
            }
          }
        }
      }
    }
  }
  dynamic "visibility_config" {
    for_each = [for v in flatten([try(each.value.visibility_config, [])]) : v if v != null]
    iterator = i1
    content {
      cloudwatch_metrics_enabled = try(i1.value.cloudwatch_metrics_enabled, null)
      metric_name                = try(i1.value.metric_name, null)
      sampled_requests_enabled   = try(i1.value.sampled_requests_enabled, null)
    }
  }
  # END GENERATED: blocks

  tags = merge(var.tags, try(each.value.tags, {}), local.module_tag, { Name = local.rule-group-names[each.key] })
}
