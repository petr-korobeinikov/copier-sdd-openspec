# Housekeeping

`README.md` answers
[GitHub's README questions](https://docs.github.com/en/repositories/managing-your-repositorys-settings-and-features/customizing-your-repository/about-readmes)
and otherwise only points:
a command's detail is its mise task's `description`,
listed by `mise tasks ls`;
a setting's reason is a comment in its file;
behavior is in `openspec/specs/`.
It never retells a change.

A housekeeping change reads `README.md` against the tree
as a task of its own:
a statement there outlives the change that made it true,
and the next reader, often an agent, acts on it.
It does not read every comment again:
the comment rule in `.claude/rules/engineering.md`
holds each one to its why whenever the code under it changes.
A call changes form - a lambda's parameter, a named argument -
only when its code changes for another reason,
never in a pass of its own,
whose diff costs more than the form gives.

A housekeeping pass opens with an audit split by dimension -
names, the statements comments and the README make,
structure and build, the look's elements, components and data, tests -
in which each auditor only reads,
citing every finding by file and line with its count and the rule it breaks.
The reports stay beside the repository, outside version control,
for every plan after them to draw on.

Every finding the audit leaves open is planned as a change of its own,
save one the rules above weigh as poor payback:
that one stays recorded in the audit, with the reason,
and is planned only with the operator's yes.
The changes land in this order:
first what ships or misleads -
the release build's content, a test that passes without proving anything,
a statement that is false -
then names, then structure and build, then reuse,
then the coverage still missing,
and last whatever moves a pixel.
Each builds on the tree its predecessors leave,
so each is planned only once the one before it has been applied,
and counts its tables on that tree.

A rename is proved to be one:
every suite's count and the test total stand as before,
version control shows each moved file as a rename,
and a search for every old name finds only what the plan keeps.
A member renamed to a name its type already holds,
such as a constructor's property,
captures each call to that name written without a receiver;
such calls are read before the build,
and the suites run under a time limit,
since a call that captures itself can wait forever.
