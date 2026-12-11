---
paths:
  - "**/*.kt"
  - "**/*.kts"
  - "**/*.swift"
  - "**/*.go"
  - "**/*.rs"
  - "**/*.cue"
  - "**/*.gd"
  - "**/*.cs"
---

# Engineering

The deterministic core imports no UI framework and is tested on the host;
platform-specific code carries only what genuinely cannot be shared, and
each such entry is a decision worth naming in the design.

Canonical TDD, and it binds the business logic: write the failing test,
watch it fail for the right reason, write the minimum code that passes,
then refactor with the suite green. A task is never marked complete while
a test is failing or skipped; report the failure instead. A test never
swaps the value it expects for the value it checks: which is which is
read from the assertion's signature, never guessed from an argument's
shape or an IDE's warning, and where the language names arguments, the
call names both (`assertEquals(expected = 3, actual = cart.size)`).

A test checks behavior, never rendering: no assertion holds a coordinate,
a size or a color, and where a value is a token, the test reads the token
rather than repeating its number. A layout is held by the invariants its
scenarios state - inside the safe area, overlapping nothing, no smaller
than the minimum-size token, an order, a count - and by snapshot tests with
a tolerance, on one device per window size class. Tests go where the risk
is, not one per scenario.

A type does one job, stated in one sentence with no "and"; outgrowing a
screen is a signal to look for the seam, never a license to split by moving
code to a second file. Identifiers are spelled in full - types, properties,
parameters, locals and JSON keys alike. A short form survives only where it
is the domain's own name (`id`, `url`), and a name is never shortened to
fit a line. A place counted from zero, as a list counts, is a `position`;
one counted from one, as the reader counts, is a `number`.

A type is named for its subject, then its role. A role a pattern or a
framework names keeps that word - `Repository`, `UseCase`, `Controller` -
and the word wins over any other. Which role a type plays is read where
the pattern is defined, never guessed: first the platform's official
architecture guide - on Android the data layer guide
(https://developer.android.com/topic/architecture/data-layer): a
`Repository` exposes one kind of data, centralizes its changes and
resolves conflicts between its sources, and a `DataSource` works with one
source - then the pattern's canonical author. The rules below name only a
role no such source names. A type that does a job is named for it:
the agent noun of its verb as English spells it, `-er` or `-or`, with that
verb for its method - `ReportPrinter.print`, `ProofChecker.check` - and a
parameter or a local holding it takes that name (`proofChecker`). A type
that does no job keeps its noun (`AccessKey`, `InvoiceTotal`). An
implementation puts what it rests on before its interface's name
(`S3LinkSigner`, `PostgresOrderRepository`), `Default` when it rests on
nothing of its own; a test's double puts `Fake`, `InMemory` or what it
does instead (`FailingReportPrinter`). A role the project holds exactly
once by design is `App` and the role's word (`AppDatabase`). A package is
named for its subject (`billing/`, `subscription/`).

A type and a value of it are named in the singular, for what one of them
is: a holder of sizes is a `Size`, and its variant reads `Size.large`,
never `Sizes.large`. Where a name means many, it is the singular and then
`List`, in the language's own case - `itemList`, `personList`, never
`items` or `people` - whatever the language calls the collection, and
alike for a type, a property, a parameter, a local and a key. A plural
stays only where English has no singular (`news`). A text the reader sees
in several places, alike in every language, is one resource key, named for
what it says rather than where it shows.

A call into a library names an argument whose meaning the call does not
show, such as a literal (`take(n = 8)`, `joinToString(separator = "\n")`),
and leaves a self-evident argument positional (`listOf(first, second)`).

The design follows SOLID, and two of its letters do the daily work. A type
does one job, as above. A dependency points at an abstraction rather than at
whatever fulfills it: the core names what it needs, and the UI or
platform-specific code supplies it, never the reverse. An interface is
written for one consumer - a second consumer that needs half of it is asking
for a second interface. A repository is the exception: each kind of data
has one, and every consumer of that data takes it whole.

Code is read one screen at a time. A function that does not fit on one, or a
type that needs more than two, has a seam waiting to be found.

When the stack is chosen, its linter's configuration switches these on,
and the author answers for whatever the linter cannot count:

- a function runs to at most 40 lines, a type to 120;
- a file or a type holds at most 8 functions;
- a function takes at most 4 parameters, a constructor 5;
- blocks nest at most 3 deep;
- cognitive complexity stays within 10, cyclomatic within 8;
- no wildcard import;
- a lambda names its parameter, never Kotlin's `it` or Swift's `$0`;
- a constructor of the project's own type takes every argument by name.

A comment is written only where it is needed, and it says what the code
cannot: why it is written this way - the constraint it obeys, the trap it
avoids, the source it follows. Clear code carries none, and a comment that
restates what the code does is deleted, doc comments and docstrings
included. Code that cannot be read without one is renamed or split at its
seam first, and commented only if it still cannot. A directive to a
tool - a shebang, a linter's suppression - is code, not a comment, and
stays.
