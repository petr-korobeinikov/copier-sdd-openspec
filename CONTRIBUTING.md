# Contributing

This repository is the template itself:
`copier.yml` asks the questions,
everything under `template/` becomes the generated project,
and `tasks/setup.sh` stands that project up once it is generated.
It has one branch, `main`, and no hooks or git-flow of its own;
the projects it generates have both.

## Check a Change

A change is checked by use, in a project generated from the working tree,
where Copier takes uncommitted changes too:

```shell
mise trust
mise install
mise exec -- copier copy --trust . "$(mktemp -d)/sdd-check"
```

Then exercise what the change touches:
the hooks, git-flow and OpenSpec.
A change to how a project updates is checked
by `copier update` on a project generated before it.

A tool's version in `template/mise.toml` changes together with `template/mise.lock`
and `template/.mise/locks/`,
written by `mise lock` in a generated project and carried back.

## CI

`.github/workflows/ci.yml` runs on every push to `main` and on every pull request.
Its one job, `hygiene`, runs in a project that `.github/actions/generate` generates from the commit under test:
the generation fails if `tasks/setup.sh` skips the setup,
and the job then runs `prek run --all-files` in the project.
`mise run check-workflow`, run in this repository, puts the job through act locally;
Copier takes uncommitted changes there too.

## Commits

A commit message is a [Conventional Commit](https://www.conventionalcommits.org/), in English:
the subject alone, in the imperative mood,
lowercase after the prefix, without a closing period,
72 characters at most.
No line of it credits an AI agent or a model.
Commits are signed, and the history of `main` stays linear.
