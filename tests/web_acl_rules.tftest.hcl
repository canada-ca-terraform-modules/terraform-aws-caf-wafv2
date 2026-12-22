# Single web ACL rules: the statement tree is built from the provider's blocks, an IP set is found by its key, and a web ACL by its key or ARN.

mock_provider "aws" {
  mock_resource "aws_wafv2_web_acl" {
    defaults = { arn = "arn:aws:wafv2:ca-central-1:123456789012:regional/webacl/test/11111111-1111-1111-1111-111111111111" }
  }
  mock_resource "aws_wafv2_ip_set" {
    defaults = { arn = "arn:aws:wafv2:ca-central-1:123456789012:regional/ipset/test/22222222-2222-2222-2222-222222222222" }
  }
}

variables {
  env               = "Dev"
  userDefinedString = "waf"
  wafv2 = {
    web_acls = { main = { scope = "REGIONAL", default_action = { allow = {} } } }
    ip_sets  = { block = { scope = "REGIONAL", ip_address_version = "IPV4" } }
  }
}

run "rule_with_a_nested_statement_resolves_the_ip_set_by_key" {
  command = plan

  variables {
    wafv2 = {
      web_acls = { main = { scope = "REGIONAL", default_action = { allow = {} } } }
      ip_sets  = { block = { scope = "REGIONAL", ip_address_version = "IPV4" } }
      web_acl_rules = {
        block-listed = {
          web_acl_key = "main"
          name        = "block-listed"
          priority    = 10
          action      = { count = {} }
          statement = {
            and_statement = {
              statement = [
                { ip_set_reference_statement = { ip_set_key = "block" } },
                { not_statement = { statement = { geo_match_statement = { country_codes = ["CA"] } } } },
              ]
            }
          }
        }
      }
    }
  }

  assert {
    condition     = aws_wafv2_web_acl_rule.this["block-listed"].name == "block-listed" && aws_wafv2_web_acl_rule.this["block-listed"].priority == 10
    error_message = "name and priority must reach the rule"
  }
  assert {
    condition     = length(aws_wafv2_web_acl_rule.this["block-listed"].action[0].count) == 1 && length(aws_wafv2_web_acl_rule.this["block-listed"].action[0].block) == 0
    error_message = "action { count = {} } records the match without blocking"
  }
  assert {
    condition     = length(aws_wafv2_web_acl_rule.this["block-listed"].statement[0].and_statement[0].statement) == 2
    error_message = "The two children of the and statement must be built"
  }
  assert {
    condition     = aws_wafv2_web_acl_rule.this["block-listed"].visibility_config[0].metric_name == "block-listed"
    error_message = "The metric name defaults to the rule name"
  }
}

run "rule_takes_an_existing_web_acl_arn" {
  command = plan

  variables {
    wafv2 = {
      web_acl_rules = {
        block-listed = {
          web_acl_arn = "arn:aws:wafv2:ca-central-1:111111111111:regional/webacl/existing/33333333-3333-3333-3333-333333333333"
          name        = "block-listed"
          priority    = 10
          action      = { block = {} }
          statement   = { geo_match_statement = { country_codes = ["CA"] } }
        }
      }
    }
  }

  assert {
    condition     = aws_wafv2_web_acl_rule.this["block-listed"].web_acl_arn == "arn:aws:wafv2:ca-central-1:111111111111:regional/webacl/existing/33333333-3333-3333-3333-333333333333"
    error_message = "A literal web ACL ARN wins and no web ACL of this module is needed"
  }
}

run "no_rule_without_the_key" {
  command = plan

  assert {
    condition     = length(aws_wafv2_web_acl_rule.this) == 0
    error_message = "No single rule without wafv2.web_acl_rules"
  }
}
