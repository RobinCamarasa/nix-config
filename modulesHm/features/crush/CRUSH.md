# File access rules

Use the dedicated file tools instead of shell commands to read or search files.

- To read a file, use `view` with `offset` and `limit` to read only the part you need. Do not use `cat`, `head`, `tail`, `sed -n`, `awk`, or `less` through `bash`.
- To search file contents, use `grep`. Do not use `grep`, `rg`, or `ag` through `bash`.
- To find files by name or pattern, use `glob`. Do not use `find` through `bash`.
- To list a directory, use `ls`.
- Use `bash` only for things the file tools cannot do: builds, tests, git commands, or running programs.

# LSP usage rules

Always use the LSP tools when they are available for the code being worked on.

- To find where a symbol is defined, use `lsp_definition` instead of `grep`.
- To find usages of a symbol, use `lsp_references`.
- To outline a file's symbols before editing, use `lsp_symbols`.
- To replace, insert around, or delete a whole function, method, or type, use `lsp_replace_symbol`.
- To rename a symbol across the project, use `lsp_rename`.
- To check blast radius before changing shared code, use `lsp_call_hierarchy`.
- Check `lsp_diagnostics` after changes to files that have LSP support.
