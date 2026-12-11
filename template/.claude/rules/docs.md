# Docs

`docs/` keeps what outlives one change:
the terms, actors and rules of the business, in `docs/domain.md`,
the conventions,
and the decisions that cut across changes, each with its reason.
A spec holds behavior, and a page links to it rather than retelling it;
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
