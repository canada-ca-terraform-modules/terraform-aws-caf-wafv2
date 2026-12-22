## Rule groups and managed rule groups added to a web ACL (aws_wafv2_web_acl_rule_group_association). override_action is none (enforce the
## actions of the group's rules) or count (record without blocking); it has no default here, so the move from count to none is an explicit change.
locals {
  web-acl-rule-group-associations = {
    for k, a in try(var.wafv2.web_acl_rule_group_associations, {}) : k => merge(a, {
      resolved_web_acl_arn = try(a.web_acl_arn, try(local.web_acl_arns[a.web_acl_key], null))
    })
  }
}

resource "aws_wafv2_web_acl_rule_group_association" "this" {
  for_each = local.web-acl-rule-group-associations

  rule_name       = each.value.rule_name
  priority        = each.value.priority
  web_acl_arn     = each.value.resolved_web_acl_arn
  override_action = try(each.value.override_action, null)
  region          = try(each.value.region, null)

  lifecycle {
    precondition {
      condition     = each.value.resolved_web_acl_arn != null
      error_message = "web_acl_rule_group_associations '${each.key}' names the web ACL key '${try(each.value.web_acl_key, "")}', which is not a key of web_acls."
    }
  }

  # BEGIN GENERATED: blocks
  dynamic "managed_rule_group" {
    for_each = [for v in flatten([try(each.value.managed_rule_group, [])]) : v if v != null]
    iterator = i1
    content {
      name        = try(i1.value.name, null)
      vendor_name = try(i1.value.vendor_name, null)
      version     = try(i1.value.version, null)
      dynamic "managed_rule_group_configs" {
        for_each = [for v in flatten([try(i1.value.managed_rule_group_configs, [])]) : v if v != null]
        iterator = i2
        content {
          dynamic "aws_managed_rules_acfp_rule_set" {
            for_each = [for v in flatten([try(i2.value.aws_managed_rules_acfp_rule_set, [])]) : v if v != null]
            iterator = i3
            content {
              creation_path          = try(i3.value.creation_path, null)
              enable_regex_in_path   = try(i3.value.enable_regex_in_path, null)
              registration_page_path = try(i3.value.registration_page_path, null)
              dynamic "request_inspection" {
                for_each = [for v in flatten([try(i3.value.request_inspection, [])]) : v if v != null]
                iterator = i4
                content {
                  payload_type = try(i4.value.payload_type, null)
                  dynamic "address_fields" {
                    for_each = [for v in flatten([try(i4.value.address_fields, [])]) : v if v != null]
                    iterator = i5
                    content {
                      identifiers = try(i5.value.identifiers, null)
                    }
                  }
                  dynamic "email_field" {
                    for_each = [for v in flatten([try(i4.value.email_field, [])]) : v if v != null]
                    iterator = i5
                    content {
                      identifier = try(i5.value.identifier, null)
                    }
                  }
                  dynamic "password_field" {
                    for_each = [for v in flatten([try(i4.value.password_field, [])]) : v if v != null]
                    iterator = i5
                    content {
                      identifier = try(i5.value.identifier, null)
                    }
                  }
                  dynamic "phone_number_fields" {
                    for_each = [for v in flatten([try(i4.value.phone_number_fields, [])]) : v if v != null]
                    iterator = i5
                    content {
                      identifiers = try(i5.value.identifiers, null)
                    }
                  }
                  dynamic "username_field" {
                    for_each = [for v in flatten([try(i4.value.username_field, [])]) : v if v != null]
                    iterator = i5
                    content {
                      identifier = try(i5.value.identifier, null)
                    }
                  }
                }
              }
              dynamic "response_inspection" {
                for_each = [for v in flatten([try(i3.value.response_inspection, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "body_contains" {
                    for_each = [for v in flatten([try(i4.value.body_contains, [])]) : v if v != null]
                    iterator = i5
                    content {
                      failure_strings = try(i5.value.failure_strings, null)
                      success_strings = try(i5.value.success_strings, null)
                    }
                  }
                  dynamic "header" {
                    for_each = [for v in flatten([try(i4.value.header, [])]) : v if v != null]
                    iterator = i5
                    content {
                      failure_values = try(i5.value.failure_values, null)
                      name           = try(i5.value.name, null)
                      success_values = try(i5.value.success_values, null)
                    }
                  }
                  dynamic "json" {
                    for_each = [for v in flatten([try(i4.value.json, [])]) : v if v != null]
                    iterator = i5
                    content {
                      failure_values = try(i5.value.failure_values, null)
                      identifier     = try(i5.value.identifier, null)
                      success_values = try(i5.value.success_values, null)
                    }
                  }
                  dynamic "status_code" {
                    for_each = [for v in flatten([try(i4.value.status_code, [])]) : v if v != null]
                    iterator = i5
                    content {
                      failure_codes = try(i5.value.failure_codes, null)
                      success_codes = try(i5.value.success_codes, null)
                    }
                  }
                }
              }
            }
          }
          dynamic "aws_managed_rules_anti_ddos_rule_set" {
            for_each = [for v in flatten([try(i2.value.aws_managed_rules_anti_ddos_rule_set, [])]) : v if v != null]
            iterator = i3
            content {
              sensitivity_to_block = try(i3.value.sensitivity_to_block, null)
              dynamic "client_side_action_config" {
                for_each = [for v in flatten([try(i3.value.client_side_action_config, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "challenge" {
                    for_each = [for v in flatten([try(i4.value.challenge, [])]) : v if v != null]
                    iterator = i5
                    content {
                      sensitivity     = try(i5.value.sensitivity, null)
                      usage_of_action = try(i5.value.usage_of_action, null)
                      dynamic "exempt_uri_regular_expression" {
                        for_each = [for v in flatten([try(i5.value.exempt_uri_regular_expression, [])]) : v if v != null]
                        iterator = i6
                        content {
                          regex_string = try(i6.value.regex_string, null)
                        }
                      }
                    }
                  }
                }
              }
            }
          }
          dynamic "aws_managed_rules_atp_rule_set" {
            for_each = [for v in flatten([try(i2.value.aws_managed_rules_atp_rule_set, [])]) : v if v != null]
            iterator = i3
            content {
              enable_regex_in_path = try(i3.value.enable_regex_in_path, null)
              login_path           = try(i3.value.login_path, null)
              dynamic "request_inspection" {
                for_each = [for v in flatten([try(i3.value.request_inspection, [])]) : v if v != null]
                iterator = i4
                content {
                  payload_type = try(i4.value.payload_type, null)
                  dynamic "password_field" {
                    for_each = [for v in flatten([try(i4.value.password_field, [])]) : v if v != null]
                    iterator = i5
                    content {
                      identifier = try(i5.value.identifier, null)
                    }
                  }
                  dynamic "username_field" {
                    for_each = [for v in flatten([try(i4.value.username_field, [])]) : v if v != null]
                    iterator = i5
                    content {
                      identifier = try(i5.value.identifier, null)
                    }
                  }
                }
              }
              dynamic "response_inspection" {
                for_each = [for v in flatten([try(i3.value.response_inspection, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "body_contains" {
                    for_each = [for v in flatten([try(i4.value.body_contains, [])]) : v if v != null]
                    iterator = i5
                    content {
                      failure_strings = try(i5.value.failure_strings, null)
                      success_strings = try(i5.value.success_strings, null)
                    }
                  }
                  dynamic "header" {
                    for_each = [for v in flatten([try(i4.value.header, [])]) : v if v != null]
                    iterator = i5
                    content {
                      failure_values = try(i5.value.failure_values, null)
                      name           = try(i5.value.name, null)
                      success_values = try(i5.value.success_values, null)
                    }
                  }
                  dynamic "json" {
                    for_each = [for v in flatten([try(i4.value.json, [])]) : v if v != null]
                    iterator = i5
                    content {
                      failure_values = try(i5.value.failure_values, null)
                      identifier     = try(i5.value.identifier, null)
                      success_values = try(i5.value.success_values, null)
                    }
                  }
                  dynamic "status_code" {
                    for_each = [for v in flatten([try(i4.value.status_code, [])]) : v if v != null]
                    iterator = i5
                    content {
                      failure_codes = try(i5.value.failure_codes, null)
                      success_codes = try(i5.value.success_codes, null)
                    }
                  }
                }
              }
            }
          }
          dynamic "aws_managed_rules_bot_control_rule_set" {
            for_each = [for v in flatten([try(i2.value.aws_managed_rules_bot_control_rule_set, [])]) : v if v != null]
            iterator = i3
            content {
              enable_machine_learning = try(i3.value.enable_machine_learning, null)
              inspection_level        = try(i3.value.inspection_level, null)
            }
          }
        }
      }
      dynamic "rule_action_override" {
        for_each = [for v in flatten([try(i1.value.rule_action_override, [])]) : v if v != null]
        iterator = i2
        content {
          name = try(i2.value.name, null)
          dynamic "action_to_use" {
            for_each = [for v in flatten([try(i2.value.action_to_use, [])]) : v if v != null]
            iterator = i3
            content {
              dynamic "allow" {
                for_each = [for v in flatten([try(i3.value.allow, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "custom_request_handling" {
                    for_each = [for v in flatten([try(i4.value.custom_request_handling, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "insert_header" {
                        for_each = [for v in flatten([try(i5.value.insert_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name  = try(i6.value.name, null)
                          value = try(i6.value.value, null)
                        }
                      }
                    }
                  }
                }
              }
              dynamic "block" {
                for_each = [for v in flatten([try(i3.value.block, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "custom_response" {
                    for_each = [for v in flatten([try(i4.value.custom_response, [])]) : v if v != null]
                    iterator = i5
                    content {
                      custom_response_body_key = try(i5.value.custom_response_body_key, null)
                      response_code            = try(i5.value.response_code, null)
                      dynamic "response_header" {
                        for_each = [for v in flatten([try(i5.value.response_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name  = try(i6.value.name, null)
                          value = try(i6.value.value, null)
                        }
                      }
                    }
                  }
                }
              }
              dynamic "captcha" {
                for_each = [for v in flatten([try(i3.value.captcha, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "custom_request_handling" {
                    for_each = [for v in flatten([try(i4.value.custom_request_handling, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "insert_header" {
                        for_each = [for v in flatten([try(i5.value.insert_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name  = try(i6.value.name, null)
                          value = try(i6.value.value, null)
                        }
                      }
                    }
                  }
                }
              }
              dynamic "challenge" {
                for_each = [for v in flatten([try(i3.value.challenge, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "custom_request_handling" {
                    for_each = [for v in flatten([try(i4.value.custom_request_handling, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "insert_header" {
                        for_each = [for v in flatten([try(i5.value.insert_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name  = try(i6.value.name, null)
                          value = try(i6.value.value, null)
                        }
                      }
                    }
                  }
                }
              }
              dynamic "count" {
                for_each = [for v in flatten([try(i3.value.count, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "custom_request_handling" {
                    for_each = [for v in flatten([try(i4.value.custom_request_handling, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "insert_header" {
                        for_each = [for v in flatten([try(i5.value.insert_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name  = try(i6.value.name, null)
                          value = try(i6.value.value, null)
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }
  }
  dynamic "rule_group_reference" {
    for_each = [for v in flatten([try(each.value.rule_group_reference, [])]) : v if v != null]
    iterator = i1
    content {
      arn = try(i1.value.arn, null)
      dynamic "rule_action_override" {
        for_each = [for v in flatten([try(i1.value.rule_action_override, [])]) : v if v != null]
        iterator = i2
        content {
          name = try(i2.value.name, null)
          dynamic "action_to_use" {
            for_each = [for v in flatten([try(i2.value.action_to_use, [])]) : v if v != null]
            iterator = i3
            content {
              dynamic "allow" {
                for_each = [for v in flatten([try(i3.value.allow, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "custom_request_handling" {
                    for_each = [for v in flatten([try(i4.value.custom_request_handling, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "insert_header" {
                        for_each = [for v in flatten([try(i5.value.insert_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name  = try(i6.value.name, null)
                          value = try(i6.value.value, null)
                        }
                      }
                    }
                  }
                }
              }
              dynamic "block" {
                for_each = [for v in flatten([try(i3.value.block, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "custom_response" {
                    for_each = [for v in flatten([try(i4.value.custom_response, [])]) : v if v != null]
                    iterator = i5
                    content {
                      custom_response_body_key = try(i5.value.custom_response_body_key, null)
                      response_code            = try(i5.value.response_code, null)
                      dynamic "response_header" {
                        for_each = [for v in flatten([try(i5.value.response_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name  = try(i6.value.name, null)
                          value = try(i6.value.value, null)
                        }
                      }
                    }
                  }
                }
              }
              dynamic "captcha" {
                for_each = [for v in flatten([try(i3.value.captcha, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "custom_request_handling" {
                    for_each = [for v in flatten([try(i4.value.custom_request_handling, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "insert_header" {
                        for_each = [for v in flatten([try(i5.value.insert_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name  = try(i6.value.name, null)
                          value = try(i6.value.value, null)
                        }
                      }
                    }
                  }
                }
              }
              dynamic "challenge" {
                for_each = [for v in flatten([try(i3.value.challenge, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "custom_request_handling" {
                    for_each = [for v in flatten([try(i4.value.custom_request_handling, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "insert_header" {
                        for_each = [for v in flatten([try(i5.value.insert_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name  = try(i6.value.name, null)
                          value = try(i6.value.value, null)
                        }
                      }
                    }
                  }
                }
              }
              dynamic "count" {
                for_each = [for v in flatten([try(i3.value.count, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "custom_request_handling" {
                    for_each = [for v in flatten([try(i4.value.custom_request_handling, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "insert_header" {
                        for_each = [for v in flatten([try(i5.value.insert_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name  = try(i6.value.name, null)
                          value = try(i6.value.value, null)
                        }
                      }
                    }
                  }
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

  dynamic "timeouts" {
    for_each = try(each.value.timeouts, null) != null ? { enabled = each.value.timeouts } : {}

    content {
      create = try(timeouts.value.create, null)
      update = try(timeouts.value.update, null)
      delete = try(timeouts.value.delete, null)
    }
  }
}
