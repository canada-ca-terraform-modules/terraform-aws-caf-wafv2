## Associations of a web ACL with a protected resource (aws_wafv2_web_acl_association), for the resources a central policy service does not
## cover (for example a user pool). The resource is an ARN; the web ACL is a key of web_acls or an existing ARN.
locals {
  web-acl-associations = {
    for k, a in try(var.wafv2.web_acl_associations, {}) : k => merge(a, {
      resolved_web_acl_arn = try(a.web_acl_arn, try(local.web_acl_arns[a.web_acl_key], null))
    })
  }
}

resource "aws_wafv2_web_acl_association" "this" {
  for_each = local.web-acl-associations

  resource_arn = each.value.resource_arn
  web_acl_arn  = each.value.resolved_web_acl_arn
  region       = try(each.value.region, null)

  lifecycle {
    precondition {
      condition     = each.value.resolved_web_acl_arn != null
      error_message = "web_acl_associations '${each.key}' names the web ACL key '${try(each.value.web_acl_key, "")}', which is not a key of web_acls."
    }
  }

  dynamic "timeouts" {
    for_each = try(each.value.timeouts, null) != null ? { enabled = each.value.timeouts } : {}

    content {
      create = try(timeouts.value.create, null)
    }
  }
}
