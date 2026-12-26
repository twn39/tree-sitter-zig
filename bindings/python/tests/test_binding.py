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
        lang = tree_sitter.Language(codegraph_tree_sitter_zig.language())
        queries = [
            ("highlights", codegraph_tree_sitter_zig.HIGHLIGHTS_QUERY, "@function"),
            ("tags", codegraph_tree_sitter_zig.TAGS_QUERY, "@definition.function"),
            ("locals", codegraph_tree_sitter_zig.LOCALS_QUERY, "@local.scope"),
            ("injections", codegraph_tree_sitter_zig.INJECTIONS_QUERY, "@injection.content"),
        ]
        for name, source, expected_capture in queries:
            with self.subTest(query=name):
                self.assertIn(expected_capture, source)
                tree_sitter.Query(lang, source)
