# tree-sitter-zig

[![CI][ci]](https://github.com/tree-sitter-grammars/tree-sitter-zig/actions/workflows/ci.yml)
[![discord][discord]](https://discord.gg/w7nTvsVJhm)
[![matrix][matrix]](https://matrix.to/#/#tree-sitter-chat:matrix.org)
[![crates][crates]](https://crates.io/crates/tree-sitter-zig)
[![npm][npm]](https://www.npmjs.com/package/@tree-sitter-grammars/tree-sitter-zig)

Zig grammar for [tree-sitter](https://github.com/tree-sitter/tree-sitter).

## Usage

### Rust

```rust
let code = "pub fn add(a: i32, b: i32) i32 { return a + b; }\n";
let mut parser = tree_sitter::Parser::new();
parser
    .set_language(&tree_sitter_zig::LANGUAGE.into())
    .expect("Error loading Zig parser");
let tree = parser.parse(code, None).unwrap();
assert!(!tree.root_node().has_error());
```

### Node.js

```js
const Parser = require("tree-sitter");
const Zig = require("@tree-sitter-grammars/tree-sitter-zig");

const parser = new Parser();
parser.setLanguage(Zig);
const tree = parser.parse("pub fn add(a: i32, b: i32) i32 { return a + b; }\n");
```

### Zig

```sh
zig build
zig build test
```

## Development

```sh
npm ci --legacy-peer-deps
npx tree-sitter generate
npx tree-sitter test
npm run lint
cargo test
```

## References

- [Zig Grammar](https://github.com/ziglang/zig-spec/blob/master/grammar/grammar.y)

[ci]: https://img.shields.io/github/actions/workflow/status/tree-sitter-grammars/tree-sitter-zig/ci.yml?logo=github&label=CI
[discord]: https://img.shields.io/discord/1063097320771698699?logo=discord&label=discord
[matrix]: https://img.shields.io/matrix/tree-sitter-chat%3Amatrix.org?logo=matrix&label=matrix
[npm]: https://img.shields.io/npm/v/@tree-sitter-grammars/tree-sitter-zig?logo=npm
[crates]: https://img.shields.io/crates/v/tree-sitter-zig?logo=rust
