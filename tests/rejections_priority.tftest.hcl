# Rejections of priorities and capacity. Each rejecting run changes one thing from the accepting run before it.

mock_provider "aws" {
  mock_resource "aws_wafv2_web_acl" {
    defaults = { arn = "arn:aws:wafv2:ca-central-1:123456789012:regional/webacl/test/11111111-1111-1111-1111-111111111111" }
  }
}

variables {
  env               = "Dev"
  userDefinedString = "waf"
}

run "distinct_rule_priorities_and_a_capacity_at_the_limit_are_accepted" {
  command = plan

  variables {
    wafv2 = {
      web_acls = {
        main = {
          scope          = "REGIONAL"
          default_action = { allow = {} }
          capacity       = 5000
          rule_json = [
            { Name = "a", Priority = 1, Action = { Count = {} }, Statement = { GeoMatchStatement = { CountryCodes = ["CA"] } }, VisibilityConfig = { SampledRequestsEnabled = true, CloudWatchMetricsEnabled = true, MetricName = "a" } },
            { Name = "b", Priority = 2, Action = { Count = {} }, Statement = { GeoMatchStatement = { CountryCodes = ["US"] } }, VisibilityConfig = { SampledRequestsEnabled = true, CloudWatchMetricsEnabled = true, MetricName = "b" } },
          ]
        }
      }
      web_acl_rules = {
        one = { web_acl_key = "main", name = "one", priority = 10, action = { count = {} }, statement = { geo_match_statement = { country_codes = ["CA"] } } }
        two = { web_acl_key = "main", name = "two", priority = 11, action = { count = {} }, statement = { geo_match_statement = { country_codes = ["US"] } } }
      }
    }
  }

  assert {
    condition     = length(aws_wafv2_web_acl_rule.this) == 2
    error_message = "Rules with distinct priorities are accepted"
  }
}

run "duplicate_priority_in_rule_json_is_rejected" {
  command = plan

  variables {
    wafv2 = {
      web_acls = {
        main = {
          scope          = "REGIONAL"
          default_action = { allow = {} }
          rule_json = [
            { Name = "a", Priority = 1, Action = { Count = {} }, Statement = { GeoMatchStatement = { CountryCodes = ["CA"] } }, VisibilityConfig = { SampledRequestsEnabled = true, CloudWatchMetricsEnabled = true, MetricName = "a" } },
            { Name = "b", Priority = 1, Action = { Count = {} }, Statement = { GeoMatchStatement = { CountryCodes = ["US"] } }, VisibilityConfig = { SampledRequestsEnabled = true, CloudWatchMetricsEnabled = true, MetricName = "b" } },
          ]
        }
      }
    }
  }

  expect_failures = [var.wafv2]
}

run "duplicate_priority_among_the_rules_of_one_web_acl_is_rejected" {
  command = plan

  variables {
    wafv2 = {
      web_acls = { main = { scope = "REGIONAL", default_action = { allow = {} } } }
      web_acl_rules = {
        one = { web_acl_key = "main", name = "one", priority = 10, action = { count = {} }, statement = { geo_match_statement = { country_codes = ["CA"] } } }
        two = { web_acl_key = "main", name = "two", priority = 10, action = { count = {} }, statement = { geo_match_statement = { country_codes = ["US"] } } }
      }
    }
  }

  expect_failures = [var.wafv2]
}

run "declared_capacity_above_5000_is_rejected" {
  command = plan

  variables {
    wafv2 = { web_acls = { main = { scope = "REGIONAL", default_action = { allow = {} }, capacity = 5001 } } }
  }

  expect_failures = [var.wafv2]
}
