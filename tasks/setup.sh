#!/usr/bin/env bash
# https://copier.readthedocs.io/en/stable/configuring/#tasks
# Best-effort: an environment that cannot finish the setup gets a warning, not a failed generation.

set -u

warn() {
	echo "post-gen: $1 — automatic setup skipped." >&2
	echo "post-gen: finish it with: mise install && mise exec -- openspec init --tools claude --scope project --force && git init && mise exec -- git flow init --force --preset=classic --defaults && mise exec -- git flow config sync && mise exec -- prek install" >&2
	exit 0
}

command -v mise >/dev/null 2>&1 || warn "mise not found on PATH"

mise trust >/dev/null 2>&1 || warn "mise trust failed"
mise install || warn "mise install failed"

mise exec -- npx skills add petr-korobeinikov/skills --skill '*' --copy --agent claude-code -y \
	|| echo "post-gen: skills install failed — see README.md to install them." >&2

mise exec -- openspec init --tools claude --scope project --force || warn "openspec init failed"

# `init --force` leaves the committed .gitflow untouched; `config sync` copies it into .git/config.
git rev-parse --is-inside-work-tree >/dev/null 2>&1 || git init -q || warn "git init failed"
mise exec -- git flow init --force --preset=classic --defaults || warn "git flow init failed"
mise exec -- git flow config sync || warn "git flow config sync failed"

mise exec -- prek install || warn "prek install failed"

echo "post-gen: OpenSpec (Claude-only) + git-flow-next + prek initialized."
