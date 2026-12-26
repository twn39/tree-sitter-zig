.PHONY: lint test-grammar test-rust test-python test-node build-zig graph check

lint:
	npm run lint

test-grammar:
	npx tree-sitter test

test-rust:
	cargo test

test-python:
	uv run --no-project --reinstall-package codegraph-tree-sitter-zig --with "tree-sitter>=0.25.0" --with-editable . python -m unittest discover -s bindings/python/tests -v

test-node:
	npm test

build-zig:
	zig build

graph:
	codegraph build .

check: lint test-grammar test-rust test-python build-zig graph
