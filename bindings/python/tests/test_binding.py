from unittest import TestCase

import tree_sitter
import codegraph_tree_sitter_zig


class TestLanguage(TestCase):
    def test_can_load_and_parse_modern_zig(self):
        lang = tree_sitter.Language(codegraph_tree_sitter_zig.language())
        parser = tree_sitter.Parser(lang)

        code = b"""
const Empty = struct {};
const Failure = union(enum) { fail: error{OutOfMemory} };
const T = *if (cond) u32 else u64;
const Io = struct {
    async: u32,
    pub fn fence() void {
        asm volatile ("nop" ::: .{ .memory = true });
    }
};
"""
        tree = parser.parse(code)
        self.assertFalse(tree.root_node.has_error)

    def test_bundled_queries(self):
        self.assertIn("@function", codegraph_tree_sitter_zig.HIGHLIGHTS_QUERY)
        self.assertIn("@definition.function", codegraph_tree_sitter_zig.TAGS_QUERY)
        self.assertIn("@local.scope", codegraph_tree_sitter_zig.LOCALS_QUERY)
        self.assertIn("@injection.content", codegraph_tree_sitter_zig.INJECTIONS_QUERY)
