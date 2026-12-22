# Rejections of scope and default action. Each rejecting run changes one thing from the accepting run before it.

mock_provider "aws" {}

variables {
  env               = "Dev"
  userDefinedString = "waf"
}

run "web_acl_with_scope_and_default_action_is_accepted" {
  command = plan

  variables {
    wafv2 = { web_acls = { main = { scope = "CLOUDFRONT", default_action = { block = {} } } } }
  }

  assert {
    condition     = aws_wafv2_web_acl.this["main"].scope == "CLOUDFRONT"
    error_message = "CLOUDFRONT is an accepted scope"
  }
}

run "scope_other_than_regional_or_cloudfront_is_rejected" {
  command = plan

  variables {
    wafv2 = { web_acls = { main = { scope = "GLOBAL", default_action = { block = {} } } } }
  }

  expect_failures = [var.wafv2]
}

run "missing_default_action_is_rejected" {
  command = plan

  variables {
    wafv2 = { web_acls = { main = { scope = "REGIONAL" } } }
  }

  expect_failures = [var.wafv2]
}

run "default_action_with_both_allow_and_block_is_rejected" {
  command = plan

  variables {
    wafv2 = { web_acls = { main = { scope = "REGIONAL", default_action = { allow = {}, block = {} } } } }
  }

  expect_failures = [var.wafv2]
}
