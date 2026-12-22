## Naming logic. AWS WAF names (web ACL, rule group, IP set, regex pattern set) are 1-128 characters matching ^[\w\-]+$ (letters, digits, "_" and
## "-", no begin or end rule; WAFV2 API reference, WebACL.Name). Names are case sensitive and the case of env, userDefinedString, map keys and
## every `name` is kept: only the characters a name does not allow are removed, then the name is cut to the limit.
##
## The auto-derived name is "<env>-<userDefinedString>-<key>". Documentation/Standards/AWS-Naming-and-Tagging-Suffixes.md lists no suffix for
## these types, so the key of the map entry is the last part. A derived name is trimmed of the hyphens a cut can leave; an entry's `name` replaces
## the derived one, keeps the whole charset and is cut at the limit, never trimmed. A `name` that is empty after sanitizing falls back to the
## derived name. The metric name of a visibility_config defaults to the resource name (the metric name allows ^[\w#:\.\-/]+$, 1-255 characters).
locals {
  name-regex = "/[^0-9A-Za-z_-]/"
  name-max   = 128

  env-compliant  = replace(var.env, local.name-regex, "")
  name-compliant = replace(var.userDefinedString, local.name-regex, "")
  base-name      = "${local.env-compliant}-${local.name-compliant}"

  derived-name = { for kind in ["ip_sets", "regex_pattern_sets", "rule_groups", "web_acls"] : kind => {
    for k, v in try(var.wafv2[kind], {}) : k => (
      substr(replace(try(v.name, null) != null ? v.name : "", local.name-regex, ""), 0, local.name-max) != ""
      ? substr(replace(v.name, local.name-regex, ""), 0, local.name-max)
      : trim(substr("${local.base-name}-${replace(k, local.name-regex, "")}", 0, local.name-max), "-")
    )
  } }

  ip-set-names            = local.derived-name["ip_sets"]
  regex-pattern-set-names = local.derived-name["regex_pattern_sets"]
  rule-group-names        = local.derived-name["rule_groups"]
  web-acl-names           = local.derived-name["web_acls"]

  visibility-defaults = { cloudwatch_metrics_enabled = true, sampled_requests_enabled = true }
}
