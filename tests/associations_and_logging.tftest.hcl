# Rule group associations, web ACL associations and logging: the web ACL is a key of web_acls or an existing ARN.

mock_provider "aws" {
  mock_resource "aws_wafv2_web_acl" {
    defaults = { arn = "arn:aws:wafv2:ca-central-1:123456789012:regional/webacl/test/11111111-1111-1111-1111-111111111111" }
  }
  mock_resource "aws_wafv2_rule_group" {
    defaults = { arn = "arn:aws:wafv2:ca-central-1:123456789012:regional/rulegroup/test/44444444-4444-4444-4444-444444444444" }
  }
}

variables {
  env               = "Dev"
  userDefinedString = "waf"
}

run "managed_rule_group_is_added_in_count_mode" {
  command = plan

  variables {
    wafv2 = {
      web_acls = { main = { scope = "REGIONAL", default_action = { allow = {} } } }
      web_acl_rule_group_associations = {
        common = {
          web_acl_key     = "main"
          rule_name       = "aws-common"
          priority        = 100
          override_action = "count"
          managed_rule_group = {
            name                 = "AWSManagedRulesCommonRuleSet"
            vendor_name          = "AWS"
            rule_action_override = [{ name = "SizeRestrictions_BODY", action_to_use = { count = {} } }]
          }
        }
      }
    }
  }

  assert {
    condition     = aws_wafv2_web_acl_rule_group_association.this["common"].override_action == "count" && aws_wafv2_web_acl_rule_group_association.this["common"].priority == 100
    error_message = "override_action count records without blocking, and the priority reaches the association"
  }
  assert {
    condition     = aws_wafv2_web_acl_rule_group_association.this["common"].managed_rule_group[0].name == "AWSManagedRulesCommonRuleSet" && length(aws_wafv2_web_acl_rule_group_association.this["common"].managed_rule_group[0].rule_action_override) == 1
    error_message = "The managed rule group and its rule action override must be built"
  }
}

run "rule_group_of_this_module_is_added_by_arn_with_enforcement" {
  command = plan

  variables {
    wafv2 = {
      web_acls = { main = { scope = "REGIONAL", default_action = { allow = {} } } }
      web_acl_rule_group_associations = {
        custom = {
          web_acl_arn          = "arn:aws:wafv2:ca-central-1:111111111111:regional/webacl/existing/33333333-3333-3333-3333-333333333333"
          rule_name            = "custom"
          priority             = 5
          override_action      = "none"
          rule_group_reference = { arn = "arn:aws:wafv2:ca-central-1:123456789012:regional/rulegroup/test/44444444-4444-4444-4444-444444444444" }
        }
      }
    }
  }

  assert {
    condition     = aws_wafv2_web_acl_rule_group_association.this["custom"].override_action == "none" && length(aws_wafv2_web_acl_rule_group_association.this["custom"].rule_group_reference) == 1
    error_message = "override_action none enforces the actions of the group's rules"
  }
}

run "no_rule_group_association_without_the_key" {
  command = plan

  variables {
    wafv2 = { web_acls = { main = { scope = "REGIONAL", default_action = { allow = {} } } } }
  }

  assert {
    condition     = length(aws_wafv2_web_acl_rule_group_association.this) == 0 && length(aws_wafv2_web_acl_association.this) == 0 && length(aws_wafv2_web_acl_logging_configuration.this) == 0
    error_message = "Nothing beyond the web ACL without the keys"
  }
}

run "web_acl_is_associated_with_a_resource" {
  command = plan

  variables {
    wafv2 = {
      web_acls             = { main = { scope = "REGIONAL", default_action = { allow = {} } } }
      web_acl_associations = { pool = { web_acl_key = "main", resource_arn = "arn:aws:cognito-idp:ca-central-1:123456789012:userpool/ca-central-1_example" } }
    }
  }

  assert {
    condition     = aws_wafv2_web_acl_association.this["pool"].resource_arn == "arn:aws:cognito-idp:ca-central-1:123456789012:userpool/ca-central-1_example"
    error_message = "resource_arn must reach the association"
  }
}

run "logging_redacts_the_authorization_header_by_default" {
  command = plan

  variables {
    wafv2 = {
      web_acls = { main = { scope = "REGIONAL", default_action = { allow = {} } } }
      logging_configurations = {
        main = { web_acl_key = "main", log_destination_configs = ["arn:aws:logs:ca-central-1:123456789012:log-group:aws-waf-logs-main"] }
      }
    }
  }

  assert {
    condition     = length(aws_wafv2_web_acl_logging_configuration.this["main"].redacted_fields) == 1 && aws_wafv2_web_acl_logging_configuration.this["main"].redacted_fields[0].single_header[0].name == "authorization"
    error_message = "The Authorization header is redacted when the entry sets no redacted_fields"
  }
}

run "logging_with_an_explicit_empty_list_redacts_nothing" {
  command = plan

  variables {
    wafv2 = {
      web_acls = { main = { scope = "REGIONAL", default_action = { allow = {} } } }
      logging_configurations = {
        main = { web_acl_key = "main", log_destination_configs = ["arn:aws:logs:ca-central-1:123456789012:log-group:aws-waf-logs-main"], redacted_fields = [] }
      }
    }
  }

  assert {
    condition     = length(aws_wafv2_web_acl_logging_configuration.this["main"].redacted_fields) == 0
    error_message = "An explicit empty redacted_fields turns the default redaction off"
  }
}

run "logging_takes_filters_and_other_redacted_fields" {
  command = plan

  variables {
    wafv2 = {
      logging_configurations = {
        main = {
          web_acl_arn             = "arn:aws:wafv2:ca-central-1:111111111111:regional/webacl/existing/33333333-3333-3333-3333-333333333333"
          log_destination_configs = ["arn:aws:firehose:ca-central-1:123456789012:deliverystream/aws-waf-logs-main"]
          redacted_fields         = [{ query_string = {} }, { single_header = { name = "cookie" } }]
          logging_filter = {
            default_behavior = "DROP"
            filter           = [{ behavior = "KEEP", requirement = "MEETS_ANY", condition = [{ action_condition = { action = "BLOCK" } }] }]
          }
        }
      }
    }
  }

  assert {
    condition     = length(aws_wafv2_web_acl_logging_configuration.this["main"].redacted_fields) == 2 && aws_wafv2_web_acl_logging_configuration.this["main"].logging_filter[0].default_behavior == "DROP"
    error_message = "Redacted fields and the logging filter must be built from the entry"
  }
}
