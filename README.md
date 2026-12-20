# copier-sdd-openspec

[![ci](https://github.com/petr-korobeinikov/copier-sdd-openspec/actions/workflows/ci.yml/badge.svg)](https://github.com/petr-korobeinikov/copier-sdd-openspec/actions/workflows/ci.yml)
[![release](https://img.shields.io/github/v/release/petr-korobeinikov/copier-sdd-openspec)](https://github.com/petr-korobeinikov/copier-sdd-openspec/releases/latest)
[![license](https://img.shields.io/github/license/petr-korobeinikov/copier-sdd-openspec)](LICENSE)

A [Copier](https://copier.readthedocs.io/) template
for a spec-driven-development project
on [OpenSpec](https://github.com/Fission-AI/OpenSpec),
driven through Claude Code.

## Features

| Part | In the generated project |
|---|---|
| OpenSpec | the CLI and Claude Code's `openspec` and `openspec-*` skills; no other AI tool |
| Rules | `.claude/rules/` for how a session works; `openspec/config.yaml` for the artifacts; `docs/domain.md` for the domain, which `CLAUDE.md` imports |
| Toolchain | Node, uv, the OpenSpec CLI, the skills CLI, git-flow-next, Git LFS, prek, ShellCheck, adrs and Zensical, pinned by [mise](https://mise.jdx.dev) in `mise.toml` and `mise.lock` |
| Branches | git-flow, classic model: `main` and `develop`; feature and bugfix branches squash onto `develop` |
| Binaries | images, audio, MP4 video and TTF fonts in [Git LFS](https://git-lfs.com/), by `.gitattributes`, which the project owns after `copier copy` |
| Hooks | [prek](https://prek.j178.dev/): file hygiene, Git LFS pointers, ShellCheck, OpenSpec validation, ADR checks, a strict build of the docs site, a commit subject of 72 characters at most, Conventional Commits, a message of the subject alone |
| Agent skills | `dependency-audit`, `dockerfile`, `git-flow-next`, `kanzo`, `mise-strict`, `sembr`, `vcs-commit-msg` and `vcs-identity-check` from [petr-korobeinikov/skills](https://github.com/petr-korobeinikov/skills), pinned in `.agents/template-skills-lock.json` and merged into `skills-lock.json`, kept in `.agents/skills/`, linked into `.claude/skills/` and not committed |
| Docs | a [Zensical](https://zensical.org/) site built from `docs/`, served by `mise run docs:serve` |
| Decisions | ADRs in `docs/adr/`, written with [adrs](https://github.com/joshrotenberg/adrs), whose MCP server is in `.mcp.json` |
| CI | `.github/workflows/ci.yml`, which runs the hooks on a push to `develop` or `main` and on every pull request; only for a project hosted on GitHub |

## Requirements

[mise](https://mise.jdx.dev).
It installs everything else, Copier included.

## Create a Project

Clone this repository, which pins Copier:

```shell
git clone https://github.com/petr-korobeinikov/copier-sdd-openspec.git
cd copier-sdd-openspec
mise trust
mise install
```

Generate the project:

```shell
mise exec -- copier copy --trust gh:petr-korobeinikov/copier-sdd-openspec ../my-project
```

Copier asks for the project's title and description,
whether it has a user interface,
the language of its `docs/` pages
and whether it is hosted on GitHub,
then runs `copier/setup.sh` in the new project.
The script installs the toolchain and the agent skills, runs `openspec init` and `adrs init`,
sets up git-flow and Git LFS and installs the hooks.
`--trust` is what lets Copier run it;
[SECURITY.md](SECURITY.md#what-generating-runs) lists every command it runs.
If a step fails, the script prints the commands that finish the setup by hand.

Make the first commit:

```shell
cd ../my-project
git add -A
git commit -m "chore: generate from copier-sdd-openspec"
```

The commit lands on `develop`.

## Update a Project

Commit everything in the project first.
Then, in the template's clone:

```shell
git pull
mise install
GIT_CONFIG_COUNT=1 \
  GIT_CONFIG_KEY_0=status.showUntrackedFiles \
  GIT_CONFIG_VALUE_0=normal \
  mise exec -- copier update --trust --skip-answered "$(cd ../my-project && pwd -P)"
```

Copier asks only new questions.
It refuses an update without `--trust`,
since after the merge it rewrites the OpenSpec skills with `copier/regenerate-openspec-skills.sh`,
reinstalls the toolchain, git flow's config, the hooks and Git LFS with `copier/reinstall-tooling.sh`
brings the agent skills in line with the template's with `mise run skills:install`
and writes the first ADR with `adrs init` where the project has none;
`copier/setup.sh` runs only on `copier copy`.
The path is made absolute because Copier fails on a path with `..`.
The `GIT_CONFIG_*` variables set git's `status.showUntrackedFiles` to `normal`
for this run:
with `all`, each ignored file of the project becomes an argument
of Copier's call to git,
and build output alone overflows the system's argument limit.

When a file the project changed conflicts with the template,
Copier leaves conflict markers in it and the update stops before rewriting the skills.
Resolve the conflicts, commit, and run the same `copier update` again:
it rewrites the skills this time.

The template owns `CLAUDE.md`, its rules in `.claude/rules/`, `openspec/config.yaml`
and its skills in `.agents/template-skills-lock.json`:
an update rewrites them, so a project keeps its own rules in `.claude/rules/project/`.
A project that edited `CLAUDE.md` before the rules moved out of it
gets one conflict there and moves its lines into that folder.

The update that crosses `v2026.12.4` leaves of petr-korobeinikov/skills
only the skills the template names;
those from other sources stay.

A project generated without a user interface gets one
by adding `--data ui=true` to the command.

## Contributing and Security

- [CONTRIBUTING.md](CONTRIBUTING.md): how to check a change, CI and releases.
- [SECURITY.md](SECURITY.md):
  how to report a vulnerability and what generating runs.

## License

[MIT](LICENSE).
