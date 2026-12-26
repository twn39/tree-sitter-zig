const assert = require("node:assert");
const { test } = require("node:test");

const Parser = require("tree-sitter");
const Zig = require(".");

test("can load grammar", () => {
  const parser = new Parser();
  assert.doesNotThrow(() => parser.setLanguage(Zig));
  assert.ok(Array.isArray(Zig.nodeTypeInfo));

  const tree = parser.parse("pub fn add(a: i32, b: i32) i32 { return a + b; }\n");
  assert.strictEqual(tree.rootNode.hasError, false);
});
