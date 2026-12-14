#!/usr/bin/env bash
set -u

printf 'Development setup check\n'
printf '=======================\n'

check_tool() {
    local name="$1"
    local command_name="$2"
    shift 2

    if command -v "$command_name" >/dev/null 2>&1; then
        local version
        version=$("$command_name" "$@" 2>&1 | head -n 1)
        printf '[OK]      %-10s %s\n' "$name" "$version"
    else
        printf '[MISSING] %-10s install it if your project needs it\n' "$name"
    fi
}

check_tool "Git" git --version
check_tool "Node.js" node --version
check_tool "npm" npm --version
check_tool "pnpm" pnpm --version
check_tool "Python" python3 --version
check_tool "Docker" docker --version
check_tool "GitHub CLI" gh --version

printf '\nNext steps:\n'
printf '  1. Install only the missing tools your project needs.\n'
printf '  2. Run git config --global user.name and user.email to verify Git identity.\n'
printf '  3. Keep credentials in your password manager or GitHub CLI, never in source files.\n'
