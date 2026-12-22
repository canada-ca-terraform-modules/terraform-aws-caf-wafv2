variable "tags" {
  description = "Tags applied to every taggable resource (merged with the tags of each entry)"
  type        = map(string)
  default     = {}
}

variable "env" {
  description = "(Required) env value used in name generation"
  type        = string
}

variable "userDefinedString" {
  description = "(Required) UserDefinedString part of the derived names"
  type        = string
}

variable "wafv2" {
  description = "(Required) Object describing the AWS WAF resources: ip_sets, regex_pattern_sets, rule_groups, web_acls, web_acl_rules, web_acl_rule_group_associations, web_acl_associations, logging_configurations and api_keys, each a map keyed by name (see TFVars Parameters in the README). Optional `name` on an entry overrides the derived \"<env>-<userDefinedString>-<key>\" name."
  type        = any
  default     = {}

  validation {
    condition     = var.wafv2 == null || try(length(setsubtract(keys(var.wafv2), ["ip_sets", "regex_pattern_sets", "rule_groups", "web_acls", "web_acl_rules", "web_acl_rule_group_associations", "web_acl_associations", "logging_configurations", "api_keys"])) == 0, false)
    error_message = "wafv2 must be an object whose keys are among ip_sets, regex_pattern_sets, rule_groups, web_acls, web_acl_rules, web_acl_rule_group_associations, web_acl_associations, logging_configurations and api_keys."
  }

  validation {
    condition = alltrue([
      for e in concat(
        values(try(var.wafv2.ip_sets, {})), values(try(var.wafv2.regex_pattern_sets, {})), values(try(var.wafv2.rule_groups, {})),
        values(try(var.wafv2.web_acls, {})), values(try(var.wafv2.api_keys, {}))
      ) : contains(["REGIONAL", "CLOUDFRONT"], try(e.scope, ""))
    ])
    error_message = "Every ip_sets, regex_pattern_sets, rule_groups, web_acls and api_keys entry needs an explicit scope: REGIONAL or CLOUDFRONT (CLOUDFRONT only with the provider in us-east-1)."
  }

  validation {
    condition     = alltrue([for k, s in try(var.wafv2.ip_sets, {}) : contains(["IPV4", "IPV6"], try(s.ip_address_version, ""))])
    error_message = "Every ip_sets entry needs an explicit ip_address_version: IPV4 or IPV6."
  }

  validation {
    condition = alltrue([
      for k, g in try(var.wafv2.rule_groups, {}) : try(g.capacity >= 1 && g.capacity <= 5000 && g.capacity == floor(g.capacity), false)
    ])
    error_message = "Every rule_groups entry needs a capacity from 1 to 5000 (a whole number; AWS fixes it when the rule group is created, and 5000 is the maximum capacity of a rule group)."
  }

  validation {
    condition = alltrue([
      for k, a in try(var.wafv2.web_acls, {}) :
      try(length(setintersection(keys(a.default_action), ["allow", "block"])) == 1 && length(a.default_action) == 1, false)
    ])
    error_message = "Every web_acls entry needs an explicit default_action with exactly one of allow or block (for example { block = {} }); the module takes no default decision."
  }

  validation {
    condition = alltrue([
      for k, a in try(var.wafv2.web_acls, {}) : try(a.capacity, null) == null || try(a.capacity >= 0 && a.capacity <= 5000, false)
    ])
    error_message = "A web_acls entry's declared capacity (the sum of the capacity units of its rules, which the caller states because AWS computes it only on apply) must be between 0 and 5000, the capacity limit of a web ACL."
  }

  validation {
    condition = alltrue([
      for k, a in merge(try(var.wafv2.web_acls, {}), try(var.wafv2.rule_groups, {})) :
      try(length([for r in try(a.rule_json, a.rules_json) : r.Priority]) == length(distinct([for r in try(a.rule_json, a.rules_json) : r.Priority])), true)
    ])
    error_message = "The rules given in rule_json (web_acls) or rules_json (rule_groups) as a list must have unique Priority values within the web ACL or rule group."
  }

  validation {
    condition = alltrue([
      for k, a in try(var.wafv2.web_acls, {}) : !(try(a.rule_json, null) != null && try(a.rules, null) != null)
    ])
    error_message = "A web_acls entry takes its rules as rule_json; it has no rules key."
  }

  validation {
    condition = alltrue([
      for k, a in concat(
        values(try(var.wafv2.web_acl_rules, {})), values(try(var.wafv2.web_acl_rule_group_associations, {})), values(try(var.wafv2.logging_configurations, {})),
        values(try(var.wafv2.web_acl_associations, {}))
      ) : (try(a.web_acl_key, null) != null) != (try(a.web_acl_arn, null) != null)
    ])
    error_message = "Every web_acl_rules, web_acl_rule_group_associations, logging_configurations and web_acl_associations entry needs exactly one of web_acl_key (a key of web_acls) or web_acl_arn (an existing web ACL)."
  }

  validation {
    condition = alltrue([
      for k, a in try(var.wafv2.web_acl_rules, {}) : try(a.priority >= 0 && a.priority == floor(a.priority), false)
    ])
    error_message = "Every web_acl_rules entry needs a priority (a whole number of 0 or more)."
  }

  validation {
    condition = alltrue([
      for web_acl in distinct([for k, a in try(var.wafv2.web_acl_rules, {}) : coalesce(try(a.web_acl_key, null), try(a.web_acl_arn, null))]) :
      length([for k, a in try(var.wafv2.web_acl_rules, {}) : a.priority if coalesce(try(a.web_acl_key, null), try(a.web_acl_arn, null)) == web_acl]) ==
      length(distinct([for k, a in try(var.wafv2.web_acl_rules, {}) : a.priority if coalesce(try(a.web_acl_key, null), try(a.web_acl_arn, null)) == web_acl]))
    ])
    error_message = "The web_acl_rules entries of one web ACL must have unique priorities."
  }

  validation {
    condition = alltrue([
      for k, a in try(var.wafv2.web_acl_rule_group_associations, {}) :
      try(a.priority >= 0, false) && (try(a.managed_rule_group, null) != null) != (try(a.rule_group_reference, null) != null)
    ])
    error_message = "Every web_acl_rule_group_associations entry needs a priority and exactly one of managed_rule_group or rule_group_reference."
  }

  validation {
    condition = alltrue([
      for k, a in try(var.wafv2.web_acl_rule_group_associations, {}) :
      try(a.override_action, null) == null || contains(["none", "count"], a.override_action)
    ])
    error_message = "override_action of a web_acl_rule_group_associations entry is none (enforce the rule actions) or count (record only)."
  }

  validation {
    condition = alltrue([
      for k, a in try(var.wafv2.web_acl_associations, {}) : try(can(regex("^arn:", a.resource_arn)), false)
    ])
    error_message = "Every web_acl_associations entry needs a resource_arn."
  }

  validation {
    condition = alltrue([
      for k, l in try(var.wafv2.logging_configurations, {}) :
      try(length(l.log_destination_configs) > 0, false) && alltrue([
        for d in l.log_destination_configs : !can(regex(":log-group:", d)) || can(regex(":log-group:aws-waf-logs-", d))
      ])
    ])
    error_message = "Every logging_configurations entry needs log_destination_configs, and a CloudWatch Logs destination must be a log group whose name starts with aws-waf-logs-."
  }

  validation {
    condition = alltrue([
      for k, a in try(var.wafv2.api_keys, {}) : try(length(a.token_domains) > 0, false)
    ])
    error_message = "Every api_keys entry needs token_domains."
  }
}
