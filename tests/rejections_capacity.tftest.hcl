# The capacity of a rule group is fixed at creation and is at most 5000. The rejection changes only the capacity of the accepting run.

mock_provider "aws" {}

variables {
  env               = "Dev"
  userDefinedString = "waf"
}

run "rule_group_with_the_maximum_capacity_is_accepted" {
  command = plan

  variables {
    wafv2 = { rule_groups = { custom = { scope = "REGIONAL", capacity = 5000 } } }
  }

  assert {
    condition     = aws_wafv2_rule_group.this["custom"].capacity == 5000
    error_message = "A capacity of 5000 is accepted"
  }
}

run "rule_group_capacity_above_5000_is_rejected" {
  command = plan

  variables {
    wafv2 = { rule_groups = { custom = { scope = "REGIONAL", capacity = 5001 } } }
  }

  expect_failures = [var.wafv2]
}
