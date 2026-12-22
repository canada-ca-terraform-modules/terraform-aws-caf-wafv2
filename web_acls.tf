## Web ACLs. `rule_json` takes the rules in the AWS rule JSON (a list, or a string), at any statement depth; single rules can also be
## added with web_acl_rules and rule groups with web_acl_rule_group_associations. default_action is explicit: { allow = {} } or { block = {} }.
## `capacity` is optional and declared by the caller (AWS computes a web ACL's capacity only on apply); the module rejects more than 5000.
locals {
  web-acls = {
    for k, a in try(var.wafv2.web_acls, {}) : k => merge(a, {
      visibility_config = [merge(local.visibility-defaults, { metric_name = local.web-acl-names[k] }, try(a.visibility_config, {}))]
    })
  }
  web_acl_arns = { for k, a in aws_wafv2_web_acl.this : k => a.arn }
}

resource "aws_wafv2_web_acl" "this" {
  for_each = local.web-acls

  name          = local.web-acl-names[each.key]
  scope         = each.value.scope
  description   = try(each.value.description, null)
  token_domains = try(each.value.token_domains, null)
  region        = try(each.value.region, null)
  rule_json     = try(each.value.rule_json, null) == null ? null : (can(tostring(each.value.rule_json)) ? tostring(each.value.rule_json) : jsonencode(each.value.rule_json))

  # BEGIN GENERATED: blocks
  dynamic "association_config" {
    for_each = [for v in flatten([try(each.value.association_config, [])]) : v if v != null]
    iterator = i1
    content {
      dynamic "request_body" {
        for_each = [for v in flatten([try(i1.value.request_body, [])]) : v if v != null]
        iterator = i2
        content {
          dynamic "api_gateway" {
            for_each = [for v in flatten([try(i2.value.api_gateway, [])]) : v if v != null]
            iterator = i3
            content {
              default_size_inspection_limit = try(i3.value.default_size_inspection_limit, null)
            }
          }
          dynamic "app_runner_service" {
            for_each = [for v in flatten([try(i2.value.app_runner_service, [])]) : v if v != null]
            iterator = i3
            content {
              default_size_inspection_limit = try(i3.value.default_size_inspection_limit, null)
            }
          }
          dynamic "cloudfront" {
            for_each = [for v in flatten([try(i2.value.cloudfront, [])]) : v if v != null]
            iterator = i3
            content {
              default_size_inspection_limit = try(i3.value.default_size_inspection_limit, null)
            }
          }
          dynamic "cognito_user_pool" {
            for_each = [for v in flatten([try(i2.value.cognito_user_pool, [])]) : v if v != null]
            iterator = i3
            content {
              default_size_inspection_limit = try(i3.value.default_size_inspection_limit, null)
            }
          }
          dynamic "verified_access_instance" {
            for_each = [for v in flatten([try(i2.value.verified_access_instance, [])]) : v if v != null]
            iterator = i3
            content {
              default_size_inspection_limit = try(i3.value.default_size_inspection_limit, null)
            }
          }
        }
      }
    }
  }
  dynamic "captcha_config" {
    for_each = [for v in flatten([try(each.value.captcha_config, [])]) : v if v != null]
    iterator = i1
    content {
      dynamic "immunity_time_property" {
        for_each = [for v in flatten([try(i1.value.immunity_time_property, [])]) : v if v != null]
        iterator = i2
        content {
          immunity_time = try(i2.value.immunity_time, null)
        }
      }
    }
  }
  dynamic "challenge_config" {
    for_each = [for v in flatten([try(each.value.challenge_config, [])]) : v if v != null]
    iterator = i1
    content {
      dynamic "immunity_time_property" {
        for_each = [for v in flatten([try(i1.value.immunity_time_property, [])]) : v if v != null]
        iterator = i2
        content {
          immunity_time = try(i2.value.immunity_time, null)
        }
      }
    }
  }
  dynamic "custom_response_body" {
    for_each = [for v in flatten([try(each.value.custom_response_body, [])]) : v if v != null]
    iterator = i1
    content {
      content      = try(i1.value.content, null)
      content_type = try(i1.value.content_type, null)
      key          = try(i1.value.key, null)
    }
  }
  dynamic "data_protection_config" {
    for_each = [for v in flatten([try(each.value.data_protection_config, [])]) : v if v != null]
    iterator = i1
    content {
      dynamic "data_protection" {
        for_each = [for v in flatten([try(i1.value.data_protection, [])]) : v if v != null]
        iterator = i2
        content {
          action                     = try(i2.value.action, null)
          exclude_rate_based_details = try(i2.value.exclude_rate_based_details, null)
          exclude_rule_match_details = try(i2.value.exclude_rule_match_details, null)
          dynamic "field" {
            for_each = [for v in flatten([try(i2.value.field, [])]) : v if v != null]
            iterator = i3
            content {
              field_keys = try(i3.value.field_keys, null)
              field_type = try(i3.value.field_type, null)
            }
          }
        }
      }
    }
  }
  dynamic "default_action" {
    for_each = [for v in flatten([try(each.value.default_action, [])]) : v if v != null]
    iterator = i1
    content {
      dynamic "allow" {
        for_each = [for v in flatten([try(i1.value.allow, [])]) : v if v != null]
        iterator = i2
        content {
          dynamic "custom_request_handling" {
            for_each = [for v in flatten([try(i2.value.custom_request_handling, [])]) : v if v != null]
            iterator = i3
            content {
              dynamic "insert_header" {
                for_each = [for v in flatten([try(i3.value.insert_header, [])]) : v if v != null]
                iterator = i4
                content {
                  name  = try(i4.value.name, null)
                  value = try(i4.value.value, null)
                }
              }
            }
          }
        }
      }
      dynamic "block" {
        for_each = [for v in flatten([try(i1.value.block, [])]) : v if v != null]
        iterator = i2
        content {
          dynamic "custom_response" {
            for_each = [for v in flatten([try(i2.value.custom_response, [])]) : v if v != null]
            iterator = i3
            content {
              custom_response_body_key = try(i3.value.custom_response_body_key, null)
              response_code            = try(i3.value.response_code, null)
              dynamic "response_header" {
                for_each = [for v in flatten([try(i3.value.response_header, [])]) : v if v != null]
                iterator = i4
                content {
                  name  = try(i4.value.name, null)
                  value = try(i4.value.value, null)
                }
              }
            }
          }
        }
      }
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

  tags = merge(var.tags, try(each.value.tags, {}), local.module_tag, { Name = local.web-acl-names[each.key] })
}
