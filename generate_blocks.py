#!/usr/bin/env python3
"""Writes the nested blocks of the module's resources from the aws provider schema, so none is typed by hand.

Each resource file holds a `# BEGIN GENERATED: blocks` / `# END GENERATED: blocks` region; this script rewrites it:

    tofu -chdir=<dir with the pinned provider> providers schema -json > schema.json
    python3 -B generate_blocks.py schema.json && tofu fmt

Input shape of every generated block: the provider block name is the key; a block that occurs once is an object (`{}` for a
block with no argument), a block that repeats is a list of objects, and an object is accepted wherever a list is. A key the
provider does not know is ignored. HCL cannot recurse, so the `statement` tree of aws_wafv2_web_acl_rule is expanded to a fixed
depth (STATEMENT_LEVELS; SCOPE_DOWN_LEVELS for a scope-down statement). Rules deeper than that go through `rule_json` of a web ACL
or `rules_json` of a rule group, which take the AWS rule JSON at any depth.
"""
import json
import sys
from pathlib import Path

STATEMENT_LEVELS = 2  # the statement is level 1, the children of an and/or/not are level 2
SCOPE_DOWN_LEVELS = 2  # a scope-down statement is level 1, the children of its and/or/not are level 2
LOGICAL = ("and_statement", "or_statement", "not_statement")
TOP_ONLY = ("rate_based_statement", "managed_rule_group_statement", "rule_group_reference_statement")
# statement type: (key naming a resource of this module, lookup of its ARNs)
ARN_KEYS = {
    "ip_set_reference_statement": ("ip_set_key", "local.ip_set_arns"),
    "regex_pattern_set_reference_statement": ("regex_pattern_set_key", "local.regex_pattern_set_arns"),
    "rule_group_reference_statement": ("rule_group_key", "local.rule_group_arns"),
}
# file: (resource, blocks not generated, whether the resource has a rule statement tree)
FILES = {
    "rule_groups.tf": ("aws_wafv2_rule_group", {"rule"}, False),
    "web_acls.tf": ("aws_wafv2_web_acl", {"rule"}, False),
    "web_acl_rules.tf": ("aws_wafv2_web_acl_rule", set(), True),
    "web_acl_rule_group_associations.tf": ("aws_wafv2_web_acl_rule_group_association", set(), False),
    "logging.tf": ("aws_wafv2_web_acl_logging_configuration", set(), False),
}


class Gen:
    def __init__(self, statement_types):
        self.types = statement_types
        self.lines = []

    def out(self, indent, text):
        self.lines.append("  " * indent + text)

    def attributes(self, name, block, it, indent):
        for attr, spec in sorted(block.get("attributes", {}).items()):
            if not (spec.get("required") or spec.get("optional")) or spec.get("deprecated"):
                continue
            ref = f"try({it}.value.{attr}, null)"
            if attr == "arn" and name in ARN_KEYS:
                key, lookup = ARN_KEYS[name]
                ref = f"try({it}.value.arn, {lookup}[{it}.value.{key}])"
            self.out(indent, f"{attr} = {ref}")

    def dynamic(self, name, parent, depth, indent, content):
        it = f"i{depth}"
        self.out(indent, f'dynamic "{name}" {{')
        self.out(indent + 1, f"for_each = [for v in flatten([try({parent}.{name}, [])]) : v if v != null]")
        self.out(indent + 1, f"iterator = {it}")
        self.out(indent + 1, "content {")
        content(it, indent + 2)
        self.out(indent + 1, "}")
        self.out(indent, "}")

    def block(self, name, bt, parent, depth, indent, level, max_level):
        def content(it, ind):
            self.attributes(name, bt["block"], it, ind)
            self.children(name, bt["block"], it, depth, ind, level, max_level)

        self.dynamic(name, parent, depth, indent, content)

    def children(self, name, block, it, depth, indent, level, max_level):
        for child, bt in sorted(block.get("block_types", {}).items()):
            if child == "timeouts":
                continue
            if child == "statement" and name in LOGICAL:
                self.statements(child, f"{it}.value", depth + 1, indent, level + 1, max_level, False)
            elif child == "scope_down_statement":
                self.statements(child, f"{it}.value", depth + 1, indent, 1, SCOPE_DOWN_LEVELS, False)
            else:
                self.block(child, bt, f"{it}.value", depth + 1, indent, level, max_level)

    def statements(self, name, parent, depth, indent, level, max_level, top):
        def content(it, ind):
            for t, bt in sorted(self.types.items()):
                if (t in TOP_ONLY and not top) or (t in LOGICAL and level >= max_level):
                    continue
                self.block(t, bt, f"{it}.value", depth + 1, ind, level, max_level)

        self.dynamic(name, parent, depth, indent, content)

    def resource(self, block, skip, has_statement):
        for child, bt in sorted(block.get("block_types", {}).items()):
            if child == "timeouts" or child in skip:
                continue
            if child == "statement" and has_statement:
                self.statements(child, "each.value", 1, 1, 1, STATEMENT_LEVELS, True)
            else:
                self.block(child, bt, "each.value", 1, 1, 1, STATEMENT_LEVELS)


def splice(file, lines):
    text = file.read_text()
    begin = "  # BEGIN GENERATED: blocks\n"
    end = "  # END GENERATED: blocks\n"
    head, rest = text.split(begin)
    _, tail = rest.split(end)
    file.write_text(head + begin + "\n".join(lines) + "\n" + end + tail)


def main():
    data = json.loads(Path(sys.argv[1]).read_text())
    resources = next(iter(data["provider_schemas"].values()))["resource_schemas"]
    root = Path(__file__).resolve().parent
    statement_types = resources["aws_wafv2_web_acl_rule"]["block"]["block_types"]["statement"]["block"]["block_types"]
    for fname, (resource, skip, has_statement) in FILES.items():
        gen = Gen(statement_types)
        gen.resource(resources[resource]["block"], skip, has_statement)
        splice(root / fname, gen.lines)
        print(fname, len(gen.lines), "lines")


if __name__ == "__main__":
    main()
