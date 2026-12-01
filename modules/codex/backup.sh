#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOTFILES_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
. "$DOTFILES_DIR/lib/utils.sh" || exit 1
check_linux

CODEX_COMMON_DIR="$DOTFILES_DIR/modules/common/codex"
if [ ! -f "$CODEX_COMMON_DIR/config.toml" ] || [ ! -f "$CODEX_COMMON_DIR/backup.sh" ]; then
    print_error 'Shared Codex settings are missing. Run: git submodule update --init'
    exit 1
fi
. "$CODEX_COMMON_DIR/backup.sh"
