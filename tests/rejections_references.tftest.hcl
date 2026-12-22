# Rejections of references and logging destinations. Each rejecting run changes one thing from the accepting run before it.

mock_provider "aws" {
  mock_resource "aws_wafv2_web_acl" {
    defaults = { arn = "arn:aws:wafv2:ca-central-1:123456789012:regional/webacl/test/11111111-1111-1111-1111-111111111111" }
  }
}

variables {
  env               = "Dev"
  userDefinedString = "waf"
  wafv2 = {
    web_acls = { main = { scope = "REGIONAL", default_action = { allow = {} } } }
    logging_configurations = {
      main = { web_acl_key = "main", log_destination_configs = ["arn:aws:logs:ca-central-1:123456789012:log-group:aws-waf-logs-main"] }
    }
  }
}

run "log_group_named_aws_waf_logs_is_accepted" {
  command = plan

  assert {
    condition     = length(aws_wafv2_web_acl_logging_configuration.this) == 1
    error_message = "A log group named aws-waf-logs-* is accepted"
  }
}

run "log_group_without_the_aws_waf_logs_prefix_is_rejected" {
  command = plan

  variables {
    wafv2 = {
      web_acls = { main = { scope = "REGIONAL", default_action = { allow = {} } } }
      logging_configurations = {
        main = { web_acl_key = "main", log_destination_configs = ["arn:aws:logs:ca-central-1:123456789012:log-group:app-logs"] }
      }
    }
  }

  expect_failures = [var.wafv2]
}

run "web_acl_given_by_key_and_by_arn_is_rejected" {
  command = plan

  variables {
    wafv2 = {
      web_acls = { main = { scope = "REGIONAL", default_action = { allow = {} } } }
      logging_configurations = {
        main = {
          web_acl_key             = "main"
          web_acl_arn             = "arn:aws:wafv2:ca-central-1:111111111111:regional/webacl/existing/33333333-3333-3333-3333-333333333333"
          log_destination_configs = ["arn:aws:logs:ca-central-1:123456789012:log-group:aws-waf-logs-main"]
        }
      }
    }
  }

  expect_failures = [var.wafv2]
}

run "web_acl_key_that_is_not_in_web_acls_is_rejected" {
  command = plan

  variables {
    wafv2 = {
      web_acls = { main = { scope = "REGIONAL", default_action = { allow = {} } } }
      logging_configurations = {
        main = { web_acl_key = "missing", log_destination_configs = ["arn:aws:logs:ca-central-1:123456789012:log-group:aws-waf-logs-main"] }
      }
    }
  }

  expect_failures = [aws_wafv2_web_acl_logging_configuration.this["main"]]
}
