# copier-sdd-openspec

A [Copier](https://copier.readthedocs.io/) template
that scaffolds a spec-driven-development project built on [OpenSpec](https://github.com/Fission-AI/OpenSpec),
driven entirely through Claude Code
(the `openspec` and `openspec-*` skills — no other AI-tool integration).

## Usage

From a clone of this repo, with `copier` installed as below:

```shell
mise exec -- copier copy --trust gh:petr-korobeinikov/copier-sdd-openspec <path>
```

Copier asks for the project's title and description.
A Copier task, `tasks/setup.sh`, then stands the project up automatically via [mise](https://mise.jdx.dev),
and Copier runs a template's tasks only with `--trust`:
it materializes the pinned toolchain
(Node — LTS — for the OpenSpec CLI, the OpenSpec CLI itself, git-flow-next, and prek),
runs `openspec init --tools claude --scope project`,
initializes the classic Gitflow branch model
(`main` + `develop`, feature and bugfix branches squashed onto `develop`),
and installs the [prek](https://prek.j178.dev/) pre-commit and commit-msg hooks
(prek's built-in file-hygiene checks,
a 72-character limit on the commit subject,
a Conventional Commits subject,
and no line crediting an AI agent or a model).

Skills pinned in `skills-lock.json` aren't committed —
Claude Code restores them from the lockfile on the first session
(the `npx skills` workflow).

## Install `copier`

`copier` is pinned in `mise.toml` at the repo root,
so [mise](https://mise.jdx.dev) provides it —
no manual install needed.
From a clone of this repo, run:

```shell
mise trust
mise install
```

That fetches the pinned `copier` (and the Python it runs on)
into an isolated environment.
With mise activated in your shell,
`copier` is then on your `PATH`;
otherwise prefix commands with `mise exec --`.
