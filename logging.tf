## Logging of a web ACL (aws_wafv2_web_acl_logging_configuration). The destination is given as log_destination_configs: a CloudWatch Logs
## log group (its name must start with aws-waf-logs-), a Firehose delivery stream or an S3 bucket. The Authorization header is redacted
## unless the entry sets `redacted_fields`; an explicit empty list redacts nothing.
locals {
  authorization-redaction = [{ single_header = { name = "authorization" } }]

  logging-configurations = {
    for k, l in try(var.wafv2.logging_configurations, {}) : k => merge(l, {
      resolved_web_acl_arn = try(l.web_acl_arn, try(local.web_acl_arns[l.web_acl_key], null))
      redacted_fields      = contains(keys(l), "redacted_fields") ? l.redacted_fields : local.authorization-redaction
    })
  }
}

resource "aws_wafv2_web_acl_logging_configuration" "this" {
  for_each = local.logging-configurations

  resource_arn            = each.value.resolved_web_acl_arn
  log_destination_configs = each.value.log_destination_configs
  region                  = try(each.value.region, null)

  lifecycle {
    precondition {
      condition     = each.value.resolved_web_acl_arn != null
      error_message = "logging_configurations '${each.key}' names the web ACL key '${try(each.value.web_acl_key, "")}', which is not a key of web_acls."
    }
  }

  # BEGIN GENERATED: blocks
  dynamic "logging_filter" {
    for_each = [for v in flatten([try(each.value.logging_filter, [])]) : v if v != null]
    iterator = i1
    content {
      default_behavior = try(i1.value.default_behavior, null)
      dynamic "filter" {
        for_each = [for v in flatten([try(i1.value.filter, [])]) : v if v != null]
        iterator = i2
        content {
          behavior    = try(i2.value.behavior, null)
          requirement = try(i2.value.requirement, null)
          dynamic "condition" {
            for_each = [for v in flatten([try(i2.value.condition, [])]) : v if v != null]
            iterator = i3
            content {
              dynamic "action_condition" {
                for_each = [for v in flatten([try(i3.value.action_condition, [])]) : v if v != null]
                iterator = i4
                content {
                  action = try(i4.value.action, null)
                }
              }
              dynamic "label_name_condition" {
                for_each = [for v in flatten([try(i3.value.label_name_condition, [])]) : v if v != null]
                iterator = i4
                content {
                  label_name = try(i4.value.label_name, null)
                }
              }
            }
          }
        }
      }
    }
  }
  dynamic "redacted_fields" {
    for_each = [for v in flatten([try(each.value.redacted_fields, [])]) : v if v != null]
    iterator = i1
    content {
      dynamic "method" {
        for_each = [for v in flatten([try(i1.value.method, [])]) : v if v != null]
        iterator = i2
        content {
        }
      }
      dynamic "query_string" {
        for_each = [for v in flatten([try(i1.value.query_string, [])]) : v if v != null]
        iterator = i2
        content {
        }
      }
      dynamic "single_header" {
        for_each = [for v in flatten([try(i1.value.single_header, [])]) : v if v != null]
        iterator = i2
        content {
          name = try(i2.value.name, null)
        }
      }
      dynamic "uri_path" {
        for_each = [for v in flatten([try(i1.value.uri_path, [])]) : v if v != null]
        iterator = i2
        content {
        }
      }
    }
  }
  # END GENERATED: blocks
}
