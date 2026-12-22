# Web ACLs: created only when configured, with an explicit default action, default visibility, and rules as JSON.

mock_provider "aws" {
  mock_resource "aws_wafv2_web_acl" {
    defaults = { arn = "arn:aws:wafv2:ca-central-1:123456789012:regional/webacl/test/11111111-1111-1111-1111-111111111111" }
  }
}

variables {
  env               = "Dev"
  userDefinedString = "waf"
  tags              = { environment = "test" }
}

run "web_acl_is_created_with_the_explicit_default_action" {
  command = plan

  variables {
    wafv2 = {
      web_acls = { main = { scope = "REGIONAL", default_action = { block = {} } } }
    }
  }

  assert {
    condition     = aws_wafv2_web_acl.this["main"].name == "Dev-waf-main" && aws_wafv2_web_acl.this["main"].scope == "REGIONAL"
    error_message = "The web ACL is named <env>-<userDefinedString>-<key> and takes its scope"
  }
  assert {
    condition     = length(aws_wafv2_web_acl.this["main"].default_action) == 1 && length(aws_wafv2_web_acl.this["main"].default_action[0].block) == 1 && length(aws_wafv2_web_acl.this["main"].default_action[0].allow) == 0
    error_message = "default_action { block = {} } must produce a block default action only"
  }
  assert {
    condition     = aws_wafv2_web_acl.this["main"].visibility_config[0].metric_name == "Dev-waf-main" && aws_wafv2_web_acl.this["main"].visibility_config[0].cloudwatch_metrics_enabled && aws_wafv2_web_acl.this["main"].visibility_config[0].sampled_requests_enabled
    error_message = "Visibility defaults to metrics and sampling on, with the web ACL name as the metric name"
  }
  assert {
    condition     = aws_wafv2_web_acl.this["main"].tags == tomap({ environment = "test", module = "terraform-aws-caf-wafv2", Name = "Dev-waf-main" })
    error_message = "The web ACL carries the module tags and a Name tag following the name"
  }
}

run "no_web_acl_without_the_key" {
  command = plan

  variables {
    wafv2 = {}
  }

  assert {
    condition     = length(aws_wafv2_web_acl.this) == 0 && length(aws_wafv2_rule_group.this) == 0 && length(aws_wafv2_ip_set.this) == 0
    error_message = "Nothing is created when no key is set"
  }
}

run "visibility_keys_override_the_defaults" {
  command = plan

  variables {
    wafv2 = {
      web_acls = {
        main = {
          scope             = "REGIONAL"
          default_action    = { allow = {} }
          visibility_config = { metric_name = "custom-metric", sampled_requests_enabled = false }
        }
      }
    }
  }

  assert {
    condition     = aws_wafv2_web_acl.this["main"].visibility_config[0].metric_name == "custom-metric" && !aws_wafv2_web_acl.this["main"].visibility_config[0].sampled_requests_enabled && aws_wafv2_web_acl.this["main"].visibility_config[0].cloudwatch_metrics_enabled
    error_message = "A visibility_config key replaces its default and leaves the others"
  }
  assert {
    condition     = length(aws_wafv2_web_acl.this["main"].default_action[0].allow) == 1
    error_message = "default_action { allow = {} } must produce an allow default action"
  }
}

run "rules_given_as_a_list_reach_the_web_acl_as_json" {
  command = plan

  variables {
    wafv2 = {
      web_acls = {
        main = {
          scope          = "REGIONAL"
          default_action = { allow = {} }
          rule_json = [{
            Name             = "rate"
            Priority         = 1
            Action           = { Count = {} }
            Statement        = { RateBasedStatement = { Limit = 1000, AggregateKeyType = "IP" } }
            VisibilityConfig = { SampledRequestsEnabled = true, CloudWatchMetricsEnabled = true, MetricName = "rate" }
          }]
        }
      }
    }
  }

  assert {
    condition     = jsondecode(aws_wafv2_web_acl.this["main"].rule_json)[0].Name == "rate" && jsondecode(aws_wafv2_web_acl.this["main"].rule_json)[0].Action.Count != null
    error_message = "A list of rules is sent as the JSON of the rules, with the action Count recorded and not blocking"
  }
}

run "rules_given_as_a_string_are_sent_unchanged" {
  command = plan

  variables {
    wafv2 = {
      web_acls = {
        main = {
          scope          = "REGIONAL"
          default_action = { allow = {} }
          rule_json      = "[]"
        }
      }
    }
  }

  assert {
    condition     = aws_wafv2_web_acl.this["main"].rule_json == "[]"
    error_message = "A string is passed as it is"
  }
}

run "description_token_domains_and_entry_tags_reach_the_web_acl" {
  command = plan

  variables {
    wafv2 = {
      web_acls = {
        main = {
          scope          = "REGIONAL"
          default_action = { allow = {} }
          description    = "Baseline web ACL"
          token_domains  = ["example.com"]
          tags           = { owner = "security", Name = "from-entry" }
        }
      }
    }
  }

  assert {
    condition     = aws_wafv2_web_acl.this["main"].description == "Baseline web ACL" && contains(aws_wafv2_web_acl.this["main"].token_domains, "example.com")
    error_message = "description and token_domains must reach the web ACL"
  }
  assert {
    condition     = aws_wafv2_web_acl.this["main"].tags == tomap({ environment = "test", owner = "security", module = "terraform-aws-caf-wafv2", Name = "Dev-waf-main" })
    error_message = "The Name tag follows the naming standard, not the entry tags"
  }
}
