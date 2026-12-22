## Single rules of a web ACL (aws_wafv2_web_acl_rule), each a resource of its own. The statement tree is generated to a fixed depth
## (generate_blocks.py); deeper rules go through `rule_json` of the web ACL. The web ACL is a key of web_acls or an existing ARN.
locals {
  web-acl-rules = {
    for k, r in try(var.wafv2.web_acl_rules, {}) : k => merge(r, {
      resolved_web_acl_arn = try(r.web_acl_arn, try(local.web_acl_arns[r.web_acl_key], null))
      visibility_config    = [merge(local.visibility-defaults, { metric_name = replace(try(r.name, k), local.name-regex, "") }, try(r.visibility_config, {}))]
    })
  }
}

resource "aws_wafv2_web_acl_rule" "this" {
  for_each = local.web-acl-rules

  name        = each.value.name
  priority    = each.value.priority
  web_acl_arn = each.value.resolved_web_acl_arn
  region      = try(each.value.region, null)

  lifecycle {
    precondition {
      condition     = each.value.resolved_web_acl_arn != null
      error_message = "web_acl_rules '${each.key}' names the web ACL key '${try(each.value.web_acl_key, "")}', which is not a key of web_acls."
    }
  }

  # BEGIN GENERATED: blocks
  dynamic "action" {
    for_each = [for v in flatten([try(each.value.action, [])]) : v if v != null]
    iterator = i1
    content {
      dynamic "allow" {
        for_each = [for v in flatten([try(i1.value.allow, [])]) : v if v != null]
        iterator = i2
        content {
          dynamic "custom_request_handling" {
            for_each = [for v in flatten([try(i2.value.custom_request_handling, [])]) : v if v != null]
            iterator = i3
            content {
              dynamic "insert_header" {
                for_each = [for v in flatten([try(i3.value.insert_header, [])]) : v if v != null]
                iterator = i4
                content {
                  name  = try(i4.value.name, null)
                  value = try(i4.value.value, null)
                }
              }
            }
          }
        }
      }
      dynamic "block" {
        for_each = [for v in flatten([try(i1.value.block, [])]) : v if v != null]
        iterator = i2
        content {
          dynamic "custom_response" {
            for_each = [for v in flatten([try(i2.value.custom_response, [])]) : v if v != null]
            iterator = i3
            content {
              custom_response_body_key = try(i3.value.custom_response_body_key, null)
              response_code            = try(i3.value.response_code, null)
              dynamic "response_header" {
                for_each = [for v in flatten([try(i3.value.response_header, [])]) : v if v != null]
                iterator = i4
                content {
                  name  = try(i4.value.name, null)
                  value = try(i4.value.value, null)
                }
              }
            }
          }
        }
      }
      dynamic "captcha" {
        for_each = [for v in flatten([try(i1.value.captcha, [])]) : v if v != null]
        iterator = i2
        content {
          dynamic "custom_request_handling" {
            for_each = [for v in flatten([try(i2.value.custom_request_handling, [])]) : v if v != null]
            iterator = i3
            content {
              dynamic "insert_header" {
                for_each = [for v in flatten([try(i3.value.insert_header, [])]) : v if v != null]
                iterator = i4
                content {
                  name  = try(i4.value.name, null)
                  value = try(i4.value.value, null)
                }
              }
            }
          }
        }
      }
      dynamic "challenge" {
        for_each = [for v in flatten([try(i1.value.challenge, [])]) : v if v != null]
        iterator = i2
        content {
          dynamic "custom_request_handling" {
            for_each = [for v in flatten([try(i2.value.custom_request_handling, [])]) : v if v != null]
            iterator = i3
            content {
              dynamic "insert_header" {
                for_each = [for v in flatten([try(i3.value.insert_header, [])]) : v if v != null]
                iterator = i4
                content {
                  name  = try(i4.value.name, null)
                  value = try(i4.value.value, null)
                }
              }
            }
          }
        }
      }
      dynamic "count" {
        for_each = [for v in flatten([try(i1.value.count, [])]) : v if v != null]
        iterator = i2
        content {
          dynamic "custom_request_handling" {
            for_each = [for v in flatten([try(i2.value.custom_request_handling, [])]) : v if v != null]
            iterator = i3
            content {
              dynamic "insert_header" {
                for_each = [for v in flatten([try(i3.value.insert_header, [])]) : v if v != null]
                iterator = i4
                content {
                  name  = try(i4.value.name, null)
                  value = try(i4.value.value, null)
                }
              }
            }
          }
        }
      }
    }
  }
  dynamic "captcha_config" {
    for_each = [for v in flatten([try(each.value.captcha_config, [])]) : v if v != null]
    iterator = i1
    content {
      dynamic "immunity_time_property" {
        for_each = [for v in flatten([try(i1.value.immunity_time_property, [])]) : v if v != null]
        iterator = i2
        content {
          immunity_time = try(i2.value.immunity_time, null)
        }
      }
    }
  }
  dynamic "challenge_config" {
    for_each = [for v in flatten([try(each.value.challenge_config, [])]) : v if v != null]
    iterator = i1
    content {
      dynamic "immunity_time_property" {
        for_each = [for v in flatten([try(i1.value.immunity_time_property, [])]) : v if v != null]
        iterator = i2
        content {
          immunity_time = try(i2.value.immunity_time, null)
        }
      }
    }
  }
  dynamic "override_action" {
    for_each = [for v in flatten([try(each.value.override_action, [])]) : v if v != null]
    iterator = i1
    content {
      dynamic "count" {
        for_each = [for v in flatten([try(i1.value.count, [])]) : v if v != null]
        iterator = i2
        content {
        }
      }
      dynamic "none" {
        for_each = [for v in flatten([try(i1.value.none, [])]) : v if v != null]
        iterator = i2
        content {
        }
      }
    }
  }
  dynamic "rule_label" {
    for_each = [for v in flatten([try(each.value.rule_label, [])]) : v if v != null]
    iterator = i1
    content {
      name = try(i1.value.name, null)
    }
  }
  dynamic "statement" {
    for_each = [for v in flatten([try(each.value.statement, [])]) : v if v != null]
    iterator = i1
    content {
      dynamic "and_statement" {
        for_each = [for v in flatten([try(i1.value.and_statement, [])]) : v if v != null]
        iterator = i2
        content {
          dynamic "statement" {
            for_each = [for v in flatten([try(i2.value.statement, [])]) : v if v != null]
            iterator = i3
            content {
              dynamic "asn_match_statement" {
                for_each = [for v in flatten([try(i3.value.asn_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  asn_list = try(i4.value.asn_list, null)
                  dynamic "forwarded_ip_config" {
                    for_each = [for v in flatten([try(i4.value.forwarded_ip_config, [])]) : v if v != null]
                    iterator = i5
                    content {
                      fallback_behavior = try(i5.value.fallback_behavior, null)
                      header_name       = try(i5.value.header_name, null)
                    }
                  }
                }
              }
              dynamic "byte_match_statement" {
                for_each = [for v in flatten([try(i3.value.byte_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  positional_constraint = try(i4.value.positional_constraint, null)
                  search_string         = try(i4.value.search_string, null)
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "geo_match_statement" {
                for_each = [for v in flatten([try(i3.value.geo_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  country_codes = try(i4.value.country_codes, null)
                  dynamic "forwarded_ip_config" {
                    for_each = [for v in flatten([try(i4.value.forwarded_ip_config, [])]) : v if v != null]
                    iterator = i5
                    content {
                      fallback_behavior = try(i5.value.fallback_behavior, null)
                      header_name       = try(i5.value.header_name, null)
                    }
                  }
                }
              }
              dynamic "ip_set_reference_statement" {
                for_each = [for v in flatten([try(i3.value.ip_set_reference_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  arn = try(i4.value.arn, local.ip_set_arns[i4.value.ip_set_key])
                  dynamic "ip_set_forwarded_ip_config" {
                    for_each = [for v in flatten([try(i4.value.ip_set_forwarded_ip_config, [])]) : v if v != null]
                    iterator = i5
                    content {
                      fallback_behavior = try(i5.value.fallback_behavior, null)
                      header_name       = try(i5.value.header_name, null)
                      position          = try(i5.value.position, null)
                    }
                  }
                }
              }
              dynamic "label_match_statement" {
                for_each = [for v in flatten([try(i3.value.label_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  key   = try(i4.value.key, null)
                  scope = try(i4.value.scope, null)
                }
              }
              dynamic "regex_match_statement" {
                for_each = [for v in flatten([try(i3.value.regex_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  regex_string = try(i4.value.regex_string, null)
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "regex_pattern_set_reference_statement" {
                for_each = [for v in flatten([try(i3.value.regex_pattern_set_reference_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  arn = try(i4.value.arn, local.regex_pattern_set_arns[i4.value.regex_pattern_set_key])
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "size_constraint_statement" {
                for_each = [for v in flatten([try(i3.value.size_constraint_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  comparison_operator = try(i4.value.comparison_operator, null)
                  size                = try(i4.value.size, null)
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "sqli_match_statement" {
                for_each = [for v in flatten([try(i3.value.sqli_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  sensitivity_level = try(i4.value.sensitivity_level, null)
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "xss_match_statement" {
                for_each = [for v in flatten([try(i3.value.xss_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
            }
          }
        }
      }
      dynamic "asn_match_statement" {
        for_each = [for v in flatten([try(i1.value.asn_match_statement, [])]) : v if v != null]
        iterator = i2
        content {
          asn_list = try(i2.value.asn_list, null)
          dynamic "forwarded_ip_config" {
            for_each = [for v in flatten([try(i2.value.forwarded_ip_config, [])]) : v if v != null]
            iterator = i3
            content {
              fallback_behavior = try(i3.value.fallback_behavior, null)
              header_name       = try(i3.value.header_name, null)
            }
          }
        }
      }
      dynamic "byte_match_statement" {
        for_each = [for v in flatten([try(i1.value.byte_match_statement, [])]) : v if v != null]
        iterator = i2
        content {
          positional_constraint = try(i2.value.positional_constraint, null)
          search_string         = try(i2.value.search_string, null)
          dynamic "field_to_match" {
            for_each = [for v in flatten([try(i2.value.field_to_match, [])]) : v if v != null]
            iterator = i3
            content {
              dynamic "all_query_arguments" {
                for_each = [for v in flatten([try(i3.value.all_query_arguments, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
              dynamic "body" {
                for_each = [for v in flatten([try(i3.value.body, [])]) : v if v != null]
                iterator = i4
                content {
                  oversize_handling = try(i4.value.oversize_handling, null)
                }
              }
              dynamic "cookies" {
                for_each = [for v in flatten([try(i3.value.cookies, [])]) : v if v != null]
                iterator = i4
                content {
                  match_scope       = try(i4.value.match_scope, null)
                  oversize_handling = try(i4.value.oversize_handling, null)
                  dynamic "match_pattern" {
                    for_each = [for v in flatten([try(i4.value.match_pattern, [])]) : v if v != null]
                    iterator = i5
                    content {
                      excluded_cookies = try(i5.value.excluded_cookies, null)
                      included_cookies = try(i5.value.included_cookies, null)
                      dynamic "all" {
                        for_each = [for v in flatten([try(i5.value.all, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                }
              }
              dynamic "header_order" {
                for_each = [for v in flatten([try(i3.value.header_order, [])]) : v if v != null]
                iterator = i4
                content {
                  oversize_handling = try(i4.value.oversize_handling, null)
                }
              }
              dynamic "headers" {
                for_each = [for v in flatten([try(i3.value.headers, [])]) : v if v != null]
                iterator = i4
                content {
                  match_scope       = try(i4.value.match_scope, null)
                  oversize_handling = try(i4.value.oversize_handling, null)
                  dynamic "match_pattern" {
                    for_each = [for v in flatten([try(i4.value.match_pattern, [])]) : v if v != null]
                    iterator = i5
                    content {
                      excluded_headers = try(i5.value.excluded_headers, null)
                      included_headers = try(i5.value.included_headers, null)
                      dynamic "all" {
                        for_each = [for v in flatten([try(i5.value.all, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                }
              }
              dynamic "ja3_fingerprint" {
                for_each = [for v in flatten([try(i3.value.ja3_fingerprint, [])]) : v if v != null]
                iterator = i4
                content {
                  fallback_behavior = try(i4.value.fallback_behavior, null)
                }
              }
              dynamic "ja4_fingerprint" {
                for_each = [for v in flatten([try(i3.value.ja4_fingerprint, [])]) : v if v != null]
                iterator = i4
                content {
                  fallback_behavior = try(i4.value.fallback_behavior, null)
                }
              }
              dynamic "json_body" {
                for_each = [for v in flatten([try(i3.value.json_body, [])]) : v if v != null]
                iterator = i4
                content {
                  invalid_fallback_behavior = try(i4.value.invalid_fallback_behavior, null)
                  match_scope               = try(i4.value.match_scope, null)
                  oversize_handling         = try(i4.value.oversize_handling, null)
                  dynamic "match_pattern" {
                    for_each = [for v in flatten([try(i4.value.match_pattern, [])]) : v if v != null]
                    iterator = i5
                    content {
                      included_paths = try(i5.value.included_paths, null)
                      dynamic "all" {
                        for_each = [for v in flatten([try(i5.value.all, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                }
              }
              dynamic "method" {
                for_each = [for v in flatten([try(i3.value.method, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
              dynamic "query_string" {
                for_each = [for v in flatten([try(i3.value.query_string, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
              dynamic "single_header" {
                for_each = [for v in flatten([try(i3.value.single_header, [])]) : v if v != null]
                iterator = i4
                content {
                  name = try(i4.value.name, null)
                }
              }
              dynamic "single_query_argument" {
                for_each = [for v in flatten([try(i3.value.single_query_argument, [])]) : v if v != null]
                iterator = i4
                content {
                  name = try(i4.value.name, null)
                }
              }
              dynamic "uri_fragment" {
                for_each = [for v in flatten([try(i3.value.uri_fragment, [])]) : v if v != null]
                iterator = i4
                content {
                  fallback_behavior = try(i4.value.fallback_behavior, null)
                }
              }
              dynamic "uri_path" {
                for_each = [for v in flatten([try(i3.value.uri_path, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
            }
          }
          dynamic "text_transformation" {
            for_each = [for v in flatten([try(i2.value.text_transformation, [])]) : v if v != null]
            iterator = i3
            content {
              priority = try(i3.value.priority, null)
              type     = try(i3.value.type, null)
            }
          }
        }
      }
      dynamic "geo_match_statement" {
        for_each = [for v in flatten([try(i1.value.geo_match_statement, [])]) : v if v != null]
        iterator = i2
        content {
          country_codes = try(i2.value.country_codes, null)
          dynamic "forwarded_ip_config" {
            for_each = [for v in flatten([try(i2.value.forwarded_ip_config, [])]) : v if v != null]
            iterator = i3
            content {
              fallback_behavior = try(i3.value.fallback_behavior, null)
              header_name       = try(i3.value.header_name, null)
            }
          }
        }
      }
      dynamic "ip_set_reference_statement" {
        for_each = [for v in flatten([try(i1.value.ip_set_reference_statement, [])]) : v if v != null]
        iterator = i2
        content {
          arn = try(i2.value.arn, local.ip_set_arns[i2.value.ip_set_key])
          dynamic "ip_set_forwarded_ip_config" {
            for_each = [for v in flatten([try(i2.value.ip_set_forwarded_ip_config, [])]) : v if v != null]
            iterator = i3
            content {
              fallback_behavior = try(i3.value.fallback_behavior, null)
              header_name       = try(i3.value.header_name, null)
              position          = try(i3.value.position, null)
            }
          }
        }
      }
      dynamic "label_match_statement" {
        for_each = [for v in flatten([try(i1.value.label_match_statement, [])]) : v if v != null]
        iterator = i2
        content {
          key   = try(i2.value.key, null)
          scope = try(i2.value.scope, null)
        }
      }
      dynamic "managed_rule_group_statement" {
        for_each = [for v in flatten([try(i1.value.managed_rule_group_statement, [])]) : v if v != null]
        iterator = i2
        content {
          name        = try(i2.value.name, null)
          vendor_name = try(i2.value.vendor_name, null)
          version     = try(i2.value.version, null)
          dynamic "managed_rule_group_configs" {
            for_each = [for v in flatten([try(i2.value.managed_rule_group_configs, [])]) : v if v != null]
            iterator = i3
            content {
              dynamic "aws_managed_rules_acfp_rule_set" {
                for_each = [for v in flatten([try(i3.value.aws_managed_rules_acfp_rule_set, [])]) : v if v != null]
                iterator = i4
                content {
                  creation_path          = try(i4.value.creation_path, null)
                  enable_regex_in_path   = try(i4.value.enable_regex_in_path, null)
                  registration_page_path = try(i4.value.registration_page_path, null)
                  dynamic "request_inspection" {
                    for_each = [for v in flatten([try(i4.value.request_inspection, [])]) : v if v != null]
                    iterator = i5
                    content {
                      payload_type = try(i5.value.payload_type, null)
                      dynamic "address_fields" {
                        for_each = [for v in flatten([try(i5.value.address_fields, [])]) : v if v != null]
                        iterator = i6
                        content {
                          identifiers = try(i6.value.identifiers, null)
                        }
                      }
                      dynamic "email_field" {
                        for_each = [for v in flatten([try(i5.value.email_field, [])]) : v if v != null]
                        iterator = i6
                        content {
                          identifier = try(i6.value.identifier, null)
                        }
                      }
                      dynamic "password_field" {
                        for_each = [for v in flatten([try(i5.value.password_field, [])]) : v if v != null]
                        iterator = i6
                        content {
                          identifier = try(i6.value.identifier, null)
                        }
                      }
                      dynamic "phone_number_fields" {
                        for_each = [for v in flatten([try(i5.value.phone_number_fields, [])]) : v if v != null]
                        iterator = i6
                        content {
                          identifiers = try(i6.value.identifiers, null)
                        }
                      }
                      dynamic "username_field" {
                        for_each = [for v in flatten([try(i5.value.username_field, [])]) : v if v != null]
                        iterator = i6
                        content {
                          identifier = try(i6.value.identifier, null)
                        }
                      }
                    }
                  }
                  dynamic "response_inspection" {
                    for_each = [for v in flatten([try(i4.value.response_inspection, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "body_contains" {
                        for_each = [for v in flatten([try(i5.value.body_contains, [])]) : v if v != null]
                        iterator = i6
                        content {
                          failure_strings = try(i6.value.failure_strings, null)
                          success_strings = try(i6.value.success_strings, null)
                        }
                      }
                      dynamic "header" {
                        for_each = [for v in flatten([try(i5.value.header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          failure_values = try(i6.value.failure_values, null)
                          name           = try(i6.value.name, null)
                          success_values = try(i6.value.success_values, null)
                        }
                      }
                      dynamic "json" {
                        for_each = [for v in flatten([try(i5.value.json, [])]) : v if v != null]
                        iterator = i6
                        content {
                          failure_values = try(i6.value.failure_values, null)
                          identifier     = try(i6.value.identifier, null)
                          success_values = try(i6.value.success_values, null)
                        }
                      }
                      dynamic "status_code" {
                        for_each = [for v in flatten([try(i5.value.status_code, [])]) : v if v != null]
                        iterator = i6
                        content {
                          failure_codes = try(i6.value.failure_codes, null)
                          success_codes = try(i6.value.success_codes, null)
                        }
                      }
                    }
                  }
                }
              }
              dynamic "aws_managed_rules_anti_ddos_rule_set" {
                for_each = [for v in flatten([try(i3.value.aws_managed_rules_anti_ddos_rule_set, [])]) : v if v != null]
                iterator = i4
                content {
                  sensitivity_to_block = try(i4.value.sensitivity_to_block, null)
                  dynamic "client_side_action_config" {
                    for_each = [for v in flatten([try(i4.value.client_side_action_config, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "challenge" {
                        for_each = [for v in flatten([try(i5.value.challenge, [])]) : v if v != null]
                        iterator = i6
                        content {
                          sensitivity     = try(i6.value.sensitivity, null)
                          usage_of_action = try(i6.value.usage_of_action, null)
                          dynamic "exempt_uri_regular_expression" {
                            for_each = [for v in flatten([try(i6.value.exempt_uri_regular_expression, [])]) : v if v != null]
                            iterator = i7
                            content {
                              regex_string = try(i7.value.regex_string, null)
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
              dynamic "aws_managed_rules_atp_rule_set" {
                for_each = [for v in flatten([try(i3.value.aws_managed_rules_atp_rule_set, [])]) : v if v != null]
                iterator = i4
                content {
                  enable_regex_in_path = try(i4.value.enable_regex_in_path, null)
                  login_path           = try(i4.value.login_path, null)
                  dynamic "request_inspection" {
                    for_each = [for v in flatten([try(i4.value.request_inspection, [])]) : v if v != null]
                    iterator = i5
                    content {
                      payload_type = try(i5.value.payload_type, null)
                      dynamic "password_field" {
                        for_each = [for v in flatten([try(i5.value.password_field, [])]) : v if v != null]
                        iterator = i6
                        content {
                          identifier = try(i6.value.identifier, null)
                        }
                      }
                      dynamic "username_field" {
                        for_each = [for v in flatten([try(i5.value.username_field, [])]) : v if v != null]
                        iterator = i6
                        content {
                          identifier = try(i6.value.identifier, null)
                        }
                      }
                    }
                  }
                  dynamic "response_inspection" {
                    for_each = [for v in flatten([try(i4.value.response_inspection, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "body_contains" {
                        for_each = [for v in flatten([try(i5.value.body_contains, [])]) : v if v != null]
                        iterator = i6
                        content {
                          failure_strings = try(i6.value.failure_strings, null)
                          success_strings = try(i6.value.success_strings, null)
                        }
                      }
                      dynamic "header" {
                        for_each = [for v in flatten([try(i5.value.header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          failure_values = try(i6.value.failure_values, null)
                          name           = try(i6.value.name, null)
                          success_values = try(i6.value.success_values, null)
                        }
                      }
                      dynamic "json" {
                        for_each = [for v in flatten([try(i5.value.json, [])]) : v if v != null]
                        iterator = i6
                        content {
                          failure_values = try(i6.value.failure_values, null)
                          identifier     = try(i6.value.identifier, null)
                          success_values = try(i6.value.success_values, null)
                        }
                      }
                      dynamic "status_code" {
                        for_each = [for v in flatten([try(i5.value.status_code, [])]) : v if v != null]
                        iterator = i6
                        content {
                          failure_codes = try(i6.value.failure_codes, null)
                          success_codes = try(i6.value.success_codes, null)
                        }
                      }
                    }
                  }
                }
              }
              dynamic "aws_managed_rules_bot_control_rule_set" {
                for_each = [for v in flatten([try(i3.value.aws_managed_rules_bot_control_rule_set, [])]) : v if v != null]
                iterator = i4
                content {
                  enable_machine_learning = try(i4.value.enable_machine_learning, null)
                  inspection_level        = try(i4.value.inspection_level, null)
                }
              }
              dynamic "password_field" {
                for_each = [for v in flatten([try(i3.value.password_field, [])]) : v if v != null]
                iterator = i4
                content {
                  identifier = try(i4.value.identifier, null)
                }
              }
              dynamic "username_field" {
                for_each = [for v in flatten([try(i3.value.username_field, [])]) : v if v != null]
                iterator = i4
                content {
                  identifier = try(i4.value.identifier, null)
                }
              }
            }
          }
          dynamic "rule_action_override" {
            for_each = [for v in flatten([try(i2.value.rule_action_override, [])]) : v if v != null]
            iterator = i3
            content {
              name = try(i3.value.name, null)
              dynamic "action_to_use" {
                for_each = [for v in flatten([try(i3.value.action_to_use, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "allow" {
                    for_each = [for v in flatten([try(i4.value.allow, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "custom_request_handling" {
                        for_each = [for v in flatten([try(i5.value.custom_request_handling, [])]) : v if v != null]
                        iterator = i6
                        content {
                          dynamic "insert_header" {
                            for_each = [for v in flatten([try(i6.value.insert_header, [])]) : v if v != null]
                            iterator = i7
                            content {
                              name  = try(i7.value.name, null)
                              value = try(i7.value.value, null)
                            }
                          }
                        }
                      }
                    }
                  }
                  dynamic "block" {
                    for_each = [for v in flatten([try(i4.value.block, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "custom_response" {
                        for_each = [for v in flatten([try(i5.value.custom_response, [])]) : v if v != null]
                        iterator = i6
                        content {
                          custom_response_body_key = try(i6.value.custom_response_body_key, null)
                          response_code            = try(i6.value.response_code, null)
                          dynamic "response_header" {
                            for_each = [for v in flatten([try(i6.value.response_header, [])]) : v if v != null]
                            iterator = i7
                            content {
                              name  = try(i7.value.name, null)
                              value = try(i7.value.value, null)
                            }
                          }
                        }
                      }
                    }
                  }
                  dynamic "captcha" {
                    for_each = [for v in flatten([try(i4.value.captcha, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "custom_request_handling" {
                        for_each = [for v in flatten([try(i5.value.custom_request_handling, [])]) : v if v != null]
                        iterator = i6
                        content {
                          dynamic "insert_header" {
                            for_each = [for v in flatten([try(i6.value.insert_header, [])]) : v if v != null]
                            iterator = i7
                            content {
                              name  = try(i7.value.name, null)
                              value = try(i7.value.value, null)
                            }
                          }
                        }
                      }
                    }
                  }
                  dynamic "challenge" {
                    for_each = [for v in flatten([try(i4.value.challenge, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "custom_request_handling" {
                        for_each = [for v in flatten([try(i5.value.custom_request_handling, [])]) : v if v != null]
                        iterator = i6
                        content {
                          dynamic "insert_header" {
                            for_each = [for v in flatten([try(i6.value.insert_header, [])]) : v if v != null]
                            iterator = i7
                            content {
                              name  = try(i7.value.name, null)
                              value = try(i7.value.value, null)
                            }
                          }
                        }
                      }
                    }
                  }
                  dynamic "count" {
                    for_each = [for v in flatten([try(i4.value.count, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "custom_request_handling" {
                        for_each = [for v in flatten([try(i5.value.custom_request_handling, [])]) : v if v != null]
                        iterator = i6
                        content {
                          dynamic "insert_header" {
                            for_each = [for v in flatten([try(i6.value.insert_header, [])]) : v if v != null]
                            iterator = i7
                            content {
                              name  = try(i7.value.name, null)
                              value = try(i7.value.value, null)
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
          dynamic "scope_down_statement" {
            for_each = [for v in flatten([try(i2.value.scope_down_statement, [])]) : v if v != null]
            iterator = i3
            content {
              dynamic "and_statement" {
                for_each = [for v in flatten([try(i3.value.and_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "statement" {
                    for_each = [for v in flatten([try(i4.value.statement, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "asn_match_statement" {
                        for_each = [for v in flatten([try(i5.value.asn_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          asn_list = try(i6.value.asn_list, null)
                          dynamic "forwarded_ip_config" {
                            for_each = [for v in flatten([try(i6.value.forwarded_ip_config, [])]) : v if v != null]
                            iterator = i7
                            content {
                              fallback_behavior = try(i7.value.fallback_behavior, null)
                              header_name       = try(i7.value.header_name, null)
                            }
                          }
                        }
                      }
                      dynamic "byte_match_statement" {
                        for_each = [for v in flatten([try(i5.value.byte_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          positional_constraint = try(i6.value.positional_constraint, null)
                          search_string         = try(i6.value.search_string, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "geo_match_statement" {
                        for_each = [for v in flatten([try(i5.value.geo_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          country_codes = try(i6.value.country_codes, null)
                          dynamic "forwarded_ip_config" {
                            for_each = [for v in flatten([try(i6.value.forwarded_ip_config, [])]) : v if v != null]
                            iterator = i7
                            content {
                              fallback_behavior = try(i7.value.fallback_behavior, null)
                              header_name       = try(i7.value.header_name, null)
                            }
                          }
                        }
                      }
                      dynamic "ip_set_reference_statement" {
                        for_each = [for v in flatten([try(i5.value.ip_set_reference_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          arn = try(i6.value.arn, local.ip_set_arns[i6.value.ip_set_key])
                          dynamic "ip_set_forwarded_ip_config" {
                            for_each = [for v in flatten([try(i6.value.ip_set_forwarded_ip_config, [])]) : v if v != null]
                            iterator = i7
                            content {
                              fallback_behavior = try(i7.value.fallback_behavior, null)
                              header_name       = try(i7.value.header_name, null)
                              position          = try(i7.value.position, null)
                            }
                          }
                        }
                      }
                      dynamic "label_match_statement" {
                        for_each = [for v in flatten([try(i5.value.label_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          key   = try(i6.value.key, null)
                          scope = try(i6.value.scope, null)
                        }
                      }
                      dynamic "regex_match_statement" {
                        for_each = [for v in flatten([try(i5.value.regex_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          regex_string = try(i6.value.regex_string, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "regex_pattern_set_reference_statement" {
                        for_each = [for v in flatten([try(i5.value.regex_pattern_set_reference_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          arn = try(i6.value.arn, local.regex_pattern_set_arns[i6.value.regex_pattern_set_key])
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "size_constraint_statement" {
                        for_each = [for v in flatten([try(i5.value.size_constraint_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          comparison_operator = try(i6.value.comparison_operator, null)
                          size                = try(i6.value.size, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "sqli_match_statement" {
                        for_each = [for v in flatten([try(i5.value.sqli_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          sensitivity_level = try(i6.value.sensitivity_level, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "xss_match_statement" {
                        for_each = [for v in flatten([try(i5.value.xss_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
              dynamic "asn_match_statement" {
                for_each = [for v in flatten([try(i3.value.asn_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  asn_list = try(i4.value.asn_list, null)
                  dynamic "forwarded_ip_config" {
                    for_each = [for v in flatten([try(i4.value.forwarded_ip_config, [])]) : v if v != null]
                    iterator = i5
                    content {
                      fallback_behavior = try(i5.value.fallback_behavior, null)
                      header_name       = try(i5.value.header_name, null)
                    }
                  }
                }
              }
              dynamic "byte_match_statement" {
                for_each = [for v in flatten([try(i3.value.byte_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  positional_constraint = try(i4.value.positional_constraint, null)
                  search_string         = try(i4.value.search_string, null)
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "geo_match_statement" {
                for_each = [for v in flatten([try(i3.value.geo_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  country_codes = try(i4.value.country_codes, null)
                  dynamic "forwarded_ip_config" {
                    for_each = [for v in flatten([try(i4.value.forwarded_ip_config, [])]) : v if v != null]
                    iterator = i5
                    content {
                      fallback_behavior = try(i5.value.fallback_behavior, null)
                      header_name       = try(i5.value.header_name, null)
                    }
                  }
                }
              }
              dynamic "ip_set_reference_statement" {
                for_each = [for v in flatten([try(i3.value.ip_set_reference_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  arn = try(i4.value.arn, local.ip_set_arns[i4.value.ip_set_key])
                  dynamic "ip_set_forwarded_ip_config" {
                    for_each = [for v in flatten([try(i4.value.ip_set_forwarded_ip_config, [])]) : v if v != null]
                    iterator = i5
                    content {
                      fallback_behavior = try(i5.value.fallback_behavior, null)
                      header_name       = try(i5.value.header_name, null)
                      position          = try(i5.value.position, null)
                    }
                  }
                }
              }
              dynamic "label_match_statement" {
                for_each = [for v in flatten([try(i3.value.label_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  key   = try(i4.value.key, null)
                  scope = try(i4.value.scope, null)
                }
              }
              dynamic "not_statement" {
                for_each = [for v in flatten([try(i3.value.not_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "statement" {
                    for_each = [for v in flatten([try(i4.value.statement, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "asn_match_statement" {
                        for_each = [for v in flatten([try(i5.value.asn_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          asn_list = try(i6.value.asn_list, null)
                          dynamic "forwarded_ip_config" {
                            for_each = [for v in flatten([try(i6.value.forwarded_ip_config, [])]) : v if v != null]
                            iterator = i7
                            content {
                              fallback_behavior = try(i7.value.fallback_behavior, null)
                              header_name       = try(i7.value.header_name, null)
                            }
                          }
                        }
                      }
                      dynamic "byte_match_statement" {
                        for_each = [for v in flatten([try(i5.value.byte_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          positional_constraint = try(i6.value.positional_constraint, null)
                          search_string         = try(i6.value.search_string, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "geo_match_statement" {
                        for_each = [for v in flatten([try(i5.value.geo_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          country_codes = try(i6.value.country_codes, null)
                          dynamic "forwarded_ip_config" {
                            for_each = [for v in flatten([try(i6.value.forwarded_ip_config, [])]) : v if v != null]
                            iterator = i7
                            content {
                              fallback_behavior = try(i7.value.fallback_behavior, null)
                              header_name       = try(i7.value.header_name, null)
                            }
                          }
                        }
                      }
                      dynamic "ip_set_reference_statement" {
                        for_each = [for v in flatten([try(i5.value.ip_set_reference_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          arn = try(i6.value.arn, local.ip_set_arns[i6.value.ip_set_key])
                          dynamic "ip_set_forwarded_ip_config" {
                            for_each = [for v in flatten([try(i6.value.ip_set_forwarded_ip_config, [])]) : v if v != null]
                            iterator = i7
                            content {
                              fallback_behavior = try(i7.value.fallback_behavior, null)
                              header_name       = try(i7.value.header_name, null)
                              position          = try(i7.value.position, null)
                            }
                          }
                        }
                      }
                      dynamic "label_match_statement" {
                        for_each = [for v in flatten([try(i5.value.label_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          key   = try(i6.value.key, null)
                          scope = try(i6.value.scope, null)
                        }
                      }
                      dynamic "regex_match_statement" {
                        for_each = [for v in flatten([try(i5.value.regex_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          regex_string = try(i6.value.regex_string, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "regex_pattern_set_reference_statement" {
                        for_each = [for v in flatten([try(i5.value.regex_pattern_set_reference_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          arn = try(i6.value.arn, local.regex_pattern_set_arns[i6.value.regex_pattern_set_key])
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "size_constraint_statement" {
                        for_each = [for v in flatten([try(i5.value.size_constraint_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          comparison_operator = try(i6.value.comparison_operator, null)
                          size                = try(i6.value.size, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "sqli_match_statement" {
                        for_each = [for v in flatten([try(i5.value.sqli_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          sensitivity_level = try(i6.value.sensitivity_level, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "xss_match_statement" {
                        for_each = [for v in flatten([try(i5.value.xss_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
              dynamic "or_statement" {
                for_each = [for v in flatten([try(i3.value.or_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "statement" {
                    for_each = [for v in flatten([try(i4.value.statement, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "asn_match_statement" {
                        for_each = [for v in flatten([try(i5.value.asn_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          asn_list = try(i6.value.asn_list, null)
                          dynamic "forwarded_ip_config" {
                            for_each = [for v in flatten([try(i6.value.forwarded_ip_config, [])]) : v if v != null]
                            iterator = i7
                            content {
                              fallback_behavior = try(i7.value.fallback_behavior, null)
                              header_name       = try(i7.value.header_name, null)
                            }
                          }
                        }
                      }
                      dynamic "byte_match_statement" {
                        for_each = [for v in flatten([try(i5.value.byte_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          positional_constraint = try(i6.value.positional_constraint, null)
                          search_string         = try(i6.value.search_string, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "geo_match_statement" {
                        for_each = [for v in flatten([try(i5.value.geo_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          country_codes = try(i6.value.country_codes, null)
                          dynamic "forwarded_ip_config" {
                            for_each = [for v in flatten([try(i6.value.forwarded_ip_config, [])]) : v if v != null]
                            iterator = i7
                            content {
                              fallback_behavior = try(i7.value.fallback_behavior, null)
                              header_name       = try(i7.value.header_name, null)
                            }
                          }
                        }
                      }
                      dynamic "ip_set_reference_statement" {
                        for_each = [for v in flatten([try(i5.value.ip_set_reference_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          arn = try(i6.value.arn, local.ip_set_arns[i6.value.ip_set_key])
                          dynamic "ip_set_forwarded_ip_config" {
                            for_each = [for v in flatten([try(i6.value.ip_set_forwarded_ip_config, [])]) : v if v != null]
                            iterator = i7
                            content {
                              fallback_behavior = try(i7.value.fallback_behavior, null)
                              header_name       = try(i7.value.header_name, null)
                              position          = try(i7.value.position, null)
                            }
                          }
                        }
                      }
                      dynamic "label_match_statement" {
                        for_each = [for v in flatten([try(i5.value.label_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          key   = try(i6.value.key, null)
                          scope = try(i6.value.scope, null)
                        }
                      }
                      dynamic "regex_match_statement" {
                        for_each = [for v in flatten([try(i5.value.regex_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          regex_string = try(i6.value.regex_string, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "regex_pattern_set_reference_statement" {
                        for_each = [for v in flatten([try(i5.value.regex_pattern_set_reference_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          arn = try(i6.value.arn, local.regex_pattern_set_arns[i6.value.regex_pattern_set_key])
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "size_constraint_statement" {
                        for_each = [for v in flatten([try(i5.value.size_constraint_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          comparison_operator = try(i6.value.comparison_operator, null)
                          size                = try(i6.value.size, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "sqli_match_statement" {
                        for_each = [for v in flatten([try(i5.value.sqli_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          sensitivity_level = try(i6.value.sensitivity_level, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "xss_match_statement" {
                        for_each = [for v in flatten([try(i5.value.xss_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
              dynamic "regex_match_statement" {
                for_each = [for v in flatten([try(i3.value.regex_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  regex_string = try(i4.value.regex_string, null)
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "regex_pattern_set_reference_statement" {
                for_each = [for v in flatten([try(i3.value.regex_pattern_set_reference_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  arn = try(i4.value.arn, local.regex_pattern_set_arns[i4.value.regex_pattern_set_key])
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "size_constraint_statement" {
                for_each = [for v in flatten([try(i3.value.size_constraint_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  comparison_operator = try(i4.value.comparison_operator, null)
                  size                = try(i4.value.size, null)
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "sqli_match_statement" {
                for_each = [for v in flatten([try(i3.value.sqli_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  sensitivity_level = try(i4.value.sensitivity_level, null)
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "xss_match_statement" {
                for_each = [for v in flatten([try(i3.value.xss_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
            }
          }
        }
      }
      dynamic "not_statement" {
        for_each = [for v in flatten([try(i1.value.not_statement, [])]) : v if v != null]
        iterator = i2
        content {
          dynamic "statement" {
            for_each = [for v in flatten([try(i2.value.statement, [])]) : v if v != null]
            iterator = i3
            content {
              dynamic "asn_match_statement" {
                for_each = [for v in flatten([try(i3.value.asn_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  asn_list = try(i4.value.asn_list, null)
                  dynamic "forwarded_ip_config" {
                    for_each = [for v in flatten([try(i4.value.forwarded_ip_config, [])]) : v if v != null]
                    iterator = i5
                    content {
                      fallback_behavior = try(i5.value.fallback_behavior, null)
                      header_name       = try(i5.value.header_name, null)
                    }
                  }
                }
              }
              dynamic "byte_match_statement" {
                for_each = [for v in flatten([try(i3.value.byte_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  positional_constraint = try(i4.value.positional_constraint, null)
                  search_string         = try(i4.value.search_string, null)
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "geo_match_statement" {
                for_each = [for v in flatten([try(i3.value.geo_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  country_codes = try(i4.value.country_codes, null)
                  dynamic "forwarded_ip_config" {
                    for_each = [for v in flatten([try(i4.value.forwarded_ip_config, [])]) : v if v != null]
                    iterator = i5
                    content {
                      fallback_behavior = try(i5.value.fallback_behavior, null)
                      header_name       = try(i5.value.header_name, null)
                    }
                  }
                }
              }
              dynamic "ip_set_reference_statement" {
                for_each = [for v in flatten([try(i3.value.ip_set_reference_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  arn = try(i4.value.arn, local.ip_set_arns[i4.value.ip_set_key])
                  dynamic "ip_set_forwarded_ip_config" {
                    for_each = [for v in flatten([try(i4.value.ip_set_forwarded_ip_config, [])]) : v if v != null]
                    iterator = i5
                    content {
                      fallback_behavior = try(i5.value.fallback_behavior, null)
                      header_name       = try(i5.value.header_name, null)
                      position          = try(i5.value.position, null)
                    }
                  }
                }
              }
              dynamic "label_match_statement" {
                for_each = [for v in flatten([try(i3.value.label_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  key   = try(i4.value.key, null)
                  scope = try(i4.value.scope, null)
                }
              }
              dynamic "regex_match_statement" {
                for_each = [for v in flatten([try(i3.value.regex_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  regex_string = try(i4.value.regex_string, null)
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "regex_pattern_set_reference_statement" {
                for_each = [for v in flatten([try(i3.value.regex_pattern_set_reference_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  arn = try(i4.value.arn, local.regex_pattern_set_arns[i4.value.regex_pattern_set_key])
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "size_constraint_statement" {
                for_each = [for v in flatten([try(i3.value.size_constraint_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  comparison_operator = try(i4.value.comparison_operator, null)
                  size                = try(i4.value.size, null)
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "sqli_match_statement" {
                for_each = [for v in flatten([try(i3.value.sqli_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  sensitivity_level = try(i4.value.sensitivity_level, null)
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "xss_match_statement" {
                for_each = [for v in flatten([try(i3.value.xss_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
            }
          }
        }
      }
      dynamic "or_statement" {
        for_each = [for v in flatten([try(i1.value.or_statement, [])]) : v if v != null]
        iterator = i2
        content {
          dynamic "statement" {
            for_each = [for v in flatten([try(i2.value.statement, [])]) : v if v != null]
            iterator = i3
            content {
              dynamic "asn_match_statement" {
                for_each = [for v in flatten([try(i3.value.asn_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  asn_list = try(i4.value.asn_list, null)
                  dynamic "forwarded_ip_config" {
                    for_each = [for v in flatten([try(i4.value.forwarded_ip_config, [])]) : v if v != null]
                    iterator = i5
                    content {
                      fallback_behavior = try(i5.value.fallback_behavior, null)
                      header_name       = try(i5.value.header_name, null)
                    }
                  }
                }
              }
              dynamic "byte_match_statement" {
                for_each = [for v in flatten([try(i3.value.byte_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  positional_constraint = try(i4.value.positional_constraint, null)
                  search_string         = try(i4.value.search_string, null)
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "geo_match_statement" {
                for_each = [for v in flatten([try(i3.value.geo_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  country_codes = try(i4.value.country_codes, null)
                  dynamic "forwarded_ip_config" {
                    for_each = [for v in flatten([try(i4.value.forwarded_ip_config, [])]) : v if v != null]
                    iterator = i5
                    content {
                      fallback_behavior = try(i5.value.fallback_behavior, null)
                      header_name       = try(i5.value.header_name, null)
                    }
                  }
                }
              }
              dynamic "ip_set_reference_statement" {
                for_each = [for v in flatten([try(i3.value.ip_set_reference_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  arn = try(i4.value.arn, local.ip_set_arns[i4.value.ip_set_key])
                  dynamic "ip_set_forwarded_ip_config" {
                    for_each = [for v in flatten([try(i4.value.ip_set_forwarded_ip_config, [])]) : v if v != null]
                    iterator = i5
                    content {
                      fallback_behavior = try(i5.value.fallback_behavior, null)
                      header_name       = try(i5.value.header_name, null)
                      position          = try(i5.value.position, null)
                    }
                  }
                }
              }
              dynamic "label_match_statement" {
                for_each = [for v in flatten([try(i3.value.label_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  key   = try(i4.value.key, null)
                  scope = try(i4.value.scope, null)
                }
              }
              dynamic "regex_match_statement" {
                for_each = [for v in flatten([try(i3.value.regex_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  regex_string = try(i4.value.regex_string, null)
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "regex_pattern_set_reference_statement" {
                for_each = [for v in flatten([try(i3.value.regex_pattern_set_reference_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  arn = try(i4.value.arn, local.regex_pattern_set_arns[i4.value.regex_pattern_set_key])
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "size_constraint_statement" {
                for_each = [for v in flatten([try(i3.value.size_constraint_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  comparison_operator = try(i4.value.comparison_operator, null)
                  size                = try(i4.value.size, null)
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "sqli_match_statement" {
                for_each = [for v in flatten([try(i3.value.sqli_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  sensitivity_level = try(i4.value.sensitivity_level, null)
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "xss_match_statement" {
                for_each = [for v in flatten([try(i3.value.xss_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
            }
          }
        }
      }
      dynamic "rate_based_statement" {
        for_each = [for v in flatten([try(i1.value.rate_based_statement, [])]) : v if v != null]
        iterator = i2
        content {
          aggregate_key_type    = try(i2.value.aggregate_key_type, null)
          evaluation_window_sec = try(i2.value.evaluation_window_sec, null)
          limit                 = try(i2.value.limit, null)
          dynamic "custom_keys" {
            for_each = [for v in flatten([try(i2.value.custom_keys, [])]) : v if v != null]
            iterator = i3
            content {
              dynamic "asn" {
                for_each = [for v in flatten([try(i3.value.asn, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
              dynamic "cookie" {
                for_each = [for v in flatten([try(i3.value.cookie, [])]) : v if v != null]
                iterator = i4
                content {
                  name = try(i4.value.name, null)
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "forwarded_ip" {
                for_each = [for v in flatten([try(i3.value.forwarded_ip, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
              dynamic "header" {
                for_each = [for v in flatten([try(i3.value.header, [])]) : v if v != null]
                iterator = i4
                content {
                  name = try(i4.value.name, null)
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "http_method" {
                for_each = [for v in flatten([try(i3.value.http_method, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
              dynamic "ip" {
                for_each = [for v in flatten([try(i3.value.ip, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
              dynamic "ja3_fingerprint" {
                for_each = [for v in flatten([try(i3.value.ja3_fingerprint, [])]) : v if v != null]
                iterator = i4
                content {
                  fallback_behavior = try(i4.value.fallback_behavior, null)
                }
              }
              dynamic "ja4_fingerprint" {
                for_each = [for v in flatten([try(i3.value.ja4_fingerprint, [])]) : v if v != null]
                iterator = i4
                content {
                  fallback_behavior = try(i4.value.fallback_behavior, null)
                }
              }
              dynamic "label_namespace" {
                for_each = [for v in flatten([try(i3.value.label_namespace, [])]) : v if v != null]
                iterator = i4
                content {
                  namespace = try(i4.value.namespace, null)
                }
              }
              dynamic "query_argument" {
                for_each = [for v in flatten([try(i3.value.query_argument, [])]) : v if v != null]
                iterator = i4
                content {
                  name = try(i4.value.name, null)
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "query_string" {
                for_each = [for v in flatten([try(i3.value.query_string, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "uri_path" {
                for_each = [for v in flatten([try(i3.value.uri_path, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
            }
          }
          dynamic "forwarded_ip_config" {
            for_each = [for v in flatten([try(i2.value.forwarded_ip_config, [])]) : v if v != null]
            iterator = i3
            content {
              fallback_behavior = try(i3.value.fallback_behavior, null)
              header_name       = try(i3.value.header_name, null)
            }
          }
          dynamic "scope_down_statement" {
            for_each = [for v in flatten([try(i2.value.scope_down_statement, [])]) : v if v != null]
            iterator = i3
            content {
              dynamic "and_statement" {
                for_each = [for v in flatten([try(i3.value.and_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "statement" {
                    for_each = [for v in flatten([try(i4.value.statement, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "asn_match_statement" {
                        for_each = [for v in flatten([try(i5.value.asn_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          asn_list = try(i6.value.asn_list, null)
                          dynamic "forwarded_ip_config" {
                            for_each = [for v in flatten([try(i6.value.forwarded_ip_config, [])]) : v if v != null]
                            iterator = i7
                            content {
                              fallback_behavior = try(i7.value.fallback_behavior, null)
                              header_name       = try(i7.value.header_name, null)
                            }
                          }
                        }
                      }
                      dynamic "byte_match_statement" {
                        for_each = [for v in flatten([try(i5.value.byte_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          positional_constraint = try(i6.value.positional_constraint, null)
                          search_string         = try(i6.value.search_string, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "geo_match_statement" {
                        for_each = [for v in flatten([try(i5.value.geo_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          country_codes = try(i6.value.country_codes, null)
                          dynamic "forwarded_ip_config" {
                            for_each = [for v in flatten([try(i6.value.forwarded_ip_config, [])]) : v if v != null]
                            iterator = i7
                            content {
                              fallback_behavior = try(i7.value.fallback_behavior, null)
                              header_name       = try(i7.value.header_name, null)
                            }
                          }
                        }
                      }
                      dynamic "ip_set_reference_statement" {
                        for_each = [for v in flatten([try(i5.value.ip_set_reference_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          arn = try(i6.value.arn, local.ip_set_arns[i6.value.ip_set_key])
                          dynamic "ip_set_forwarded_ip_config" {
                            for_each = [for v in flatten([try(i6.value.ip_set_forwarded_ip_config, [])]) : v if v != null]
                            iterator = i7
                            content {
                              fallback_behavior = try(i7.value.fallback_behavior, null)
                              header_name       = try(i7.value.header_name, null)
                              position          = try(i7.value.position, null)
                            }
                          }
                        }
                      }
                      dynamic "label_match_statement" {
                        for_each = [for v in flatten([try(i5.value.label_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          key   = try(i6.value.key, null)
                          scope = try(i6.value.scope, null)
                        }
                      }
                      dynamic "regex_match_statement" {
                        for_each = [for v in flatten([try(i5.value.regex_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          regex_string = try(i6.value.regex_string, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "regex_pattern_set_reference_statement" {
                        for_each = [for v in flatten([try(i5.value.regex_pattern_set_reference_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          arn = try(i6.value.arn, local.regex_pattern_set_arns[i6.value.regex_pattern_set_key])
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "size_constraint_statement" {
                        for_each = [for v in flatten([try(i5.value.size_constraint_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          comparison_operator = try(i6.value.comparison_operator, null)
                          size                = try(i6.value.size, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "sqli_match_statement" {
                        for_each = [for v in flatten([try(i5.value.sqli_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          sensitivity_level = try(i6.value.sensitivity_level, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "xss_match_statement" {
                        for_each = [for v in flatten([try(i5.value.xss_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
              dynamic "asn_match_statement" {
                for_each = [for v in flatten([try(i3.value.asn_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  asn_list = try(i4.value.asn_list, null)
                  dynamic "forwarded_ip_config" {
                    for_each = [for v in flatten([try(i4.value.forwarded_ip_config, [])]) : v if v != null]
                    iterator = i5
                    content {
                      fallback_behavior = try(i5.value.fallback_behavior, null)
                      header_name       = try(i5.value.header_name, null)
                    }
                  }
                }
              }
              dynamic "byte_match_statement" {
                for_each = [for v in flatten([try(i3.value.byte_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  positional_constraint = try(i4.value.positional_constraint, null)
                  search_string         = try(i4.value.search_string, null)
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "geo_match_statement" {
                for_each = [for v in flatten([try(i3.value.geo_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  country_codes = try(i4.value.country_codes, null)
                  dynamic "forwarded_ip_config" {
                    for_each = [for v in flatten([try(i4.value.forwarded_ip_config, [])]) : v if v != null]
                    iterator = i5
                    content {
                      fallback_behavior = try(i5.value.fallback_behavior, null)
                      header_name       = try(i5.value.header_name, null)
                    }
                  }
                }
              }
              dynamic "ip_set_reference_statement" {
                for_each = [for v in flatten([try(i3.value.ip_set_reference_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  arn = try(i4.value.arn, local.ip_set_arns[i4.value.ip_set_key])
                  dynamic "ip_set_forwarded_ip_config" {
                    for_each = [for v in flatten([try(i4.value.ip_set_forwarded_ip_config, [])]) : v if v != null]
                    iterator = i5
                    content {
                      fallback_behavior = try(i5.value.fallback_behavior, null)
                      header_name       = try(i5.value.header_name, null)
                      position          = try(i5.value.position, null)
                    }
                  }
                }
              }
              dynamic "label_match_statement" {
                for_each = [for v in flatten([try(i3.value.label_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  key   = try(i4.value.key, null)
                  scope = try(i4.value.scope, null)
                }
              }
              dynamic "not_statement" {
                for_each = [for v in flatten([try(i3.value.not_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "statement" {
                    for_each = [for v in flatten([try(i4.value.statement, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "asn_match_statement" {
                        for_each = [for v in flatten([try(i5.value.asn_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          asn_list = try(i6.value.asn_list, null)
                          dynamic "forwarded_ip_config" {
                            for_each = [for v in flatten([try(i6.value.forwarded_ip_config, [])]) : v if v != null]
                            iterator = i7
                            content {
                              fallback_behavior = try(i7.value.fallback_behavior, null)
                              header_name       = try(i7.value.header_name, null)
                            }
                          }
                        }
                      }
                      dynamic "byte_match_statement" {
                        for_each = [for v in flatten([try(i5.value.byte_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          positional_constraint = try(i6.value.positional_constraint, null)
                          search_string         = try(i6.value.search_string, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "geo_match_statement" {
                        for_each = [for v in flatten([try(i5.value.geo_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          country_codes = try(i6.value.country_codes, null)
                          dynamic "forwarded_ip_config" {
                            for_each = [for v in flatten([try(i6.value.forwarded_ip_config, [])]) : v if v != null]
                            iterator = i7
                            content {
                              fallback_behavior = try(i7.value.fallback_behavior, null)
                              header_name       = try(i7.value.header_name, null)
                            }
                          }
                        }
                      }
                      dynamic "ip_set_reference_statement" {
                        for_each = [for v in flatten([try(i5.value.ip_set_reference_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          arn = try(i6.value.arn, local.ip_set_arns[i6.value.ip_set_key])
                          dynamic "ip_set_forwarded_ip_config" {
                            for_each = [for v in flatten([try(i6.value.ip_set_forwarded_ip_config, [])]) : v if v != null]
                            iterator = i7
                            content {
                              fallback_behavior = try(i7.value.fallback_behavior, null)
                              header_name       = try(i7.value.header_name, null)
                              position          = try(i7.value.position, null)
                            }
                          }
                        }
                      }
                      dynamic "label_match_statement" {
                        for_each = [for v in flatten([try(i5.value.label_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          key   = try(i6.value.key, null)
                          scope = try(i6.value.scope, null)
                        }
                      }
                      dynamic "regex_match_statement" {
                        for_each = [for v in flatten([try(i5.value.regex_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          regex_string = try(i6.value.regex_string, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "regex_pattern_set_reference_statement" {
                        for_each = [for v in flatten([try(i5.value.regex_pattern_set_reference_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          arn = try(i6.value.arn, local.regex_pattern_set_arns[i6.value.regex_pattern_set_key])
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "size_constraint_statement" {
                        for_each = [for v in flatten([try(i5.value.size_constraint_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          comparison_operator = try(i6.value.comparison_operator, null)
                          size                = try(i6.value.size, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "sqli_match_statement" {
                        for_each = [for v in flatten([try(i5.value.sqli_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          sensitivity_level = try(i6.value.sensitivity_level, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "xss_match_statement" {
                        for_each = [for v in flatten([try(i5.value.xss_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
              dynamic "or_statement" {
                for_each = [for v in flatten([try(i3.value.or_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "statement" {
                    for_each = [for v in flatten([try(i4.value.statement, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "asn_match_statement" {
                        for_each = [for v in flatten([try(i5.value.asn_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          asn_list = try(i6.value.asn_list, null)
                          dynamic "forwarded_ip_config" {
                            for_each = [for v in flatten([try(i6.value.forwarded_ip_config, [])]) : v if v != null]
                            iterator = i7
                            content {
                              fallback_behavior = try(i7.value.fallback_behavior, null)
                              header_name       = try(i7.value.header_name, null)
                            }
                          }
                        }
                      }
                      dynamic "byte_match_statement" {
                        for_each = [for v in flatten([try(i5.value.byte_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          positional_constraint = try(i6.value.positional_constraint, null)
                          search_string         = try(i6.value.search_string, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "geo_match_statement" {
                        for_each = [for v in flatten([try(i5.value.geo_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          country_codes = try(i6.value.country_codes, null)
                          dynamic "forwarded_ip_config" {
                            for_each = [for v in flatten([try(i6.value.forwarded_ip_config, [])]) : v if v != null]
                            iterator = i7
                            content {
                              fallback_behavior = try(i7.value.fallback_behavior, null)
                              header_name       = try(i7.value.header_name, null)
                            }
                          }
                        }
                      }
                      dynamic "ip_set_reference_statement" {
                        for_each = [for v in flatten([try(i5.value.ip_set_reference_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          arn = try(i6.value.arn, local.ip_set_arns[i6.value.ip_set_key])
                          dynamic "ip_set_forwarded_ip_config" {
                            for_each = [for v in flatten([try(i6.value.ip_set_forwarded_ip_config, [])]) : v if v != null]
                            iterator = i7
                            content {
                              fallback_behavior = try(i7.value.fallback_behavior, null)
                              header_name       = try(i7.value.header_name, null)
                              position          = try(i7.value.position, null)
                            }
                          }
                        }
                      }
                      dynamic "label_match_statement" {
                        for_each = [for v in flatten([try(i5.value.label_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          key   = try(i6.value.key, null)
                          scope = try(i6.value.scope, null)
                        }
                      }
                      dynamic "regex_match_statement" {
                        for_each = [for v in flatten([try(i5.value.regex_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          regex_string = try(i6.value.regex_string, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "regex_pattern_set_reference_statement" {
                        for_each = [for v in flatten([try(i5.value.regex_pattern_set_reference_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          arn = try(i6.value.arn, local.regex_pattern_set_arns[i6.value.regex_pattern_set_key])
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "size_constraint_statement" {
                        for_each = [for v in flatten([try(i5.value.size_constraint_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          comparison_operator = try(i6.value.comparison_operator, null)
                          size                = try(i6.value.size, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "sqli_match_statement" {
                        for_each = [for v in flatten([try(i5.value.sqli_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          sensitivity_level = try(i6.value.sensitivity_level, null)
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                      dynamic "xss_match_statement" {
                        for_each = [for v in flatten([try(i5.value.xss_match_statement, [])]) : v if v != null]
                        iterator = i6
                        content {
                          dynamic "field_to_match" {
                            for_each = [for v in flatten([try(i6.value.field_to_match, [])]) : v if v != null]
                            iterator = i7
                            content {
                              dynamic "all_query_arguments" {
                                for_each = [for v in flatten([try(i7.value.all_query_arguments, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "body" {
                                for_each = [for v in flatten([try(i7.value.body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "cookies" {
                                for_each = [for v in flatten([try(i7.value.cookies, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_cookies = try(i9.value.excluded_cookies, null)
                                      included_cookies = try(i9.value.included_cookies, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "header_order" {
                                for_each = [for v in flatten([try(i7.value.header_order, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                }
                              }
                              dynamic "headers" {
                                for_each = [for v in flatten([try(i7.value.headers, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  match_scope       = try(i8.value.match_scope, null)
                                  oversize_handling = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      excluded_headers = try(i9.value.excluded_headers, null)
                                      included_headers = try(i9.value.included_headers, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "ja3_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja3_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "ja4_fingerprint" {
                                for_each = [for v in flatten([try(i7.value.ja4_fingerprint, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "json_body" {
                                for_each = [for v in flatten([try(i7.value.json_body, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  invalid_fallback_behavior = try(i8.value.invalid_fallback_behavior, null)
                                  match_scope               = try(i8.value.match_scope, null)
                                  oversize_handling         = try(i8.value.oversize_handling, null)
                                  dynamic "match_pattern" {
                                    for_each = [for v in flatten([try(i8.value.match_pattern, [])]) : v if v != null]
                                    iterator = i9
                                    content {
                                      included_paths = try(i9.value.included_paths, null)
                                      dynamic "all" {
                                        for_each = [for v in flatten([try(i9.value.all, [])]) : v if v != null]
                                        iterator = i10
                                        content {
                                        }
                                      }
                                    }
                                  }
                                }
                              }
                              dynamic "method" {
                                for_each = [for v in flatten([try(i7.value.method, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "query_string" {
                                for_each = [for v in flatten([try(i7.value.query_string, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                              dynamic "single_header" {
                                for_each = [for v in flatten([try(i7.value.single_header, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "single_query_argument" {
                                for_each = [for v in flatten([try(i7.value.single_query_argument, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  name = try(i8.value.name, null)
                                }
                              }
                              dynamic "uri_fragment" {
                                for_each = [for v in flatten([try(i7.value.uri_fragment, [])]) : v if v != null]
                                iterator = i8
                                content {
                                  fallback_behavior = try(i8.value.fallback_behavior, null)
                                }
                              }
                              dynamic "uri_path" {
                                for_each = [for v in flatten([try(i7.value.uri_path, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                          dynamic "text_transformation" {
                            for_each = [for v in flatten([try(i6.value.text_transformation, [])]) : v if v != null]
                            iterator = i7
                            content {
                              priority = try(i7.value.priority, null)
                              type     = try(i7.value.type, null)
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
              dynamic "regex_match_statement" {
                for_each = [for v in flatten([try(i3.value.regex_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  regex_string = try(i4.value.regex_string, null)
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "regex_pattern_set_reference_statement" {
                for_each = [for v in flatten([try(i3.value.regex_pattern_set_reference_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  arn = try(i4.value.arn, local.regex_pattern_set_arns[i4.value.regex_pattern_set_key])
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "size_constraint_statement" {
                for_each = [for v in flatten([try(i3.value.size_constraint_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  comparison_operator = try(i4.value.comparison_operator, null)
                  size                = try(i4.value.size, null)
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "sqli_match_statement" {
                for_each = [for v in flatten([try(i3.value.sqli_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  sensitivity_level = try(i4.value.sensitivity_level, null)
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
              dynamic "xss_match_statement" {
                for_each = [for v in flatten([try(i3.value.xss_match_statement, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "field_to_match" {
                    for_each = [for v in flatten([try(i4.value.field_to_match, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "all_query_arguments" {
                        for_each = [for v in flatten([try(i5.value.all_query_arguments, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "body" {
                        for_each = [for v in flatten([try(i5.value.body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "cookies" {
                        for_each = [for v in flatten([try(i5.value.cookies, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_cookies = try(i7.value.excluded_cookies, null)
                              included_cookies = try(i7.value.included_cookies, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "header_order" {
                        for_each = [for v in flatten([try(i5.value.header_order, [])]) : v if v != null]
                        iterator = i6
                        content {
                          oversize_handling = try(i6.value.oversize_handling, null)
                        }
                      }
                      dynamic "headers" {
                        for_each = [for v in flatten([try(i5.value.headers, [])]) : v if v != null]
                        iterator = i6
                        content {
                          match_scope       = try(i6.value.match_scope, null)
                          oversize_handling = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              excluded_headers = try(i7.value.excluded_headers, null)
                              included_headers = try(i7.value.included_headers, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "ja3_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja3_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "ja4_fingerprint" {
                        for_each = [for v in flatten([try(i5.value.ja4_fingerprint, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "json_body" {
                        for_each = [for v in flatten([try(i5.value.json_body, [])]) : v if v != null]
                        iterator = i6
                        content {
                          invalid_fallback_behavior = try(i6.value.invalid_fallback_behavior, null)
                          match_scope               = try(i6.value.match_scope, null)
                          oversize_handling         = try(i6.value.oversize_handling, null)
                          dynamic "match_pattern" {
                            for_each = [for v in flatten([try(i6.value.match_pattern, [])]) : v if v != null]
                            iterator = i7
                            content {
                              included_paths = try(i7.value.included_paths, null)
                              dynamic "all" {
                                for_each = [for v in flatten([try(i7.value.all, [])]) : v if v != null]
                                iterator = i8
                                content {
                                }
                              }
                            }
                          }
                        }
                      }
                      dynamic "method" {
                        for_each = [for v in flatten([try(i5.value.method, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "query_string" {
                        for_each = [for v in flatten([try(i5.value.query_string, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                      dynamic "single_header" {
                        for_each = [for v in flatten([try(i5.value.single_header, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "single_query_argument" {
                        for_each = [for v in flatten([try(i5.value.single_query_argument, [])]) : v if v != null]
                        iterator = i6
                        content {
                          name = try(i6.value.name, null)
                        }
                      }
                      dynamic "uri_fragment" {
                        for_each = [for v in flatten([try(i5.value.uri_fragment, [])]) : v if v != null]
                        iterator = i6
                        content {
                          fallback_behavior = try(i6.value.fallback_behavior, null)
                        }
                      }
                      dynamic "uri_path" {
                        for_each = [for v in flatten([try(i5.value.uri_path, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                  dynamic "text_transformation" {
                    for_each = [for v in flatten([try(i4.value.text_transformation, [])]) : v if v != null]
                    iterator = i5
                    content {
                      priority = try(i5.value.priority, null)
                      type     = try(i5.value.type, null)
                    }
                  }
                }
              }
            }
          }
        }
      }
      dynamic "regex_match_statement" {
        for_each = [for v in flatten([try(i1.value.regex_match_statement, [])]) : v if v != null]
        iterator = i2
        content {
          regex_string = try(i2.value.regex_string, null)
          dynamic "field_to_match" {
            for_each = [for v in flatten([try(i2.value.field_to_match, [])]) : v if v != null]
            iterator = i3
            content {
              dynamic "all_query_arguments" {
                for_each = [for v in flatten([try(i3.value.all_query_arguments, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
              dynamic "body" {
                for_each = [for v in flatten([try(i3.value.body, [])]) : v if v != null]
                iterator = i4
                content {
                  oversize_handling = try(i4.value.oversize_handling, null)
                }
              }
              dynamic "cookies" {
                for_each = [for v in flatten([try(i3.value.cookies, [])]) : v if v != null]
                iterator = i4
                content {
                  match_scope       = try(i4.value.match_scope, null)
                  oversize_handling = try(i4.value.oversize_handling, null)
                  dynamic "match_pattern" {
                    for_each = [for v in flatten([try(i4.value.match_pattern, [])]) : v if v != null]
                    iterator = i5
                    content {
                      excluded_cookies = try(i5.value.excluded_cookies, null)
                      included_cookies = try(i5.value.included_cookies, null)
                      dynamic "all" {
                        for_each = [for v in flatten([try(i5.value.all, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                }
              }
              dynamic "header_order" {
                for_each = [for v in flatten([try(i3.value.header_order, [])]) : v if v != null]
                iterator = i4
                content {
                  oversize_handling = try(i4.value.oversize_handling, null)
                }
              }
              dynamic "headers" {
                for_each = [for v in flatten([try(i3.value.headers, [])]) : v if v != null]
                iterator = i4
                content {
                  match_scope       = try(i4.value.match_scope, null)
                  oversize_handling = try(i4.value.oversize_handling, null)
                  dynamic "match_pattern" {
                    for_each = [for v in flatten([try(i4.value.match_pattern, [])]) : v if v != null]
                    iterator = i5
                    content {
                      excluded_headers = try(i5.value.excluded_headers, null)
                      included_headers = try(i5.value.included_headers, null)
                      dynamic "all" {
                        for_each = [for v in flatten([try(i5.value.all, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                }
              }
              dynamic "ja3_fingerprint" {
                for_each = [for v in flatten([try(i3.value.ja3_fingerprint, [])]) : v if v != null]
                iterator = i4
                content {
                  fallback_behavior = try(i4.value.fallback_behavior, null)
                }
              }
              dynamic "ja4_fingerprint" {
                for_each = [for v in flatten([try(i3.value.ja4_fingerprint, [])]) : v if v != null]
                iterator = i4
                content {
                  fallback_behavior = try(i4.value.fallback_behavior, null)
                }
              }
              dynamic "json_body" {
                for_each = [for v in flatten([try(i3.value.json_body, [])]) : v if v != null]
                iterator = i4
                content {
                  invalid_fallback_behavior = try(i4.value.invalid_fallback_behavior, null)
                  match_scope               = try(i4.value.match_scope, null)
                  oversize_handling         = try(i4.value.oversize_handling, null)
                  dynamic "match_pattern" {
                    for_each = [for v in flatten([try(i4.value.match_pattern, [])]) : v if v != null]
                    iterator = i5
                    content {
                      included_paths = try(i5.value.included_paths, null)
                      dynamic "all" {
                        for_each = [for v in flatten([try(i5.value.all, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                }
              }
              dynamic "method" {
                for_each = [for v in flatten([try(i3.value.method, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
              dynamic "query_string" {
                for_each = [for v in flatten([try(i3.value.query_string, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
              dynamic "single_header" {
                for_each = [for v in flatten([try(i3.value.single_header, [])]) : v if v != null]
                iterator = i4
                content {
                  name = try(i4.value.name, null)
                }
              }
              dynamic "single_query_argument" {
                for_each = [for v in flatten([try(i3.value.single_query_argument, [])]) : v if v != null]
                iterator = i4
                content {
                  name = try(i4.value.name, null)
                }
              }
              dynamic "uri_fragment" {
                for_each = [for v in flatten([try(i3.value.uri_fragment, [])]) : v if v != null]
                iterator = i4
                content {
                  fallback_behavior = try(i4.value.fallback_behavior, null)
                }
              }
              dynamic "uri_path" {
                for_each = [for v in flatten([try(i3.value.uri_path, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
            }
          }
          dynamic "text_transformation" {
            for_each = [for v in flatten([try(i2.value.text_transformation, [])]) : v if v != null]
            iterator = i3
            content {
              priority = try(i3.value.priority, null)
              type     = try(i3.value.type, null)
            }
          }
        }
      }
      dynamic "regex_pattern_set_reference_statement" {
        for_each = [for v in flatten([try(i1.value.regex_pattern_set_reference_statement, [])]) : v if v != null]
        iterator = i2
        content {
          arn = try(i2.value.arn, local.regex_pattern_set_arns[i2.value.regex_pattern_set_key])
          dynamic "field_to_match" {
            for_each = [for v in flatten([try(i2.value.field_to_match, [])]) : v if v != null]
            iterator = i3
            content {
              dynamic "all_query_arguments" {
                for_each = [for v in flatten([try(i3.value.all_query_arguments, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
              dynamic "body" {
                for_each = [for v in flatten([try(i3.value.body, [])]) : v if v != null]
                iterator = i4
                content {
                  oversize_handling = try(i4.value.oversize_handling, null)
                }
              }
              dynamic "cookies" {
                for_each = [for v in flatten([try(i3.value.cookies, [])]) : v if v != null]
                iterator = i4
                content {
                  match_scope       = try(i4.value.match_scope, null)
                  oversize_handling = try(i4.value.oversize_handling, null)
                  dynamic "match_pattern" {
                    for_each = [for v in flatten([try(i4.value.match_pattern, [])]) : v if v != null]
                    iterator = i5
                    content {
                      excluded_cookies = try(i5.value.excluded_cookies, null)
                      included_cookies = try(i5.value.included_cookies, null)
                      dynamic "all" {
                        for_each = [for v in flatten([try(i5.value.all, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                }
              }
              dynamic "header_order" {
                for_each = [for v in flatten([try(i3.value.header_order, [])]) : v if v != null]
                iterator = i4
                content {
                  oversize_handling = try(i4.value.oversize_handling, null)
                }
              }
              dynamic "headers" {
                for_each = [for v in flatten([try(i3.value.headers, [])]) : v if v != null]
                iterator = i4
                content {
                  match_scope       = try(i4.value.match_scope, null)
                  oversize_handling = try(i4.value.oversize_handling, null)
                  dynamic "match_pattern" {
                    for_each = [for v in flatten([try(i4.value.match_pattern, [])]) : v if v != null]
                    iterator = i5
                    content {
                      excluded_headers = try(i5.value.excluded_headers, null)
                      included_headers = try(i5.value.included_headers, null)
                      dynamic "all" {
                        for_each = [for v in flatten([try(i5.value.all, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                }
              }
              dynamic "ja3_fingerprint" {
                for_each = [for v in flatten([try(i3.value.ja3_fingerprint, [])]) : v if v != null]
                iterator = i4
                content {
                  fallback_behavior = try(i4.value.fallback_behavior, null)
                }
              }
              dynamic "ja4_fingerprint" {
                for_each = [for v in flatten([try(i3.value.ja4_fingerprint, [])]) : v if v != null]
                iterator = i4
                content {
                  fallback_behavior = try(i4.value.fallback_behavior, null)
                }
              }
              dynamic "json_body" {
                for_each = [for v in flatten([try(i3.value.json_body, [])]) : v if v != null]
                iterator = i4
                content {
                  invalid_fallback_behavior = try(i4.value.invalid_fallback_behavior, null)
                  match_scope               = try(i4.value.match_scope, null)
                  oversize_handling         = try(i4.value.oversize_handling, null)
                  dynamic "match_pattern" {
                    for_each = [for v in flatten([try(i4.value.match_pattern, [])]) : v if v != null]
                    iterator = i5
                    content {
                      included_paths = try(i5.value.included_paths, null)
                      dynamic "all" {
                        for_each = [for v in flatten([try(i5.value.all, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                }
              }
              dynamic "method" {
                for_each = [for v in flatten([try(i3.value.method, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
              dynamic "query_string" {
                for_each = [for v in flatten([try(i3.value.query_string, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
              dynamic "single_header" {
                for_each = [for v in flatten([try(i3.value.single_header, [])]) : v if v != null]
                iterator = i4
                content {
                  name = try(i4.value.name, null)
                }
              }
              dynamic "single_query_argument" {
                for_each = [for v in flatten([try(i3.value.single_query_argument, [])]) : v if v != null]
                iterator = i4
                content {
                  name = try(i4.value.name, null)
                }
              }
              dynamic "uri_fragment" {
                for_each = [for v in flatten([try(i3.value.uri_fragment, [])]) : v if v != null]
                iterator = i4
                content {
                  fallback_behavior = try(i4.value.fallback_behavior, null)
                }
              }
              dynamic "uri_path" {
                for_each = [for v in flatten([try(i3.value.uri_path, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
            }
          }
          dynamic "text_transformation" {
            for_each = [for v in flatten([try(i2.value.text_transformation, [])]) : v if v != null]
            iterator = i3
            content {
              priority = try(i3.value.priority, null)
              type     = try(i3.value.type, null)
            }
          }
        }
      }
      dynamic "rule_group_reference_statement" {
        for_each = [for v in flatten([try(i1.value.rule_group_reference_statement, [])]) : v if v != null]
        iterator = i2
        content {
          arn = try(i2.value.arn, local.rule_group_arns[i2.value.rule_group_key])
          dynamic "excluded_rule" {
            for_each = [for v in flatten([try(i2.value.excluded_rule, [])]) : v if v != null]
            iterator = i3
            content {
              name = try(i3.value.name, null)
            }
          }
          dynamic "rule_action_override" {
            for_each = [for v in flatten([try(i2.value.rule_action_override, [])]) : v if v != null]
            iterator = i3
            content {
              name = try(i3.value.name, null)
              dynamic "action_to_use" {
                for_each = [for v in flatten([try(i3.value.action_to_use, [])]) : v if v != null]
                iterator = i4
                content {
                  dynamic "allow" {
                    for_each = [for v in flatten([try(i4.value.allow, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "custom_request_handling" {
                        for_each = [for v in flatten([try(i5.value.custom_request_handling, [])]) : v if v != null]
                        iterator = i6
                        content {
                          dynamic "insert_header" {
                            for_each = [for v in flatten([try(i6.value.insert_header, [])]) : v if v != null]
                            iterator = i7
                            content {
                              name  = try(i7.value.name, null)
                              value = try(i7.value.value, null)
                            }
                          }
                        }
                      }
                    }
                  }
                  dynamic "block" {
                    for_each = [for v in flatten([try(i4.value.block, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "custom_response" {
                        for_each = [for v in flatten([try(i5.value.custom_response, [])]) : v if v != null]
                        iterator = i6
                        content {
                          custom_response_body_key = try(i6.value.custom_response_body_key, null)
                          response_code            = try(i6.value.response_code, null)
                          dynamic "response_header" {
                            for_each = [for v in flatten([try(i6.value.response_header, [])]) : v if v != null]
                            iterator = i7
                            content {
                              name  = try(i7.value.name, null)
                              value = try(i7.value.value, null)
                            }
                          }
                        }
                      }
                    }
                  }
                  dynamic "captcha" {
                    for_each = [for v in flatten([try(i4.value.captcha, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "custom_request_handling" {
                        for_each = [for v in flatten([try(i5.value.custom_request_handling, [])]) : v if v != null]
                        iterator = i6
                        content {
                          dynamic "insert_header" {
                            for_each = [for v in flatten([try(i6.value.insert_header, [])]) : v if v != null]
                            iterator = i7
                            content {
                              name  = try(i7.value.name, null)
                              value = try(i7.value.value, null)
                            }
                          }
                        }
                      }
                    }
                  }
                  dynamic "challenge" {
                    for_each = [for v in flatten([try(i4.value.challenge, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "custom_request_handling" {
                        for_each = [for v in flatten([try(i5.value.custom_request_handling, [])]) : v if v != null]
                        iterator = i6
                        content {
                          dynamic "insert_header" {
                            for_each = [for v in flatten([try(i6.value.insert_header, [])]) : v if v != null]
                            iterator = i7
                            content {
                              name  = try(i7.value.name, null)
                              value = try(i7.value.value, null)
                            }
                          }
                        }
                      }
                    }
                  }
                  dynamic "count" {
                    for_each = [for v in flatten([try(i4.value.count, [])]) : v if v != null]
                    iterator = i5
                    content {
                      dynamic "custom_request_handling" {
                        for_each = [for v in flatten([try(i5.value.custom_request_handling, [])]) : v if v != null]
                        iterator = i6
                        content {
                          dynamic "insert_header" {
                            for_each = [for v in flatten([try(i6.value.insert_header, [])]) : v if v != null]
                            iterator = i7
                            content {
                              name  = try(i7.value.name, null)
                              value = try(i7.value.value, null)
                            }
                          }
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
      dynamic "size_constraint_statement" {
        for_each = [for v in flatten([try(i1.value.size_constraint_statement, [])]) : v if v != null]
        iterator = i2
        content {
          comparison_operator = try(i2.value.comparison_operator, null)
          size                = try(i2.value.size, null)
          dynamic "field_to_match" {
            for_each = [for v in flatten([try(i2.value.field_to_match, [])]) : v if v != null]
            iterator = i3
            content {
              dynamic "all_query_arguments" {
                for_each = [for v in flatten([try(i3.value.all_query_arguments, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
              dynamic "body" {
                for_each = [for v in flatten([try(i3.value.body, [])]) : v if v != null]
                iterator = i4
                content {
                  oversize_handling = try(i4.value.oversize_handling, null)
                }
              }
              dynamic "cookies" {
                for_each = [for v in flatten([try(i3.value.cookies, [])]) : v if v != null]
                iterator = i4
                content {
                  match_scope       = try(i4.value.match_scope, null)
                  oversize_handling = try(i4.value.oversize_handling, null)
                  dynamic "match_pattern" {
                    for_each = [for v in flatten([try(i4.value.match_pattern, [])]) : v if v != null]
                    iterator = i5
                    content {
                      excluded_cookies = try(i5.value.excluded_cookies, null)
                      included_cookies = try(i5.value.included_cookies, null)
                      dynamic "all" {
                        for_each = [for v in flatten([try(i5.value.all, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                }
              }
              dynamic "header_order" {
                for_each = [for v in flatten([try(i3.value.header_order, [])]) : v if v != null]
                iterator = i4
                content {
                  oversize_handling = try(i4.value.oversize_handling, null)
                }
              }
              dynamic "headers" {
                for_each = [for v in flatten([try(i3.value.headers, [])]) : v if v != null]
                iterator = i4
                content {
                  match_scope       = try(i4.value.match_scope, null)
                  oversize_handling = try(i4.value.oversize_handling, null)
                  dynamic "match_pattern" {
                    for_each = [for v in flatten([try(i4.value.match_pattern, [])]) : v if v != null]
                    iterator = i5
                    content {
                      excluded_headers = try(i5.value.excluded_headers, null)
                      included_headers = try(i5.value.included_headers, null)
                      dynamic "all" {
                        for_each = [for v in flatten([try(i5.value.all, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                }
              }
              dynamic "ja3_fingerprint" {
                for_each = [for v in flatten([try(i3.value.ja3_fingerprint, [])]) : v if v != null]
                iterator = i4
                content {
                  fallback_behavior = try(i4.value.fallback_behavior, null)
                }
              }
              dynamic "ja4_fingerprint" {
                for_each = [for v in flatten([try(i3.value.ja4_fingerprint, [])]) : v if v != null]
                iterator = i4
                content {
                  fallback_behavior = try(i4.value.fallback_behavior, null)
                }
              }
              dynamic "json_body" {
                for_each = [for v in flatten([try(i3.value.json_body, [])]) : v if v != null]
                iterator = i4
                content {
                  invalid_fallback_behavior = try(i4.value.invalid_fallback_behavior, null)
                  match_scope               = try(i4.value.match_scope, null)
                  oversize_handling         = try(i4.value.oversize_handling, null)
                  dynamic "match_pattern" {
                    for_each = [for v in flatten([try(i4.value.match_pattern, [])]) : v if v != null]
                    iterator = i5
                    content {
                      included_paths = try(i5.value.included_paths, null)
                      dynamic "all" {
                        for_each = [for v in flatten([try(i5.value.all, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                }
              }
              dynamic "method" {
                for_each = [for v in flatten([try(i3.value.method, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
              dynamic "query_string" {
                for_each = [for v in flatten([try(i3.value.query_string, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
              dynamic "single_header" {
                for_each = [for v in flatten([try(i3.value.single_header, [])]) : v if v != null]
                iterator = i4
                content {
                  name = try(i4.value.name, null)
                }
              }
              dynamic "single_query_argument" {
                for_each = [for v in flatten([try(i3.value.single_query_argument, [])]) : v if v != null]
                iterator = i4
                content {
                  name = try(i4.value.name, null)
                }
              }
              dynamic "uri_fragment" {
                for_each = [for v in flatten([try(i3.value.uri_fragment, [])]) : v if v != null]
                iterator = i4
                content {
                  fallback_behavior = try(i4.value.fallback_behavior, null)
                }
              }
              dynamic "uri_path" {
                for_each = [for v in flatten([try(i3.value.uri_path, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
            }
          }
          dynamic "text_transformation" {
            for_each = [for v in flatten([try(i2.value.text_transformation, [])]) : v if v != null]
            iterator = i3
            content {
              priority = try(i3.value.priority, null)
              type     = try(i3.value.type, null)
            }
          }
        }
      }
      dynamic "sqli_match_statement" {
        for_each = [for v in flatten([try(i1.value.sqli_match_statement, [])]) : v if v != null]
        iterator = i2
        content {
          sensitivity_level = try(i2.value.sensitivity_level, null)
          dynamic "field_to_match" {
            for_each = [for v in flatten([try(i2.value.field_to_match, [])]) : v if v != null]
            iterator = i3
            content {
              dynamic "all_query_arguments" {
                for_each = [for v in flatten([try(i3.value.all_query_arguments, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
              dynamic "body" {
                for_each = [for v in flatten([try(i3.value.body, [])]) : v if v != null]
                iterator = i4
                content {
                  oversize_handling = try(i4.value.oversize_handling, null)
                }
              }
              dynamic "cookies" {
                for_each = [for v in flatten([try(i3.value.cookies, [])]) : v if v != null]
                iterator = i4
                content {
                  match_scope       = try(i4.value.match_scope, null)
                  oversize_handling = try(i4.value.oversize_handling, null)
                  dynamic "match_pattern" {
                    for_each = [for v in flatten([try(i4.value.match_pattern, [])]) : v if v != null]
                    iterator = i5
                    content {
                      excluded_cookies = try(i5.value.excluded_cookies, null)
                      included_cookies = try(i5.value.included_cookies, null)
                      dynamic "all" {
                        for_each = [for v in flatten([try(i5.value.all, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                }
              }
              dynamic "header_order" {
                for_each = [for v in flatten([try(i3.value.header_order, [])]) : v if v != null]
                iterator = i4
                content {
                  oversize_handling = try(i4.value.oversize_handling, null)
                }
              }
              dynamic "headers" {
                for_each = [for v in flatten([try(i3.value.headers, [])]) : v if v != null]
                iterator = i4
                content {
                  match_scope       = try(i4.value.match_scope, null)
                  oversize_handling = try(i4.value.oversize_handling, null)
                  dynamic "match_pattern" {
                    for_each = [for v in flatten([try(i4.value.match_pattern, [])]) : v if v != null]
                    iterator = i5
                    content {
                      excluded_headers = try(i5.value.excluded_headers, null)
                      included_headers = try(i5.value.included_headers, null)
                      dynamic "all" {
                        for_each = [for v in flatten([try(i5.value.all, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                }
              }
              dynamic "ja3_fingerprint" {
                for_each = [for v in flatten([try(i3.value.ja3_fingerprint, [])]) : v if v != null]
                iterator = i4
                content {
                  fallback_behavior = try(i4.value.fallback_behavior, null)
                }
              }
              dynamic "ja4_fingerprint" {
                for_each = [for v in flatten([try(i3.value.ja4_fingerprint, [])]) : v if v != null]
                iterator = i4
                content {
                  fallback_behavior = try(i4.value.fallback_behavior, null)
                }
              }
              dynamic "json_body" {
                for_each = [for v in flatten([try(i3.value.json_body, [])]) : v if v != null]
                iterator = i4
                content {
                  invalid_fallback_behavior = try(i4.value.invalid_fallback_behavior, null)
                  match_scope               = try(i4.value.match_scope, null)
                  oversize_handling         = try(i4.value.oversize_handling, null)
                  dynamic "match_pattern" {
                    for_each = [for v in flatten([try(i4.value.match_pattern, [])]) : v if v != null]
                    iterator = i5
                    content {
                      included_paths = try(i5.value.included_paths, null)
                      dynamic "all" {
                        for_each = [for v in flatten([try(i5.value.all, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                }
              }
              dynamic "method" {
                for_each = [for v in flatten([try(i3.value.method, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
              dynamic "query_string" {
                for_each = [for v in flatten([try(i3.value.query_string, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
              dynamic "single_header" {
                for_each = [for v in flatten([try(i3.value.single_header, [])]) : v if v != null]
                iterator = i4
                content {
                  name = try(i4.value.name, null)
                }
              }
              dynamic "single_query_argument" {
                for_each = [for v in flatten([try(i3.value.single_query_argument, [])]) : v if v != null]
                iterator = i4
                content {
                  name = try(i4.value.name, null)
                }
              }
              dynamic "uri_fragment" {
                for_each = [for v in flatten([try(i3.value.uri_fragment, [])]) : v if v != null]
                iterator = i4
                content {
                  fallback_behavior = try(i4.value.fallback_behavior, null)
                }
              }
              dynamic "uri_path" {
                for_each = [for v in flatten([try(i3.value.uri_path, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
            }
          }
          dynamic "text_transformation" {
            for_each = [for v in flatten([try(i2.value.text_transformation, [])]) : v if v != null]
            iterator = i3
            content {
              priority = try(i3.value.priority, null)
              type     = try(i3.value.type, null)
            }
          }
        }
      }
      dynamic "xss_match_statement" {
        for_each = [for v in flatten([try(i1.value.xss_match_statement, [])]) : v if v != null]
        iterator = i2
        content {
          dynamic "field_to_match" {
            for_each = [for v in flatten([try(i2.value.field_to_match, [])]) : v if v != null]
            iterator = i3
            content {
              dynamic "all_query_arguments" {
                for_each = [for v in flatten([try(i3.value.all_query_arguments, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
              dynamic "body" {
                for_each = [for v in flatten([try(i3.value.body, [])]) : v if v != null]
                iterator = i4
                content {
                  oversize_handling = try(i4.value.oversize_handling, null)
                }
              }
              dynamic "cookies" {
                for_each = [for v in flatten([try(i3.value.cookies, [])]) : v if v != null]
                iterator = i4
                content {
                  match_scope       = try(i4.value.match_scope, null)
                  oversize_handling = try(i4.value.oversize_handling, null)
                  dynamic "match_pattern" {
                    for_each = [for v in flatten([try(i4.value.match_pattern, [])]) : v if v != null]
                    iterator = i5
                    content {
                      excluded_cookies = try(i5.value.excluded_cookies, null)
                      included_cookies = try(i5.value.included_cookies, null)
                      dynamic "all" {
                        for_each = [for v in flatten([try(i5.value.all, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                }
              }
              dynamic "header_order" {
                for_each = [for v in flatten([try(i3.value.header_order, [])]) : v if v != null]
                iterator = i4
                content {
                  oversize_handling = try(i4.value.oversize_handling, null)
                }
              }
              dynamic "headers" {
                for_each = [for v in flatten([try(i3.value.headers, [])]) : v if v != null]
                iterator = i4
                content {
                  match_scope       = try(i4.value.match_scope, null)
                  oversize_handling = try(i4.value.oversize_handling, null)
                  dynamic "match_pattern" {
                    for_each = [for v in flatten([try(i4.value.match_pattern, [])]) : v if v != null]
                    iterator = i5
                    content {
                      excluded_headers = try(i5.value.excluded_headers, null)
                      included_headers = try(i5.value.included_headers, null)
                      dynamic "all" {
                        for_each = [for v in flatten([try(i5.value.all, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                }
              }
              dynamic "ja3_fingerprint" {
                for_each = [for v in flatten([try(i3.value.ja3_fingerprint, [])]) : v if v != null]
                iterator = i4
                content {
                  fallback_behavior = try(i4.value.fallback_behavior, null)
                }
              }
              dynamic "ja4_fingerprint" {
                for_each = [for v in flatten([try(i3.value.ja4_fingerprint, [])]) : v if v != null]
                iterator = i4
                content {
                  fallback_behavior = try(i4.value.fallback_behavior, null)
                }
              }
              dynamic "json_body" {
                for_each = [for v in flatten([try(i3.value.json_body, [])]) : v if v != null]
                iterator = i4
                content {
                  invalid_fallback_behavior = try(i4.value.invalid_fallback_behavior, null)
                  match_scope               = try(i4.value.match_scope, null)
                  oversize_handling         = try(i4.value.oversize_handling, null)
                  dynamic "match_pattern" {
                    for_each = [for v in flatten([try(i4.value.match_pattern, [])]) : v if v != null]
                    iterator = i5
                    content {
                      included_paths = try(i5.value.included_paths, null)
                      dynamic "all" {
                        for_each = [for v in flatten([try(i5.value.all, [])]) : v if v != null]
                        iterator = i6
                        content {
                        }
                      }
                    }
                  }
                }
              }
              dynamic "method" {
                for_each = [for v in flatten([try(i3.value.method, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
              dynamic "query_string" {
                for_each = [for v in flatten([try(i3.value.query_string, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
              dynamic "single_header" {
                for_each = [for v in flatten([try(i3.value.single_header, [])]) : v if v != null]
                iterator = i4
                content {
                  name = try(i4.value.name, null)
                }
              }
              dynamic "single_query_argument" {
                for_each = [for v in flatten([try(i3.value.single_query_argument, [])]) : v if v != null]
                iterator = i4
                content {
                  name = try(i4.value.name, null)
                }
              }
              dynamic "uri_fragment" {
                for_each = [for v in flatten([try(i3.value.uri_fragment, [])]) : v if v != null]
                iterator = i4
                content {
                  fallback_behavior = try(i4.value.fallback_behavior, null)
                }
              }
              dynamic "uri_path" {
                for_each = [for v in flatten([try(i3.value.uri_path, [])]) : v if v != null]
                iterator = i4
                content {
                }
              }
            }
          }
          dynamic "text_transformation" {
            for_each = [for v in flatten([try(i2.value.text_transformation, [])]) : v if v != null]
            iterator = i3
            content {
              priority = try(i3.value.priority, null)
              type     = try(i3.value.type, null)
            }
          }
        }
      }
    }
  }
  dynamic "visibility_config" {
    for_each = [for v in flatten([try(each.value.visibility_config, [])]) : v if v != null]
    iterator = i1
    content {
      cloudwatch_metrics_enabled = try(i1.value.cloudwatch_metrics_enabled, null)
      metric_name                = try(i1.value.metric_name, null)
      sampled_requests_enabled   = try(i1.value.sampled_requests_enabled, null)
    }
  }
  # END GENERATED: blocks

  dynamic "timeouts" {
    for_each = try(each.value.timeouts, null) != null ? { enabled = each.value.timeouts } : {}

    content {
      create = try(timeouts.value.create, null)
      update = try(timeouts.value.update, null)
      delete = try(timeouts.value.delete, null)
    }
  }
}
