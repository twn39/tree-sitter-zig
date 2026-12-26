# codegraph-tree-sitter-zig

[![PyPI][pypi]](https://pypi.org/project/codegraph-tree-sitter-zig)
[![Crates.io][crates]](https://crates.io/crates/codegraph-tree-sitter-zig)
[![npm][npm]](https://www.npmjs.com/package/codegraph-tree-sitter-zig)
[![License: MIT][license]](LICENSE)

[Tree-sitter](https://tree-sitter.github.io/tree-sitter/) grammar for [Zig](https://ziglang.org/) (ABI 15), maintained for [codegraph-gen](https://github.com/twn39/codegraph-gen) with full Zig 0.15–0.17 syntax support and first-class Python, Rust, Node.js, and Zig bindings.

Forked from [tree-sitter-grammars/tree-sitter-zig](https://github.com/tree-sitter-grammars/tree-sitter-zig).

## Highlights

- **Zig 0.15–0.17 Grammar Support**: Parses empty containers (`struct {}`, `enum {}`, `union {}`, `opaque {}`), typed struct-literal inline assembly clobbers (`asm volatile ("nop" ::: .{ .memory = true })`), error-set container fields (`error{OutOfMemory}`), conditional/comptime prefix types (`*if (cond) u32 else u64`), and contextual `async`/`await` identifiers — verified against all 703 files in Zig 0.17.1 `std` and `compiler_rt` with zero parse errors.
- **Standardized Queries**: Portable `#match?` predicates in `highlights.scm` (no Neovim-only `#lua-match?`), standardized `@local.*` captures in `locals.scm`, inline assembly injection in `injections.scm`, and symbol navigation queries in `tags.scm`.
- **First-Class Python Binding**: `cp310-abi3` C extension (`Py_LIMITED_API`), free-threaded Python support (`Py_MOD_GIL_NOT_USED`), PEP 561 type stubs (`__init__.pyi`, `py.typed`), and bundled `.scm` query constants.

## Installation & Usage

### Python

Requires Python `>=3.10` and `tree-sitter>=0.23.0`.

```sh
pip install codegraph-tree-sitter-zig tree-sitter
# or with uv
uv add codegraph-tree-sitter-zig tree-sitter
```

```python
import tree_sitter
import codegraph_tree_sitter_zig

language = tree_sitter.Language(codegraph_tree_sitter_zig.language())
parser = tree_sitter.Parser(language)

source = b"""
pub const Point = struct {
    x: f32,
    y: f32,

    pub fn add(a: i32, b: i32) i32 {
        return a + b;
    }
};
"""

tree = parser.parse(source)
assert not tree.root_node.has_error

# Bundled Tree-sitter queries
highlights = tree_sitter.Query(language, codegraph_tree_sitter_zig.HIGHLIGHTS_QUERY)
tags = tree_sitter.Query(language, codegraph_tree_sitter_zig.TAGS_QUERY)
```

Available query constants: `HIGHLIGHTS_QUERY`, `INJECTIONS_QUERY`, `LOCALS_QUERY`, `TAGS_QUERY`.

### Rust

```sh
cargo add codegraph-tree-sitter-zig tree-sitter
```

```rust
let code = "pub fn add(a: i32, b: i32) i32 { return a + b; }\n";
let mut parser = tree_sitter::Parser::new();
let language: tree_sitter::Language = codegraph_tree_sitter_zig::LANGUAGE.into();
parser
    .set_language(&language)
    .expect("Error loading Zig parser");

let tree = parser.parse(code, None).unwrap();
assert!(!tree.root_node().has_error());

// Bundled query constants: HIGHLIGHTS_QUERY, INJECTIONS_QUERY, LOCALS_QUERY, TAGS_QUERY
let _query = tree_sitter::Query::new(&language, codegraph_tree_sitter_zig::TAGS_QUERY).unwrap();
```

### Node.js

```sh
npm install codegraph-tree-sitter-zig tree-sitter
```

```js
const Parser = require("tree-sitter");
const Zig = require("codegraph-tree-sitter-zig");

const parser = new Parser();
parser.setLanguage(Zig);

const tree = parser.parse("pub fn add(a: i32, b: i32) i32 { return a + b; }\n");
console.log(tree.rootNode.toString());
```

### Zig

Supports Zig `0.15.x`:

```sh
zig build
zig build test
```

## Bundled Queries

| Query File | Purpose |
| --- | --- |
| `queries/highlights.scm` | Syntax highlighting (`///` & `//!` doc comments, keywords, builtins, operators, types) |
| `queries/locals.scm` | Lexical scopes, local definitions, and references |
| `queries/injections.scm` | Comment and inline `asm` language injections |
| `queries/tags.scm` | Symbol definitions (`struct`/`enum`/`union`/`opaque`, methods, functions) and call references |
| `queries/folds.scm` | Code folding regions |
| `queries/indents.scm` | Editor indentation rules |

## Development

```sh
# Install JS dev dependencies (tree-sitter CLI & ESLint)
npm ci --legacy-peer-deps

# Regenerate parser artifacts from grammar.js
npx tree-sitter generate

# Run grammar corpus, highlight, and tags tests
npx tree-sitter test

# Lint grammar.js
npm run lint

# Run Rust binding and query compilation tests
cargo test

# Run Python binding tests
uv run --with . --with tree-sitter python -m unittest discover -s bindings/python/tests -v

# Build Python sdist and cp310-abi3 wheel
uv build
```

## References

- [Zig Official Grammar Specification](https://github.com/ziglang/zig-spec/blob/master/grammar/grammar.y)
- [Upstream tree-sitter-zig](https://github.com/tree-sitter-grammars/tree-sitter-zig)
- [codegraph-gen](https://github.com/twn39/codegraph-gen)

## License

MIT — see [LICENSE](LICENSE).

[pypi]: https://img.shields.io/pypi/v/codegraph-tree-sitter-zig?logo=pypi&logoColor=ffd242
[npm]: https://img.shields.io/npm/v/codegraph-tree-sitter-zig?logo=npm
[crates]: https://img.shields.io/crates/v/codegraph-tree-sitter-zig?logo=rust
[license]: https://img.shields.io/badge/license-MIT-blue
