# terraform-aws-caf-wafv2

CAF-compliant Terraform module for AWS WAF (WAFv2): IP sets, regex pattern sets, rule groups, web ACLs, single web ACL rules, rule group associations, web ACL associations, logging configurations and API keys. Supports every `aws_wafv2_*` resource of aws provider `~> 6.68` (tested against `6.71.0`), all declared through one `wafv2` object.

## Usage

### ESLZ module block (`ESLZ/wafv2.tf`)

```hcl
module "wafv2" {
  source   = "github.com/canada-ca-terraform-modules/terraform-aws-caf-wafv2.git?ref=v1.0.0"
  for_each = var.wafv2s

  userDefinedString = each.key
  env               = var.env
  wafv2             = each.value
  tags              = var.tags
}
```

Config is always a map keyed by name. See [`ESLZ/wafv2.tfvars`](ESLZ/wafv2.tfvars) for the full set of `wafv2` object parameters.

### A web ACL with an IP set, a managed rule group in count mode and logging

```hcl
module "wafv2" {
  source = "../terraform-aws-caf-wafv2"

  env               = "Dev"
  userDefinedString = "app-1"

  wafv2 = {
    web_acls = {
      main = { scope = "REGIONAL", default_action = { allow = {} } }
    }

    web_acl_rule_group_associations = {
      common = {
        web_acl_key        = "main"
        rule_name          = "common"
        priority           = 100
        override_action    = "count" # record only; "none" enforces the actions of the group's rules
        managed_rule_group = { name = "AWSManagedRulesCommonRuleSet", vendor_name = "AWS" }
      }
    }

    logging_configurations = {
      main = {
        web_acl_key             = "main"
        log_destination_configs = ["arn:aws:logs:ca-central-1:111111111111:log-group:aws-waf-logs-main"]
      }
    }
  }
}
```

The web ACL is named `Dev-app-1-main`. Every key is optional: a key that is left out creates nothing.

## How a resource is described

- **Blocks.** The name of a provider block is the key. A block that occurs once is an object (`{}` for a block with no argument, such as `allow = {}`), a block that repeats is a list of objects, and an object is accepted wherever a list is. A key the provider does not know is ignored.
- **Rules as JSON.** A web ACL takes its rules as `rule_json` and a rule group as `rules_json`: the AWS rule JSON, as a list (the module encodes it) or as a string, at any statement depth. The rules are not interpreted, so they are the way to write a nested statement of any depth, and the web ACL has no `rule` blocks.
- **Single rules.** `web_acl_rules` makes one rule of a web ACL per entry (`aws_wafv2_web_acl_rule`) from the provider's blocks. Its statement tree is generated to a fixed depth: the statement, the children of an `and_statement`, `or_statement` or `not_statement`, and one more level; a scope-down statement of a rate-based or managed rule group statement has its own two levels. A rule deeper than that goes through `rule_json`.
- **References between entries.** A web ACL is named by `web_acl_key` (a key of `web_acls`) or `web_acl_arn` (an existing web ACL), never both. In a rule's statement, `ip_set_key`, `regex_pattern_set_key` and `rule_group_key` name an entry of `ip_sets`, `regex_pattern_sets` and `rule_groups`; `arn` names an existing one.
- **Regenerating the blocks.** `generate_blocks.py` writes the region between `# BEGIN GENERATED: blocks` and `# END GENERATED: blocks` in each resource file from the provider schema (`tofu providers schema -json > schema.json`, then `python3 -B generate_blocks.py schema.json && tofu fmt`).

## Rules the module enforces

The shape of the object is checked by variable validations, and a reference to a web ACL key that does not exist by a precondition, so a plan fails with a message that names the key.

- **Scope.** Every IP set, regex pattern set, rule group, web ACL and API key has an explicit `scope`: `REGIONAL` or `CLOUDFRONT` (a CloudFront scope needs the provider in `us-east-1`).
- **Default action.** A web ACL has an explicit `default_action`, exactly one of `{ allow = {} }` or `{ block = {} }`; the module takes no default decision.
- **Priorities.** The rules of a web ACL or a rule group given as a list in `rule_json` or `rules_json` have unique `Priority` values, and the `web_acl_rules` entries of one web ACL have unique priorities.
- **Capacity.** A web ACL's capacity is computed by AWS on apply, so the check uses a `capacity` the caller declares (the sum of the capacity units of its rules): more than 5000, the limit of a web ACL, is rejected. A rule group needs a `capacity` from 1 to 5000 (the maximum capacity of a rule group), which AWS fixes when it is created.
- **Gradual enforcement.** A rule group association has `override_action` `count` (record the matches without blocking) or `none` (enforce the actions of the group's rules); it has no default, so the move to enforcement is an explicit change. A single rule's `action` is `count` or `block` (and `allow`, `captcha`, `challenge`).
- **Logging.** The Authorization header is redacted unless the entry sets `redacted_fields`; an explicit empty list redacts nothing. A CloudWatch Logs destination must be a log group whose name starts with `aws-waf-logs-`.
- **References.** `web_acl_rules`, `web_acl_rule_group_associations`, `web_acl_associations` and `logging_configurations` entries name their web ACL by exactly one of `web_acl_key` or `web_acl_arn`.

## Naming

Derived names follow `Documentation/Standards/AWS-Naming-and-Tagging-Suffixes.md`: `<env>-<userDefinedString>-<key>`, letters, digits, `_` and `-`, case kept. The standard lists no suffix for these types, so the key of the map entry is the last part of the name.

| Resource | AWS limit | `name` override |
| -------- | --------- | --------------- |
| IP set, regex pattern set, rule group, web ACL | 1 to 128 characters matching `^[\w\-]+$`, no begin or end rule | `name` on the entry |

A derived name is cut at 128 characters and the hyphen a cut can leave is trimmed, so it never ends with one. A `name` replaces the derived one, keeps its case, has the characters the name does not allow removed, is cut at 128 characters and is never trimmed; a `name` that is empty after that falls back to the derived name. The `Name` tag always follows the name. The metric name of a `visibility_config` defaults to the resource name (a metric name allows `^[\w#:\.\-/]+$`, 1 to 255 characters), and a single rule's to its `name` with the characters a name does not allow removed.

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
| ---- | ------- |
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | >= 1.9 |
| <a name="requirement_aws"></a> [aws](#requirement\_aws) | ~> 6.68 |

## Providers

| Name | Version |
| ---- | ------- |
| <a name="provider_aws"></a> [aws](#provider\_aws) | 6.75.0 |

## Modules

No modules.

## Resources

| Name | Type |
| ---- | ---- |
| [aws_wafv2_api_key.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/wafv2_api_key) | resource |
| [aws_wafv2_ip_set.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/wafv2_ip_set) | resource |
| [aws_wafv2_regex_pattern_set.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/wafv2_regex_pattern_set) | resource |
| [aws_wafv2_rule_group.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/wafv2_rule_group) | resource |
| [aws_wafv2_web_acl.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/wafv2_web_acl) | resource |
| [aws_wafv2_web_acl_association.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/wafv2_web_acl_association) | resource |
| [aws_wafv2_web_acl_logging_configuration.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/wafv2_web_acl_logging_configuration) | resource |
| [aws_wafv2_web_acl_rule.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/wafv2_web_acl_rule) | resource |
| [aws_wafv2_web_acl_rule_group_association.this](https://registry.terraform.io/providers/hashicorp/aws/latest/docs/resources/wafv2_web_acl_rule_group_association) | resource |

## Inputs

| Name | Description | Type | Default | Required |
| ---- | ----------- | ---- | ------- | :------: |
| <a name="input_env"></a> [env](#input\_env) | (Required) env value used in name generation | `string` | n/a | yes |
| <a name="input_tags"></a> [tags](#input\_tags) | Tags applied to every taggable resource (merged with the tags of each entry) | `map(string)` | `{}` | no |
| <a name="input_userDefinedString"></a> [userDefinedString](#input\_userDefinedString) | (Required) UserDefinedString part of the derived names | `string` | n/a | yes |
| <a name="input_wafv2"></a> [wafv2](#input\_wafv2) | (Required) Object describing the AWS WAF resources: ip\_sets, regex\_pattern\_sets, rule\_groups, web\_acls, web\_acl\_rules, web\_acl\_rule\_group\_associations, web\_acl\_associations, logging\_configurations and api\_keys, each a map keyed by name (see TFVars Parameters in the README). Optional `name` on an entry overrides the derived "<env>-<userDefinedString>-<key>" name. | `any` | `{}` | no |

## Outputs

| Name | Description |
| ---- | ----------- |
| <a name="output_api_key_values"></a> [api\_key\_values](#output\_api\_key\_values) | Returns the API keys, keyed by their key in wafv2.api\_keys |
| <a name="output_ip_set_arns"></a> [ip\_set\_arns](#output\_ip\_set\_arns) | Returns the ARNs of the IP sets, keyed by their key in wafv2.ip\_sets |
| <a name="output_ip_set_ids"></a> [ip\_set\_ids](#output\_ip\_set\_ids) | Returns the IDs of the IP sets, keyed by their key in wafv2.ip\_sets |
| <a name="output_ip_set_names"></a> [ip\_set\_names](#output\_ip\_set\_names) | Returns the names of the IP sets, keyed by their key in wafv2.ip\_sets |
| <a name="output_logging_configuration_ids"></a> [logging\_configuration\_ids](#output\_logging\_configuration\_ids) | Returns the IDs of the logging configurations, keyed by their key in wafv2.logging\_configurations |
| <a name="output_regex_pattern_set_arns"></a> [regex\_pattern\_set\_arns](#output\_regex\_pattern\_set\_arns) | Returns the ARNs of the regex pattern sets, keyed by their key in wafv2.regex\_pattern\_sets |
| <a name="output_regex_pattern_set_ids"></a> [regex\_pattern\_set\_ids](#output\_regex\_pattern\_set\_ids) | Returns the IDs of the regex pattern sets, keyed by their key in wafv2.regex\_pattern\_sets |
| <a name="output_regex_pattern_set_names"></a> [regex\_pattern\_set\_names](#output\_regex\_pattern\_set\_names) | Returns the names of the regex pattern sets, keyed by their key in wafv2.regex\_pattern\_sets |
| <a name="output_rule_group_arns"></a> [rule\_group\_arns](#output\_rule\_group\_arns) | Returns the ARNs of the rule groups, keyed by their key in wafv2.rule\_groups |
| <a name="output_rule_group_ids"></a> [rule\_group\_ids](#output\_rule\_group\_ids) | Returns the IDs of the rule groups, keyed by their key in wafv2.rule\_groups |
| <a name="output_rule_group_names"></a> [rule\_group\_names](#output\_rule\_group\_names) | Returns the names of the rule groups, keyed by their key in wafv2.rule\_groups |
| <a name="output_web_acl_arns"></a> [web\_acl\_arns](#output\_web\_acl\_arns) | Returns the ARNs of the web ACLs, keyed by their key in wafv2.web\_acls |
| <a name="output_web_acl_association_ids"></a> [web\_acl\_association\_ids](#output\_web\_acl\_association\_ids) | Returns the IDs of the web ACL associations, keyed by their key in wafv2.web\_acl\_associations |
| <a name="output_web_acl_capacities"></a> [web\_acl\_capacities](#output\_web\_acl\_capacities) | Returns the capacity units AWS computed for each web ACL, keyed by their key in wafv2.web\_acls |
| <a name="output_web_acl_ids"></a> [web\_acl\_ids](#output\_web\_acl\_ids) | Returns the IDs of the web ACLs, keyed by their key in wafv2.web\_acls |
| <a name="output_web_acl_names"></a> [web\_acl\_names](#output\_web\_acl\_names) | Returns the names of the web ACLs, keyed by their key in wafv2.web\_acls |
| <a name="output_web_acl_rule_group_association_rule_names"></a> [web\_acl\_rule\_group\_association\_rule\_names](#output\_web\_acl\_rule\_group\_association\_rule\_names) | Returns the rule names of the rule group associations, keyed by their key in wafv2.web\_acl\_rule\_group\_associations |
| <a name="output_web_acl_rule_names"></a> [web\_acl\_rule\_names](#output\_web\_acl\_rule\_names) | Returns the names of the single web ACL rules, keyed by their key in wafv2.web\_acl\_rules |
<!-- END_TF_DOCS -->

## TFVars Parameters

Every key of the `wafv2` object; each is a map keyed by name. A key that is not listed here is rejected.

### IP sets, regex pattern sets and API keys (`module.tf`)

| Parameter | Type | Default | Description |
| --------- | ---- | ------- | ----------- |
| `ip_sets.<key>.scope` | string | none (required) | `REGIONAL` or `CLOUDFRONT`. |
| `ip_sets.<key>.ip_address_version` | string | none (required) | `IPV4` or `IPV6`. |
| `ip_sets.<key>.addresses` | set(string) | `null` | CIDR blocks of the set. |
| `ip_sets.<key>.name`, `description`, `region`, `tags` | string, string, string, map(string) | derived, `null`, the provider's, `{}` | `name` replaces the derived name; `tags` are merged with `tags` and the module tag. |
| `regex_pattern_sets.<key>.scope` | string | none (required) | `REGIONAL` or `CLOUDFRONT`. |
| `regex_pattern_sets.<key>.regular_expressions` | list | `[]` | Strings, or objects with `regex_string`. |
| `regex_pattern_sets.<key>.name`, `description`, `region`, `tags` | | as for an IP set | |
| `api_keys.<key>.scope` | string | none (required) | `REGIONAL` or `CLOUDFRONT`. |
| `api_keys.<key>.token_domains` | set(string) | none (required) | Domains the key's tokens are valid for. |
| `api_keys.<key>.region` | string | the provider's | |

### Rule groups (`rule_groups.tf`)

| Parameter | Type | Default | Description |
| --------- | ---- | ------- | ----------- |
| `rule_groups.<key>.scope` | string | none (required) | `REGIONAL` or `CLOUDFRONT`. |
| `rule_groups.<key>.capacity` | number | none (required) | From 1 to 5000; fixed by AWS at creation. |
| `rule_groups.<key>.rules_json` | list or string | `null` | The rules in the AWS rule JSON, at any statement depth. |
| `rule_groups.<key>.visibility_config` | object | metrics on, sampling on, the name as metric name | Keys `cloudwatch_metrics_enabled`, `sampled_requests_enabled` and `metric_name` replace their default. |
| `rule_groups.<key>.custom_response_body` | list(object) | `[]` | Objects with `key`, `content` and `content_type`. |
| `rule_groups.<key>.monetization_config` | object | `null` | The provider's block. |
| `rule_groups.<key>.name`, `description`, `region`, `tags` | | as for an IP set | |

### Web ACLs (`web_acls.tf`)

| Parameter | Type | Default | Description |
| --------- | ---- | ------- | ----------- |
| `web_acls.<key>.scope` | string | none (required) | `REGIONAL` or `CLOUDFRONT`. |
| `web_acls.<key>.default_action` | object | none (required) | Exactly one of `{ allow = {} }` or `{ block = {} }`; the provider's inner blocks (`custom_response`, `custom_request_handling`) are accepted. |
| `web_acls.<key>.rule_json` | list or string | `null` | The rules in the AWS rule JSON, at any statement depth. |
| `web_acls.<key>.capacity` | number | `null` | Capacity units of the rules, declared by the caller; at most 5000. |
| `web_acls.<key>.visibility_config` | object | metrics on, sampling on, the name as metric name | As for a rule group. |
| `web_acls.<key>.token_domains` | set(string) | `null` | Domains shared by the web ACL's tokens. |
| `web_acls.<key>.association_config`, `captcha_config`, `challenge_config`, `custom_response_body`, `data_protection_config`, `monetization_config` | object or list | `null` | The provider's blocks, in the shape described above. |
| `web_acls.<key>.name`, `description`, `region`, `tags` | | as for an IP set | |

### Single rules (`web_acl_rules.tf`)

| Parameter | Type | Default | Description |
| --------- | ---- | ------- | ----------- |
| `web_acl_rules.<key>.web_acl_key` or `web_acl_arn` | string | none (exactly one) | A key of `web_acls`, or an existing web ACL. |
| `web_acl_rules.<key>.name` | string | none (required) | Name of the rule. |
| `web_acl_rules.<key>.priority` | number | none (required) | Whole number of 0 or more, unique within the web ACL. |
| `web_acl_rules.<key>.action` | object | `null` | One of `allow`, `block`, `captcha`, `challenge` or `count`, each `{}` or with its inner blocks. |
| `web_acl_rules.<key>.override_action` | object | `null` | `{ count = {} }` or `{ none = {} }`, for a rule group or managed rule group statement. |
| `web_acl_rules.<key>.statement` | object | `null` | The statement; see How a resource is described for its depth. |
| `web_acl_rules.<key>.rule_label`, `captcha_config`, `challenge_config`, `visibility_config`, `timeouts` | | `null` | The provider's blocks; `visibility_config` defaults as for a rule group. |
| `web_acl_rules.<key>.region` | string | the provider's | |

### Rule group associations (`web_acl_rule_group_associations.tf`)

| Parameter | Type | Default | Description |
| --------- | ---- | ------- | ----------- |
| `web_acl_rule_group_associations.<key>.web_acl_key` or `web_acl_arn` | string | none (exactly one) | As for a single rule. |
| `web_acl_rule_group_associations.<key>.rule_name` | string | none (required) | Name of the rule in the web ACL. |
| `web_acl_rule_group_associations.<key>.priority` | number | none (required) | Priority in the web ACL. |
| `web_acl_rule_group_associations.<key>.override_action` | string | provider default | `count` or `none`. |
| `web_acl_rule_group_associations.<key>.managed_rule_group` | object | `null` | `name`, `vendor_name`, optional `version`, `managed_rule_group_configs` and `rule_action_override`; exactly one of this or `rule_group_reference`. |
| `web_acl_rule_group_associations.<key>.rule_group_reference` | object | `null` | `arn` and optional `rule_action_override`. |
| `web_acl_rule_group_associations.<key>.visibility_config`, `timeouts`, `region` | | `null` | The provider's. |

### Web ACL associations and logging (`web_acl_associations.tf`, `logging.tf`)

| Parameter | Type | Default | Description |
| --------- | ---- | ------- | ----------- |
| `web_acl_associations.<key>.web_acl_key` or `web_acl_arn` | string | none (exactly one) | As for a single rule. |
| `web_acl_associations.<key>.resource_arn` | string | none (required) | The protected resource. |
| `web_acl_associations.<key>.timeouts`, `region` | | `null` | The provider's. |
| `logging_configurations.<key>.web_acl_key` or `web_acl_arn` | string | none (exactly one) | As for a single rule. |
| `logging_configurations.<key>.log_destination_configs` | list(string) | none (required) | A CloudWatch Logs log group (named `aws-waf-logs-*`), a Firehose delivery stream or an S3 bucket. |
| `logging_configurations.<key>.redacted_fields` | list(object) | the Authorization header | Objects with one of `method`, `query_string`, `single_header` (with `name`) or `uri_path`; `[]` redacts nothing. |
| `logging_configurations.<key>.logging_filter` | object | `null` | `default_behavior` and a list of `filter` objects (`behavior`, `requirement`, `condition`). |
| `logging_configurations.<key>.region` | string | the provider's | |

## Outputs

Each output is keyed by the key of its entry: `ip_set_ids`, `ip_set_arns`, `ip_set_names`, `regex_pattern_set_ids`, `regex_pattern_set_arns`, `regex_pattern_set_names`, `rule_group_ids`, `rule_group_arns`, `rule_group_names`, `web_acl_ids`, `web_acl_arns`, `web_acl_names`, `web_acl_capacities` (the capacity AWS computed), `web_acl_rule_names`, `web_acl_rule_group_association_rule_names`, `web_acl_association_ids`, `logging_configuration_ids` and `api_key_values` (sensitive). No output returns a whole resource.

## Scope

`scripts/coverage_check.sh hashicorp/aws 6.71.0 aws_wafv2_ .` reports every `aws_wafv2_*` resource as covered; nothing is excluded.

| File | Resources |
| ---- | --------- |
| `module.tf` | `aws_wafv2_ip_set`, `aws_wafv2_regex_pattern_set`, `aws_wafv2_api_key` |
| `rule_groups.tf` | `aws_wafv2_rule_group` |
| `web_acls.tf` | `aws_wafv2_web_acl` |
| `web_acl_rules.tf` | `aws_wafv2_web_acl_rule` |
| `web_acl_rule_group_associations.tf` | `aws_wafv2_web_acl_rule_group_association` |
| `web_acl_associations.tf` | `aws_wafv2_web_acl_association` |
| `logging.tf` | `aws_wafv2_web_acl_logging_configuration` |
