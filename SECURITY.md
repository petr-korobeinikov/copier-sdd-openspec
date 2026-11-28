# Security Policy

## Supported Versions

Only the latest release of the template receives security fixes.
A generated project takes a fix by `copier update`.

## Reporting a Vulnerability

Please report security vulnerabilities privately
through GitHub's [private vulnerability reporting][report].
Do not open a public issue for security problems.
This covers the template and what it puts into a generated project:
its toolchain setup and hooks.

You can expect an initial response within a few days.
This is a personal project,
so fixes are best-effort.

[report]: https://github.com/petr-korobeinikov/copier-sdd-openspec/security/advisories/new

## What Generating Runs

The template uses one of the features Copier calls unsafe, a task,
so `copier copy` needs `--trust`.
The task runs `tasks/setup.sh` once, in the generated project;
`copier update` does not run it.
The script runs, in order:

- `mise trust` and `mise install`, which install the tools pinned in the project's `mise.lock`;
- `npx skills add petr-korobeinikov/skills`,
  which takes the `skills` CLI at its latest version on npm
  and the skills at the head of `petr-korobeinikov/skills`, neither of them pinned;
- `openspec init --tools claude --scope project`;
- `git init`, `git flow init` and `git flow config sync`;
- `prek install`.

If a step fails, the script stops with a warning and the commands that finish the setup by hand,
and generation still succeeds;
a failed skills install only warns, and the script goes on.

## Dependency Security Posture

The tools are pinned in `mise.toml` and `mise.lock`.
Copier installs from the dependency graph committed in `.mise/locks/`,
every package pinned by its hash,
into a venv of its own on a private Python.
A bump is audited and lands as a change of its own.
