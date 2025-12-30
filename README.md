# claude-symlink.sh

A bash utility that creates symlinks for Claude Code project directories. It converts the current working directory path into a dash-separated symlink name and places it in `~/.claude/projects/` by default.

## Usage

```
$ ./claude-symlink.sh
Usage: claude-symlink.sh [-l] <target> [symlink-dir]
  -l          - List contents of symlinked directory after creation
  target      - Path to link to (e.g., ./.claude)
  symlink-dir - Directory for symlink (default: $HOME/.claude/projects)
```

## Examples

Create a symlink for the current project's `.claude` directory:
```
$ ./claude-symlink.sh ./.claude
Created: /home/wink/.claude/projects/-home-wink-data-prgs-claude-symlink.sh -> /home/wink/data/prgs/claude-symlink.sh/.claude
```

Create a symlink and list its contents with `-l`:
```
$ ./claude-symlink.sh -l ./.claude
Created: /home/wink/.claude/projects/-home-wink-data-prgs-claude-symlink.sh -> /home/wink/data/prgs/claude-symlink.sh/.claude

Contents of /home/wink/.claude/projects/-home-wink-data-prgs-claude-symlink.sh:
total 8
drwxr-xr-x 2 wink users 4096 Dec 29 17:03 .
drwxr-xr-x 3 wink users 4096 Dec 29 17:08 ..
```

If a symlink already exists, you'll be prompted to replace it:
```
$ ./claude-symlink.sh ./.claude
Existing symlink: /home/wink/.claude/projects/-home-wink-data-prgs-claude-symlink.sh -> /home/wink/data/prgs/claude-symlink.sh/.claude
Replace with new target? [y/N] y
Created: /home/wink/.claude/projects/-home-wink-data-prgs-claude-symlink.sh -> /home/wink/data/prgs/claude-symlink.sh/.claude
```

## License

Licensed under either of

- Apache License, Version 2.0 ([LICENSE-APACHE](LICENSE-APACHE) or http://apache.org/licenses/LICENSE-2.0)
- MIT license ([LICENSE-MIT](LICENSE-MIT) or http://opensource.org/licenses/MIT)

### Contribution

Unless you explicitly state otherwise, any contribution intentionally submitted
for inclusion in the work by you, as defined in the Apache-2.0 license, shall
be dual licensed as above, without any additional terms or conditions.
