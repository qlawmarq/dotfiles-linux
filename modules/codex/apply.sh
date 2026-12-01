#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DOTFILES_DIR="$(cd "$SCRIPT_DIR/../.." && pwd)"
. "$DOTFILES_DIR/lib/utils.sh" || exit 1
check_linux

CODEX_COMMON_DIR="$DOTFILES_DIR/modules/common/codex"
if [ ! -f "$CODEX_COMMON_DIR/config.toml" ] || [ ! -f "$CODEX_COMMON_DIR/apply.sh" ]; then
    print_error 'Shared Codex settings are missing. Run: git submodule update --init'
    exit 1
fi
if ! command_exists jq; then
    print_error 'jq is required. Select it in the packages module.'
    exit 1
fi

if ! command_exists codex; then
    if ! command_exists npm; then
        print_error 'npm is required to install Codex CLI. Run the mise module first.'
        exit 1
    fi
    npm install -g @openai/codex@latest || exit 1
elif command_exists npm && npm list -g @openai/codex >/dev/null 2>&1; then
    if confirm 'Would you like to upgrade Codex CLI to the latest version?'; then
        npm install -g @openai/codex@latest || exit 1
    fi
fi

. "$CODEX_COMMON_DIR/apply.sh"
