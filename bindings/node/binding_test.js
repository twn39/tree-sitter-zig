const assert = require("node:assert");
const { test } = require("node:test");

const Parser = require("tree-sitter");
const Zig = require(".");

test("can load grammar and parse modern Zig", () => {
  const parser = new Parser();
  assert.doesNotThrow(() => parser.setLanguage(Zig));
  assert.ok(Array.isArray(Zig.nodeTypeInfo));

  const source = `
pub const Empty = struct {};

pub const State = struct {
    err: error{OutOfMemory},
    async: bool,

    pub fn ptr(self: *const State) *if (true) u32 else u64 {
        _ = self;
        asm volatile ("nop" ::: .{ .memory = true });
        unreachable;
    }
};
`;
  const tree = parser.parse(source);
  assert.strictEqual(tree.rootNode.hasError, false);
});
