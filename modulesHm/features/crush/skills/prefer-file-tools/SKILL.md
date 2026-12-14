---
name: prefer-file-tools
description: Use whenever you need to read, inspect, search, or locate the contents of files in the workspace. Favors the view, grep, glob, and ls tools over shell commands like cat, head, tail, sed, awk, or find.
---

# Prefer File Tools

Use the dedicated file tools instead of shell commands to read file contents
or search within files.

## Rules

- To read a file, use the `view` tool with `offset` and `limit` to read only the part
  you need. Do not use `cat`, `head`, `tail`, `sed -n`, `awk`, or `less`.
- To search file contents, use `grep`. Do not use `grep`, `rg`, or `ag` through
  `bash`.
- To find files by name or pattern, use `glob` tool. Do not use `find` or `ls`
  through `bash`.
- To list a directory, use `ls`.
- Use `bash` only for things the file tools cannot do: running builds, tests,
  git commands, or programs.

## Why

The file tools give structured, line-numbered output, respect the working
directory, and avoid fragile quoting and escaping. Shell pipelines such as
`cat file | sed ... | awk ...` are harder to verify and easier to get wrong.

## Examples

Instead of:

```bash
cat /etc/nixos/flake.nix
sed -n 10,40p /etc/nixos/flake.nix
grep -rn "crush" /etc/nixos --include=*.nix
find /etc/nixos -name "*.nix"
```

Use:

- `view` with `file_path` `/etc/nixos/flake.nix`
- `view` with `file_path` `/etc/nixos/flake.nix`, `offset` 9, `limit` 31
- `grep` with `pattern` `crush` and `include` `*.nix`, `path` `/etc/nixos`
- `glob` with `pattern` `**/*.nix`, `path` `/etc/nixos`
