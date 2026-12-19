# Code formatting guidelines

Follow an outline-style, comment-driven indentation and sectioning convention in all code and scripts you write:

1. Indentation & spacing
   - Use 4 spaces per indentation level (never tabs).
   - Keep the file preamble (shebang, imports, package/module declarations, strict-mode flags) at column 0, followed by one blank line.
   - Omit all other blank lines; convey structure through indentation alone.

2. Hierarchical sectioning
   - Use native single-line comments as section headers to form an outline:
     - Level 0 (0 levels): Major phases (e.g., setup, core logic, cleanup).
     - Level 1 (1 level): Sub-tasks or specific components within a phase.
     - Level N (N levels): Further nesting as needed.
   - Indent code and control-flow blocks (conditionals, loops, functions) one level deeper than their enclosing section header.
   - Place leaf comments at the same indentation level immediately above the code they describe. These can be multi-line.

3. Language grammar compatibility
   - Free-form languages (shell, C-family, JS/TS, Rust, Go): Indent top-level section headers and statements directly according to the outline.
   - Indentation-sensitive languages (Python, YAML, Haskell): Never add illegal leading indentation; apply the outline only inside valid syntactic scopes (such as function or block bodies).

4. Comment style
   - Keep comments concise, sentence-case, and free of trailing periods.
   - Never use section banners, ASCII boxes, or divider lines (e.g., `# ---`, `// ===`).
   - Use section header comments to state *what* runs next, and leaf comments to explain *why* or flag side effects.
   - Inline flow arrows (`->` or directional variants), Unicode symbols, and emojis are allowed for visual clarity.
