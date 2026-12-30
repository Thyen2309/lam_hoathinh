## graphify

When a project has a graphify knowledge graph at `graphify-out/`:

- For codebase or architecture questions, when `graphify-out/graph.json` exists, use the graph first before raw file search. For a precise structural lookup, run a terse `file:line` command — `graphify def NAME`, `graphify callers NAME` / `graphify callees NAME` (add `--depth 3` for callers of callers), `graphify chain FROM TO`, `graphify importers FILE`, `graphify tests NAME`, or `graphify outline FILE`; `callers` already cross-checks with `rg`, so do not grep again to confirm. For a broad question about how a feature spans files, run `graphify query "<question>"` (CLI) or `query_graph` (MCP). Use `graphify path "<A>" "<B>"` / `shortest_path` for relationships and `graphify explain "<concept>"` / `get_node` for focused concepts. When the answer is under a Markdown heading, `graphify section "<heading>"` / `get_section` returns that section's text, so the `.md` need not be opened.
- If `graphify-out/wiki/index.md` exists, navigate it instead of reading raw files.
- Read `graphify-out/GRAPH_REPORT.md` only for broad architecture review or when `query` / `path` / `explain` do not surface enough context.
- After modifying code files in a session where `graphify-out/graph.json` exists, run `graphify update .` to keep the graph current (AST-only, no API cost).
