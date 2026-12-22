# IP sets, regex pattern sets, API keys and rule groups: each is created only when its key is configured.

mock_provider "aws" {}

variables {
  env               = "Dev"
  userDefinedString = "waf"
  tags              = { environment = "test" }
}

run "ip_set_is_created_from_its_entry" {
  command = plan

  variables {
    wafv2 = {
      ip_sets = {
        allow = { scope = "REGIONAL", ip_address_version = "IPV4", addresses = ["192.0.2.0/24", "198.51.100.7/32"], description = "Trusted ranges" }
      }
    }
  }

  assert {
    condition     = aws_wafv2_ip_set.this["allow"].ip_address_version == "IPV4" && length(aws_wafv2_ip_set.this["allow"].addresses) == 2 && aws_wafv2_ip_set.this["allow"].description == "Trusted ranges"
    error_message = "ip_address_version, addresses and description must reach the IP set"
  }
  assert {
    condition     = aws_wafv2_ip_set.this["allow"].tags == tomap({ environment = "test", module = "terraform-aws-caf-wafv2", Name = "Dev-waf-allow" })
    error_message = "The IP set carries the module tags and a Name tag following the name"
  }
  assert {
    condition     = length(aws_wafv2_regex_pattern_set.this) == 0 && length(aws_wafv2_api_key.this) == 0
    error_message = "The other kinds stay absent"
  }
}

run "regex_pattern_set_takes_strings_or_objects" {
  command = plan

  variables {
    wafv2 = {
      regex_pattern_sets = {
        bad-paths = { scope = "REGIONAL", regular_expressions = ["^/admin", { regex_string = "\\.php$" }] }
      }
    }
  }

  assert {
    condition     = length(aws_wafv2_regex_pattern_set.this["bad-paths"].regular_expression) == 2
    error_message = "Each regular expression becomes a regular_expression block, given as a string or as { regex_string }"
  }
  assert {
    condition     = length(aws_wafv2_ip_set.this) == 0
    error_message = "IP sets stay absent"
  }
}

run "api_key_is_created_from_its_entry" {
  command = plan

  variables {
    wafv2 = {
      api_keys = { portal = { scope = "REGIONAL", token_domains = ["example.com"] } }
    }
  }

  assert {
    condition     = contains(aws_wafv2_api_key.this["portal"].token_domains, "example.com") && aws_wafv2_api_key.this["portal"].scope == "REGIONAL"
    error_message = "scope and token_domains must reach the API key"
  }
}

run "rule_group_is_created_with_its_capacity_and_rules" {
  command = plan

  variables {
    wafv2 = {
      rule_groups = {
        custom = {
          scope    = "REGIONAL"
          capacity = 50
          rules_json = [{
            Name             = "block-bad-agents"
            Priority         = 1
            Action           = { Block = {} }
            Statement        = { ByteMatchStatement = { SearchString = "badbot", FieldToMatch = { SingleHeader = { Name = "user-agent" } }, TextTransformations = [{ Priority = 0, Type = "LOWERCASE" }], PositionalConstraint = "CONTAINS" } }
            VisibilityConfig = { SampledRequestsEnabled = true, CloudWatchMetricsEnabled = true, MetricName = "bad-agents" }
          }]
        }
      }
    }
  }

  assert {
    condition     = aws_wafv2_rule_group.this["custom"].name == "Dev-waf-custom" && aws_wafv2_rule_group.this["custom"].capacity == 50
    error_message = "The rule group takes its derived name and its capacity"
  }
  assert {
    condition     = jsondecode(aws_wafv2_rule_group.this["custom"].rules_json)[0].Name == "block-bad-agents" && aws_wafv2_rule_group.this["custom"].visibility_config[0].metric_name == "Dev-waf-custom"
    error_message = "The rules are sent as JSON and the visibility defaults apply"
  }
}

run "rule_group_is_absent_without_the_key" {
  command = plan

  variables {
    wafv2 = { ip_sets = { allow = { scope = "REGIONAL", ip_address_version = "IPV4" } } }
  }

  assert {
    condition     = length(aws_wafv2_rule_group.this) == 0
    error_message = "No rule group without wafv2.rule_groups"
  }
}
