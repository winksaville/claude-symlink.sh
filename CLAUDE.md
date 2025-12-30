# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

`claude-symlink.sh` is a bash utility that creates symlinks for Claude Code project directories. It converts the current working directory path into a dash-separated symlink name and places it in `~/.claude/projects/` (by default).

## Usage

```bash
./claude-symlink.sh [-l] <target> [symlink-dir]
```

- `-l` - List contents of symlinked directory after creation
- `target` - Path to link to (e.g., `./.claude`)
- `symlink-dir` - Directory for symlink (default: `$HOME/.claude/projects`)

## Testing

Test manually by running:
```bash
./claude-symlink.sh ./.claude
```

## Path Encoding

Claude Code encodes project paths by replacing these characters with `-`:
- `/` (slash)
- `.` (dot)

Example: `/home/user/my-project.dev` becomes `-home-user-my-project-dev`

## Code Structure

Single bash script using:
- `set -euo pipefail` for strict error handling
- `getopts` for option parsing
- Interactive confirmation when replacing existing symlinks
