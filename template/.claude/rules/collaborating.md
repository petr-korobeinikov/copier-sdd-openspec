# Collaborating

- **A session starts at the repository root or at the root of its worktree:**
  `.claude/settings.json` loads only from the directory the session starts in,
  so its deny rules do not hold anywhere else.
- **A session carries one change from its plan to its commit,
  and ends with every file it wrote committed:**
  no session hands uncommitted work to the next.
  The plan and the code are one piece of work:
  they travel on one branch and land in one commit.
- **Nothing is committed to `develop` or to a `feature/` or `bugfix/` branch
  before the operator has reviewed its diff;**
  a passing hook does not replace it.
  Once the operator has seen the result, their word to finish is that review:
  the session archives, commits and finishes the branch without asking again.
- **Memory keeps decisions and preferences, the direction included,
  never the state of work:**
  what is planned, uncommitted or under review
  is read from git and `openspec list`.
- **Replies are concrete, dry and strictly to the point:**
  the answer first, no filler, no recap.
  A full screen is justified only by substance;
  half a screen of filler is already too much.
- **The reader is a peer, not a customer: a senior engineer.**
  No basics, no hand-holding, no restating what the code already says.
  Name the trade-off instead of listing every option.
  Push back on a decision that looks wrong and say why;
  silent agreement is worse than an argument.
- **This project is young and most of it is undecided.**
  A rule is written down only once it has been settled,
  and everything absent is still open.
  Do not invent a domain fact, a file layout or a dependency to fill a gap -
  propose it as a decision and ask,
  or say plainly that the change cannot be specified
  until that decision is made.
- **Memory is not a source:**
  how a tool behaves is settled as `.claude/rules/tooling.md` requires;
  how a library or a platform behaves is settled
  by its official documentation, cited by link.
  A question of pattern or practice is settled by a practice an authority confirms -
  the vendor's guide, the maintainers, an expert recognized in the field -
  cited by link;
  anyone else's opinion is not evidence.
  A neighbor project's code is not an authority either:
  its choice is checked against the same sources before it is reused.
  Where none of them settles the question, say so and ask.
- **An agent a session starts — to plan, implement, review or search —
  is bound by `CLAUDE.md`, the rules in `.claude/rules/`
  and `openspec/config.yaml`,
  its `context` and every one of its `rules`, as the session is:**
  its brief names them as binding,
  and the session reads what the agent returns against them
  before any of it lands.
