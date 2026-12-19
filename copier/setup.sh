#!/bin/sh
# https://copier.readthedocs.io/en/stable/configuring/#tasks

# Best-effort: an environment that cannot finish the setup gets a warning, not a failed generation.
set -u

warn() {
  echo "setup: $1 — automatic setup skipped." >&2
  cat >&2 <<'EOF'
setup: finish it with:
  mise trust
  mise install
  mise exec -- adrs init
  git init
  mise exec -- git flow init --force --preset=classic --defaults
  mise run setup
setup: after the first commit, `copier update` writes the OpenSpec skills.
EOF
  exit 0
}

skip() {
  echo "setup: $1 — git flow, hooks and Git LFS skipped." >&2
  exit 0
}

require_mise() {
  command -v mise >/dev/null 2>&1 || warn "mise not found on PATH"
}

install_toolchain() {
  mise trust >/dev/null 2>&1 || warn "mise trust failed"
  mise install || warn "mise install failed"
}

install_agent_skills() {
  mise run skills:install \
    || echo "setup: agent skills install failed — run \`mise run skills:install\` to retry." >&2
}

regenerate_openspec_skills() {
  sh "$(dirname "$0")/regenerate-openspec-skills.sh" || warn "OpenSpec skills regeneration failed"
}

init_adrs() {
  mise exec -- adrs init || warn "adrs init failed"
}

# `init --force` leaves the committed .gitflow untouched; `config sync` copies it into .git/config.
init_git_flow() {
  if git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    [ -z "$(git rev-parse --show-prefix)" ] || skip "the project sits inside another repository"
  else
    git init -q || warn "git init failed"
  fi
  mise exec -- git flow init --force --preset=classic --defaults || warn "git flow init failed"
  mise exec -- git flow config sync || warn "git flow config sync failed"
}

install_hooks() {
  mise exec -- prek install || warn "prek install failed"
}

install_git_lfs() {
  mise exec -- git lfs install --local || warn "git lfs install failed"
}

require_mise
install_toolchain
install_agent_skills
regenerate_openspec_skills
init_adrs
init_git_flow
install_hooks
install_git_lfs

echo "setup: OpenSpec (Claude-only, every workflow) + git-flow-next + prek + Git LFS initialized."
