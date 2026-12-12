# Committing and releasing

The `commit-msg` hooks in `prek.toml` hold a message to Conventional Commits,
a subject of 72 characters at most, and nothing after the subject.
What they do not check:

- the scope names the area of code or the tracker's task id —
  `feat(catalog): …`, `fix(PROJ-32): …` —
  and is left out only where nothing narrower than the whole project fits;
- the subject is in English, in the imperative mood, lowercase after the prefix,
  without a closing period, and 50 characters where it can be.

A commit message is its subject alone: no body, no trailers.

A release is named `YYYY.M.MICRO`:
the year, the month without a leading zero,
and the count of releases cut earlier that month, from 0 —
valid SemVer, a later release sorting above an earlier one.
Its tag is `v` and the name, put by `git flow release finish <name>`
with the `tagPrefix` in `.gitflow`;
the sources carry the name, never the `v`.
