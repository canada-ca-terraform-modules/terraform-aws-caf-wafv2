# Derived names: <env>-<userDefinedString>-<key>, 1 to 128 characters of letters, digits, "_" and "-", the case kept. A cut never leaves a
# hyphen at the end, and a `name` replaces the derived one.

mock_provider "aws" {}

variables {
  env               = "Dev"
  userDefinedString = "waf"
}

run "minimum_length_name" {
  command = plan

  variables {
    env               = ""
    userDefinedString = ""
    wafv2 = {
      ip_sets = { a = { scope = "REGIONAL", ip_address_version = "IPV4" } }
    }
  }

  assert {
    condition     = aws_wafv2_ip_set.this["a"].name == "a"
    error_message = "With an empty env and userDefinedString the name is the key alone, with no leading hyphen"
  }
}

run "characters_a_name_does_not_allow_are_removed_and_the_case_is_kept" {
  command = plan

  variables {
    env               = "G3Pg"
    userDefinedString = "IRCC W1.app"
    wafv2 = {
      ip_sets = { "Block List!" = { scope = "REGIONAL", ip_address_version = "IPV4" } }
    }
  }

  assert {
    condition     = aws_wafv2_ip_set.this["Block List!"].name == "G3Pg-IRCCW1app-BlockList"
    error_message = "Characters outside letters, digits, _ and - are removed and the case is kept"
  }
}

run "name_at_the_limit_is_kept_whole" {
  command = plan

  variables {
    wafv2 = {
      # "Dev-waf-" is 8 characters, so a 120-character key makes exactly 128.
      ip_sets = { (join("", [for i in range(120) : "k"])) = { scope = "REGIONAL", ip_address_version = "IPV4" } }
    }
  }

  assert {
    condition     = length(aws_wafv2_ip_set.this[join("", [for i in range(120) : "k"])].name) == 128
    error_message = "A name of exactly 128 characters must stay whole"
  }
}

run "name_over_the_limit_is_cut_to_128_characters" {
  command = plan

  variables {
    wafv2 = {
      ip_sets = { (join("", [for i in range(130) : "k"])) = { scope = "REGIONAL", ip_address_version = "IPV4" } }
    }
  }

  assert {
    condition     = length(aws_wafv2_ip_set.this[join("", [for i in range(130) : "k"])].name) == 128
    error_message = "A longer name is cut at 128 characters"
  }
}

run "a_cut_that_lands_on_a_hyphen_is_trimmed" {
  command = plan

  variables {
    # "Dev-waf-" is 8 characters, so 119 letters then a hyphen put the hyphen at position 128 and the cut ends on it.
    wafv2 = {
      ip_sets = { (join("", concat([for i in range(119) : "k"], ["-", "end"]))) = { scope = "REGIONAL", ip_address_version = "IPV4" } }
    }
  }

  assert {
    condition     = !endswith(aws_wafv2_ip_set.this[join("", concat([for i in range(119) : "k"], ["-", "end"]))].name, "-") && length(aws_wafv2_ip_set.this[join("", concat([for i in range(119) : "k"], ["-", "end"]))].name) == 127
    error_message = "A derived name never ends with a hyphen after the cut"
  }
}

run "name_override_replaces_the_derived_name_and_is_sanitized" {
  command = plan

  variables {
    wafv2 = {
      ip_sets = { main = { scope = "REGIONAL", ip_address_version = "IPV4", name = "Allow List.v1" } }
    }
  }

  assert {
    condition     = aws_wafv2_ip_set.this["main"].name == "AllowListv1" && aws_wafv2_ip_set.this["main"].tags["Name"] == "AllowListv1"
    error_message = "The override keeps the case, drops the characters the name does not allow, and the Name tag follows it"
  }
}

run "name_override_is_cut_at_128_characters" {
  command = plan

  variables {
    wafv2 = {
      web_acls = { main = { scope = "REGIONAL", default_action = { allow = {} }, name = join("", [for i in range(200) : "x"]) } }
    }
  }

  assert {
    condition     = length(aws_wafv2_web_acl.this["main"].name) == 128
    error_message = "A custom name is cut at 128 characters"
  }
}

run "name_override_that_is_empty_after_sanitizing_falls_back_to_the_derived_name" {
  command = plan

  variables {
    wafv2 = {
      ip_sets = { main = { scope = "REGIONAL", ip_address_version = "IPV4", name = "!!!" } }
    }
  }

  assert {
    condition     = aws_wafv2_ip_set.this["main"].name == "Dev-waf-main"
    error_message = "An override with no allowed character falls back to the derived name"
  }
}
