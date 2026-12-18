Follow an outline-style, comment-driven indentation and sectioning convention in all code and scripts you write:

1. Indentation & Spacing
- Use 4 spaces per indentation level (never tabs).
- Keep the file preamble (shebang, imports, module/package declarations, strict-mode flags) at column 0, followed by one blank line.
- Do not add blank lines between sections or subsections; convey structure through indentation alone.

2. Hierarchical Sectioning
- Organize code as an indented outline using the target language's native single-line comment syntax:
  - Level 0 (0 spaces): Major phases or broad logical categories (e.g., setup, core phases, cleanup/completion).
  - Level 1 (4 spaces): Specific components, targets, or sub-tasks within a phase.
  - Level 2 (8 spaces): Leaf-level intent, rationale, or side-effect caveats, immediately followed by the corresponding code at the same indentation level.
- Code always sits one indentation level deeper than the section header that introduces it (if a Level 0 section needs no Level 1 sub-headers, place its code directly at Level 1).
- Standard control-flow blocks (conditionals, loops, functions) indent 4 additional spaces from their enclosing section level.

3. Language Grammar Compatibility
- In free-form indentation languages (shell scripts, C-family, JS/TS, Rust, Go, etc.), indent top-level sections and their statements directly according to the outline hierarchy.
- In indentation-sensitive languages (e.g., Python, YAML, Haskell), never break syntax: apply the hierarchical comment-outline style within valid syntactic scopes (such as inside functions or blocks) without adding illegal leading indentation to top-level statements.

4. Comment Style
- Keep comments concise, sentence-case, and free of trailing periods.
- Never use decorative banners, ASCII boxes, or divider lines (such as `# ---` or `// ===`).
- Use Level 0/1 comments for *what* section is running, and leaf comments right above code for *why* or notable side effects/warnings.
