output "ip_set_ids" {
  description = "Returns the IDs of the IP sets, keyed by their key in wafv2.ip_sets"
  value       = { for k, s in aws_wafv2_ip_set.this : k => s.id }
}

output "ip_set_arns" {
  description = "Returns the ARNs of the IP sets, keyed by their key in wafv2.ip_sets"
  value       = local.ip_set_arns
}

output "regex_pattern_set_ids" {
  description = "Returns the IDs of the regex pattern sets, keyed by their key in wafv2.regex_pattern_sets"
  value       = { for k, s in aws_wafv2_regex_pattern_set.this : k => s.id }
}

output "regex_pattern_set_arns" {
  description = "Returns the ARNs of the regex pattern sets, keyed by their key in wafv2.regex_pattern_sets"
  value       = local.regex_pattern_set_arns
}

output "rule_group_ids" {
  description = "Returns the IDs of the rule groups, keyed by their key in wafv2.rule_groups"
  value       = { for k, g in aws_wafv2_rule_group.this : k => g.id }
}

output "rule_group_arns" {
  description = "Returns the ARNs of the rule groups, keyed by their key in wafv2.rule_groups"
  value       = local.rule_group_arns
}

output "rule_group_names" {
  description = "Returns the names of the rule groups, keyed by their key in wafv2.rule_groups"
  value       = local.rule-group-names
}

output "web_acl_ids" {
  description = "Returns the IDs of the web ACLs, keyed by their key in wafv2.web_acls"
  value       = { for k, a in aws_wafv2_web_acl.this : k => a.id }
}

output "web_acl_arns" {
  description = "Returns the ARNs of the web ACLs, keyed by their key in wafv2.web_acls"
  value       = local.web_acl_arns
}

output "web_acl_names" {
  description = "Returns the names of the web ACLs, keyed by their key in wafv2.web_acls"
  value       = local.web-acl-names
}

output "web_acl_capacities" {
  description = "Returns the capacity units AWS computed for each web ACL, keyed by their key in wafv2.web_acls"
  value       = { for k, a in aws_wafv2_web_acl.this : k => a.capacity }
}

output "ip_set_names" {
  description = "Returns the names of the IP sets, keyed by their key in wafv2.ip_sets"
  value       = local.ip-set-names
}

output "regex_pattern_set_names" {
  description = "Returns the names of the regex pattern sets, keyed by their key in wafv2.regex_pattern_sets"
  value       = local.regex-pattern-set-names
}

output "web_acl_rule_names" {
  description = "Returns the names of the single web ACL rules, keyed by their key in wafv2.web_acl_rules"
  value       = { for k, r in aws_wafv2_web_acl_rule.this : k => r.name }
}

output "web_acl_rule_group_association_rule_names" {
  description = "Returns the rule names of the rule group associations, keyed by their key in wafv2.web_acl_rule_group_associations"
  value       = { for k, a in aws_wafv2_web_acl_rule_group_association.this : k => a.rule_name }
}

output "web_acl_association_ids" {
  description = "Returns the IDs of the web ACL associations, keyed by their key in wafv2.web_acl_associations"
  value       = { for k, a in aws_wafv2_web_acl_association.this : k => a.id }
}

output "logging_configuration_ids" {
  description = "Returns the IDs of the logging configurations, keyed by their key in wafv2.logging_configurations"
  value       = { for k, l in aws_wafv2_web_acl_logging_configuration.this : k => l.id }
}

output "api_key_values" {
  description = "Returns the API keys, keyed by their key in wafv2.api_keys"
  value       = { for k, a in aws_wafv2_api_key.this : k => a.api_key }
  sensitive   = true
}
