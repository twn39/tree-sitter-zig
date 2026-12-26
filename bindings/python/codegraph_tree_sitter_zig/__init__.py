"""Zig grammar for tree-sitter (codegraph-tree-sitter-zig)."""

from importlib.resources import files as _files
from pathlib import Path as _Path

from ._binding import language


def _get_query(name: str, file: str) -> str:
    query = _files(__package__) / "queries" / file
    if query.is_file():
        text = query.read_text(encoding="utf-8")
    else:
        fallback = _Path(__file__).resolve().parents[3] / "queries" / file
        text = fallback.read_text(encoding="utf-8")
    globals()[name] = text
    return text


def __getattr__(name: str):
    if name == "HIGHLIGHTS_QUERY":
        return _get_query("HIGHLIGHTS_QUERY", "highlights.scm")
    if name == "INJECTIONS_QUERY":
        return _get_query("INJECTIONS_QUERY", "injections.scm")
    if name == "LOCALS_QUERY":
        return _get_query("LOCALS_QUERY", "locals.scm")
    if name == "TAGS_QUERY":
        return _get_query("TAGS_QUERY", "tags.scm")

    raise AttributeError(f"module {__name__!r} has no attribute {name!r}")


__all__ = [
    "language",
    "HIGHLIGHTS_QUERY",
    "INJECTIONS_QUERY",
    "LOCALS_QUERY",
    "TAGS_QUERY",
]


def __dir__():
    return sorted(
        __all__
        + [
            "__all__",
            "__builtins__",
            "__cached__",
            "__doc__",
            "__file__",
            "__loader__",
            "__name__",
            "__package__",
            "__path__",
            "__spec__",
        ]
    )
