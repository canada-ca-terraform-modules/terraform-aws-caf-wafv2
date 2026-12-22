# Changelog

All notable changes to this module are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/).
This file must be updated as part of every change to this module.

## [Unreleased]

### Added

- Initial module: AWS WAF declared with a single `wafv2 = each.value`, covering every `aws_wafv2_*` resource of aws provider
  6.71.0: `aws_wafv2_ip_set`, `aws_wafv2_regex_pattern_set`, `aws_wafv2_rule_group`, `aws_wafv2_web_acl`,
  `aws_wafv2_web_acl_rule`, `aws_wafv2_web_acl_rule_group_association`, `aws_wafv2_web_acl_association`,
  `aws_wafv2_web_acl_logging_configuration` and `aws_wafv2_api_key`.
- Rules of a web ACL and a rule group as the AWS rule JSON (`rule_json`, `rules_json`; a list or a string) at any statement
  depth; single rules (`web_acl_rules`) with the statement tree built from the provider's blocks to two levels, and one more
  level for a scope-down statement, generated from the provider schema by `generate_blocks.py`.
- Explicit choices with no default: the `scope` of every set, rule group, web ACL and API key, the `default_action` of a web ACL
  (`allow` or `block`), the `ip_address_version` of an IP set, and the `capacity` of a rule group. A rule group association's
  `override_action` is `none` (enforce) or `count` (record only).
- A web ACL is a key of `web_acls` or an ARN (`web_acl_key`, `web_acl_arn`, never both); an IP set, a regex pattern set and a
  rule group are found by key (`ip_set_key`, `regex_pattern_set_key`, `rule_group_key`) in a rule's statement.
- Validations: unique `Priority` in the rules of a web ACL or rule group given as a list, unique priorities among the
  `web_acl_rules` of one web ACL, a rule group `capacity` of 1 to 5000, a declared web ACL `capacity` of at most 5000, and a
  CloudWatch Logs destination named `aws-waf-logs-*`.
- Logging redacts the Authorization header unless `redacted_fields` is set; an empty list redacts nothing.
- Derived names `<env>-<userDefinedString>-<key>` of 1 to 128 characters of letters, digits, `_` and `-`, trimmed of the hyphens a
  cut can leave; a `name` replaces them with the case kept. The metric name defaults to the resource name.
- Outputs for the IDs, ARNs and names of every resource (the API key values are sensitive); no whole resource is returned.
