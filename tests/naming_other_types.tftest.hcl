# The naming of the regex pattern set and the rule group follows the same limits as the IP set and the web ACL (1 to 128 characters of
# letters, digits, "_" and "-"): the derived name is cut at 128 characters, and a `name` replaces it.

mock_provider "aws" {}

variables {
  env               = "Dev"
  userDefinedString = "waf"
}

run "regex_pattern_set_name_is_derived_and_cut_at_128_characters" {
  command = plan

  variables {
    wafv2 = {
      regex_pattern_sets = {
        short                                   = { scope = "REGIONAL" }
        (join("", [for i in range(130) : "k"])) = { scope = "REGIONAL" }
      }
    }
  }

  assert {
    condition     = aws_wafv2_regex_pattern_set.this["short"].name == "Dev-waf-short"
    error_message = "A regex pattern set is named <env>-<userDefinedString>-<key>"
  }
  assert {
    condition     = length(aws_wafv2_regex_pattern_set.this[join("", [for i in range(130) : "k"])].name) == 128
    error_message = "A regex pattern set name longer than 128 characters is cut at 128"
  }
}

run "regex_pattern_set_name_override_is_sanitized" {
  command = plan

  variables {
    wafv2 = {
      regex_pattern_sets = { main = { scope = "REGIONAL", name = "Bad Paths.v1" } }
    }
  }

  assert {
    condition     = aws_wafv2_regex_pattern_set.this["main"].name == "BadPathsv1"
    error_message = "The override keeps the case and drops the characters the name does not allow"
  }
}

run "rule_group_name_is_derived_and_cut_at_128_characters" {
  command = plan

  variables {
    wafv2 = {
      rule_groups = {
        short                                   = { scope = "REGIONAL", capacity = 10 }
        (join("", [for i in range(130) : "k"])) = { scope = "REGIONAL", capacity = 10 }
      }
    }
  }

  assert {
    condition     = aws_wafv2_rule_group.this["short"].name == "Dev-waf-short"
    error_message = "A rule group is named <env>-<userDefinedString>-<key>"
  }
  assert {
    condition     = length(aws_wafv2_rule_group.this[join("", [for i in range(130) : "k"])].name) == 128
    error_message = "A rule group name longer than 128 characters is cut at 128"
  }
}

run "rule_group_name_override_is_sanitized" {
  command = plan

  variables {
    wafv2 = {
      rule_groups = { main = { scope = "REGIONAL", capacity = 10, name = "Custom Rules.v1" } }
    }
  }

  assert {
    condition     = aws_wafv2_rule_group.this["main"].name == "CustomRulesv1" && aws_wafv2_rule_group.this["main"].tags["Name"] == "CustomRulesv1"
    error_message = "The override keeps the case, drops the characters the name does not allow, and the Name tag follows it"
  }
}
