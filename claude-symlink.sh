#!/bin/bash
# claude-symlink.sh - Create a symlink for Claude Code project directories
# Authors: wink@saville.com and Claude Opus 4.5

set -euo pipefail


usage() {
    echo "Usage: $(basename "$0") [-l] <target> [symlink-dir]" >&2
    echo "  -l          - List contents of symlinked directory after creation" >&2
    echo "  target      - Path to link to (e.g., ./.claude)" >&2
    echo "  symlink-dir - Directory for symlink (default: \$HOME/.claude/projects)" >&2
    exit 1
}

list_contents=false

while getopts ":l" opt; do
    case $opt in
        l) list_contents=true ;;
        *) usage ;;
    esac
done
shift $((OPTIND - 1))

if [[ $# -lt 1 ]]; then
    usage
fi

target="$1"
symlink_dir="${2:-$HOME/.claude/projects}"

# Create target directory if it doesn't exist
if [[ ! -e "$target" ]]; then
    mkdir -p "$target"
    echo "Created target directory: $target"
fi

# Resolve target to absolute path
abs_target="$(cd "$(dirname "$target")" && pwd)/$(basename "$target")"

# Get current directory and convert to dash-separated name
# Claude Code encodes paths by replacing / and . with -
cwd="$(pwd)"
symlink_name="${cwd//\//-}"
symlink_name="${symlink_name//./-}"

# Ensure symlink directory exists
mkdir -p "$symlink_dir"

symlink_path="$symlink_dir/$symlink_name"

# Check if something already exists at symlink path
if [[ -e "$symlink_path" || -L "$symlink_path" ]]; then
    if [[ -L "$symlink_path" ]]; then
        current_target="$(readlink "$symlink_path")"
        echo "Existing symlink: $symlink_path -> $current_target"
        read -rp "Replace with new target? [y/N] " response
        if [[ ! "$response" =~ ^[Yy]$ ]]; then
            echo "Aborted." >&2
            exit 1
        fi
    else
        echo "Error: '$symlink_path' exists and is not a symlink" >&2
        exit 1
    fi
fi

# Create the symlink
ln -sfn "$abs_target" "$symlink_path"

echo "Created: $symlink_path -> $abs_target"

if [[ "$list_contents" == true ]]; then
    echo ""
    echo "Contents of $symlink_path:"
    ls -la "$symlink_path"/
fi
