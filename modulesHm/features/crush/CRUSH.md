# File access rules

Use the dedicated file tools instead of shell commands to read or search files.

- To read a file, use `view` with `offset` and `limit` to read only the part you need. Do not use `cat`, `head`, `tail`, `sed -n`, `awk`, or `less` through `bash`.
- To search file contents, use `grep`. Do not use `grep`, `rg`, or `ag` through `bash`.
- To find files by name or pattern, use `glob`. Do not use `find` through `bash`.
- To list a directory, use `ls`.
- Use `bash` only for things the file tools cannot do: builds, tests, git commands, or running programs.
