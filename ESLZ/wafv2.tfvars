wafv2s = {
  edge = { # Key defines the userDefinedString: part of the derived names "<env>-<userDefinedString>-<key>"

    ip_sets = {
      block = {                                                  # Key: last part of the derived name
        scope              = "REGIONAL"                          # Required: REGIONAL, or CLOUDFRONT (the provider must be in us-east-1)
        ip_address_version = "IPV4"                              # Required: IPV4 or IPV6
        addresses          = ["192.0.2.0/24", "198.51.100.7/32"] # Optional: CIDR blocks of the list
        description        = "Ranges to block"                   # Optional
        # name             = "custom-ip-set-name"                # Optional: replaces the derived name (letters, digits, _ and -; at most 128 characters)
      }
    }

    regex_pattern_sets = {
      bad-paths = {                       # Key: last part of the derived name
        scope               = "REGIONAL"  # Required
        regular_expressions = ["^/admin"] # Optional: strings, or objects with regex_string
      }
    }

    rule_groups = {
      custom = {              # Key: last part of the derived name
        scope    = "REGIONAL" # Required
        capacity = 50         # Required: whole number of at least 1; AWS fixes it when the rule group is created
        rules_json = [        # Optional: the rules in the AWS rule JSON (a list, or a string), at any statement depth
          {
            Name             = "block-bad-agents"                                                                                                                                                                                               # Name of the rule
            Priority         = 1                                                                                                                                                                                                                # Unique within the rule group
            Action           = { Block = {} }                                                                                                                                                                                                   # Block the matching requests
            Statement        = { ByteMatchStatement = { SearchString = "badbot", FieldToMatch = { SingleHeader = { Name = "user-agent" } }, TextTransformations = [{ Priority = 0, Type = "LOWERCASE" }], PositionalConstraint = "CONTAINS" } } # Match a user-agent header that contains "badbot", lowercased first
            VisibilityConfig = { SampledRequestsEnabled = true, CloudWatchMetricsEnabled = true, MetricName = "bad-agents" }                                                                                                                    # Sample the requests and publish the metric "bad-agents"
          },
        ]
      }
    }

    web_acls = {
      main = {                          # Key: last part of the derived name
        scope          = "REGIONAL"     # Required
        default_action = { allow = {} } # Required, explicit: { allow = {} } or { block = {} }
        capacity       = 300            # Optional: capacity units of the rules, stated by the caller; more than 5000 is rejected
        # rule_json    = [...]               # Optional: the rules in the AWS rule JSON (a list, or a string), at any statement depth
        # visibility_config = { metric_name = "main" } # Optional: keys replace the defaults (metrics on, sampling on, the name as the metric name)
      }
    }

    web_acl_rules = { # Single rules of a web ACL, built from the provider's blocks
      block-listed = {
        web_acl_key = "main"         # A key of web_acls ... (or web_acl_arn for an existing web ACL, never both)
        name        = "block-listed" # Required
        priority    = 10             # Required: unique within the web ACL
        action      = { count = {} } # count records the match without blocking; block enforces
        statement = {
          and_statement = { # Statements nest to two levels here; deeper rules go through rule_json
            statement = [
              { ip_set_reference_statement = { ip_set_key = "block" } },                                # ip_set_key: a key of ip_sets (or arn for an existing set)
              { not_statement = { statement = { geo_match_statement = { country_codes = ["CA"] } } } }, # Not from the listed countries
            ]
          }
        }
      }
    }

    web_acl_rule_group_associations = { # Rule groups and managed rule groups added to a web ACL
      common = {
        web_acl_key     = "main"   # A key of web_acls, or web_acl_arn
        rule_name       = "common" # Required
        priority        = 100      # Required
        override_action = "count"  # count records without blocking; none enforces the actions of the group's rules
        managed_rule_group = {     # Exactly one of managed_rule_group or rule_group_reference
          name        = "AWSManagedRulesCommonRuleSet"
          vendor_name = "AWS"
        }
      }
    }

    web_acl_associations = { # For resources a central policy service does not cover
      pool = {
        web_acl_key  = "main"                                                                        # A key of web_acls, or web_acl_arn
        resource_arn = "arn:aws:cognito-idp:ca-central-1:111111111111:userpool/ca-central-1_example" # The protected resource
      }
    }

    logging_configurations = {
      main = {
        web_acl_key             = "main"                                                                 # A key of web_acls, or web_acl_arn
        log_destination_configs = ["arn:aws:logs:ca-central-1:111111111111:log-group:aws-waf-logs-main"] # A log group must be named aws-waf-logs-*
        # redacted_fields       = []          # The Authorization header is redacted unless this is set; an empty list redacts nothing
      }
    }

    api_keys = {
      portal = {
        scope         = "REGIONAL"      # Required
        token_domains = ["example.com"] # Required
      }
    }
  }
}
