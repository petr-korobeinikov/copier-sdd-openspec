# Documenting

`docs/` keeps what outlives one change:
the terms and actors of the business, in `docs/domain.md`,
the conventions,
and the decisions that cut across changes,
each an ADR in `docs/adr/`, written with `adrs`.
A spec holds behavior, and nothing else does:
a page links to it rather than retelling it,
and a page that says what the system must, never or at most does is wrong;
a sentence whose change would change a scenario's verdict belongs in a spec.
`design.md` holds how one change is made and goes to the archive with it;
`docs/` holds what stays true across many changes.

A page says what and why, in the domain's words.
Where a thing lives in the code is the code's business:
no file path, no line number, no class or function name,
save a name an outside reader sees -
an API operation, a CLI command, a config key, an event.
A sentence stays only if a refactoring that keeps the behavior leaves it true;
any other is rewritten or deleted.
A term is defined once, in `docs/domain.md`,
and every other page links to it.
A definition says what a thing is, never what the system does with it,
and stays true whatever requirement changes.
