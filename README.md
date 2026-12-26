# codegraph-tree-sitter-zig

[![CI][ci]](https://github.com/twn39/tree-sitter-zig/actions/workflows/ci.yml)
[![pypi][pypi]](https://pypi.org/project/codegraph-tree-sitter-zig)
[![crates][crates]](https://crates.io/crates/codegraph-tree-sitter-zig)
[![npm][npm]](https://www.npmjs.com/package/codegraph-tree-sitter-zig)

Zig grammar for [tree-sitter](https://github.com/tree-sitter/tree-sitter) maintained for [codegraph-gen](https://github.com/twn39/codegraph-gen), with Zig 0.15–0.17 syntax support (empty containers, typed `asm` clobbers, error-set container fields, conditional prefix types, and contextual `async`/`await` identifiers).

Forked from [tree-sitter-grammars/tree-sitter-zig](https://github.com/tree-sitter-grammars/tree-sitter-zig).

## Usage

### Python

```python
import tree_sitter
import codegraph_tree_sitter_zig

language = tree_sitter.Language(codegraph_tree_sitter_zig.language())
parser = tree_sitter.Parser(language)
tree = parser.parse(b"pub fn add(a: i32, b: i32) i32 { return a + b; }\n")
assert not tree.root_node.has_error
```

### Rust

```rust
let code = "pub fn add(a: i32, b: i32) i32 { return a + b; }\n";
let mut parser = tree_sitter::Parser::new();
parser
    .set_language(&codegraph_tree_sitter_zig::LANGUAGE.into())
    .expect("Error loading Zig parser");
let tree = parser.parse(code, None).unwrap();
assert!(!tree.root_node().has_error());
```

### Node.js

```js
const Parser = require("tree-sitter");
const Zig = require("codegraph-tree-sitter-zig");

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
python -m unittest discover -s bindings/python/tests
```

## References

- [Zig Grammar](https://github.com/ziglang/zig-spec/blob/master/grammar/grammar.y)
- [Upstream tree-sitter-zig](https://github.com/tree-sitter-grammars/tree-sitter-zig)

[ci]: https://img.shields.io/github/actions/workflow/status/twn39/tree-sitter-zig/ci.yml?logo=github&label=CI
[pypi]: https://img.shields.io/pypi/v/codegraph-tree-sitter-zig?logo=pypi&logoColor=ffd242
[npm]: https://img.shields.io/npm/v/codegraph-tree-sitter-zig?logo=npm
[crates]: https://img.shields.io/crates/v/codegraph-tree-sitter-zig?logo=rust
