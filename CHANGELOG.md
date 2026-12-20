# Changelog

## 2026.12.6 — 2026-12-20

### 🚀 Features

- Follow the mise skill to its new name (`eb5fdd7`)
- Cross-check every plan with a fresh agent (`b8544cd`)
- Limit the size of a change (`97b52f5`)

## 2026.12.5 — 2026-12-19

### 🚀 Features

- Set up a clone with one command (`3ae1cd3`)
- Lint shell scripts with shellcheck (`2621a98`)
- Keep binaries in git lfs (`a2f9c6a`)
- Build the docs site into .cache (`d8a29af`)
- Record decisions as adrs (`584fc0f`)
- Understand the code before fixing it (`1112cca`)
- Check the docs in housekeeping (`53d9dee`)
- Keep texts free of false contrast and clichés (`bd9e85b`)
- Keep briefs in .agents/brief (`4140e8c`)

### 📚 Documentation

- Drop the young project line from the rules (`1d1ec04`)

## 2026.12.4 — 2026-12-18

### 🚀 Features

- Move project rules into a folder (`49d2786`)
- Pin the agent skills in a lockfile (`4de8b55`)
- Rate a change by its decisions, not its size (`efd0a19`)
- Let the rules win over memory (`38df0a4`)
- Install the tools from their lock alone (`877e227`)
- Merge the template's skills into the project's lock (`d3e1bf4`)
- Follow the skills into their category folders (`eced735`)

### 🚜 Refactor

- Name the agent skills install in setup (`98cf78b`)
- Name the update script by what it reinstalls (`bfce368`)

### 📚 Documentation

- Lay out the generated readme by topic (`f38ffbc`)

## 2026.12.3 — 2026-12-16

### 🐛 Bug Fixes

- Let snapshot tests check rendering (`24dc007`)

### 🚜 Refactor

- Drop the rules that retell openspec (`dcda832`)
- State each workflow rule once (`ace719e`)

## 2026.12.2 — 2026-12-14

### 🚀 Features

- Match a change's rigor to its risk (`afbed40`)
- Group capabilities under domains (`87a1f1e`)
- Archive a change through the archive skill (`fab6e0c`)
- Catch spec drift with validate hooks, explore and verify (`1ac2227`)
- Retire a capability only by its declared flag (`bb76849`)
- Name a capability for a behavior, not its look (`d577607`)
- Strip implementation from a spec before splitting it (`f7b582e`)
- Check an observed relation in a scenario, not coordinates (`e678f91`)
- Test behavior, not rendering (`c289bc6`)
- Refuse unit values and window sizes in specs (`c2822c7`)
- Deny edits to the generated openspec skills (`9aa1cec`)
- Scope the code rules to godot and c# sources (`347d368`)
- Hold a commit message to its subject alone (`fe4bd69`)
- Ask whether the project has a user interface (`d3ed55d`)
- Pin zensical on a python of its own (`a36869a`)
- Build a docs site with zensical (`113bb8f`)
- Check the docs site before each commit (`63ff331`)
- Run the docs site through mise tasks (`eff9e5e`)
- Say what docs/ keeps and how a page is written (`578aa8d`)
- Keep docs/ in step with each change (`47bf592`)
- Read the engineering rule where no code is open (`9e67384`)
- Write every openspec workflow skill via mise task (`1267d7d`)
- Follow openspec's current docs and validate every change (`2965bae`)
- Ask whether the project lives on github (`569589e`)
- Add a theme toggle that starts on the system's (`1f0db77`)
- Plan each change in its turn, on a branch of its own (`70ae099`)
- Plan a reported bug on a bugfix branch (`a2fe17a`)

### 🐛 Bug Fixes

- Name OpenSpec workflows by their Claude Code skills (`7c62c8b`)
- Drop the deny rule for a path OpenSpec does not write (`989766d`)
- Load the engineering rule only with the code (`4b9fc11`)
- Load every rule in every session (`13526ea`)
- Drop the domain grouping of capabilities (`657a446`)
- Rewrite the openspec skills on copier update (`340e55e`)
- Settle the rules that contradict each other (`2bfdfcd`)
- Keep ui wording out of a project without one (`703a8ad`)
- Stop an update with unresolved conflicts before the skills (`35a2081`)
- Leave an enclosing repository alone when generating into it (`998980e`)
- Rewrite the hooks after an update (`eed3076`)
- Restore the agent skills from their lockfile, for claude code alone (`04690e9`)
- Keep the session off the copier answers and the openspec config (`fa0c250`)
- Ask a format's link only of configs and tasks (`972020d`)
- Let a project rule override a template rule (`3a350dc`)
- Turn off the skills cli's telemetry too (`a06b0a1`)
- Write every openspec artifact in american english (`bacc9ea`)
- Relink skills an older project copied (`7d5e208`)

### 🚜 Refactor

- Render tool versions from one registry (`ee3a0dd`)
- Keep only domain facts in the openspec context (`fc76f89`)
- Move the code rules into a path-scoped claude rule (`0638660`)
- Leave what a linter counts to the linter's config (`b7409e4`)
- Keep only constraints in planning and implementation (`3e7c44f`)
- Leave commit-msg checks to the hooks (`495f4d7`)
- [**breaking**] Move the process into rules the template owns (`5f6c7e4`)
- Give the language rule a file of its own (`e6a27d9`)
- Stop importing openspec/config.yaml (`608836c`)
- Rename check-workflow to workflow:check (`3a6c157`)
- Name the rules by their activity (`a30309f`)
- Make names, indents and headings consistent (`cad709d`)
- Regenerate the openspec skills from the template side (`0b71b97`)
- Name the rules by what they hold (`3288560`)
- Keep the openspec rules short, as its docs ask (`a9c560e`)

### 📚 Documentation

- Keep copier update within the argument limit (`0beca5d`)
- Make the session read a tool's docs before using it (`f14fec1`)
- Plan and build a change in one session and branch (`0de6fce`)
- Plan a poor-payback finding only with the operator's yes (`37fa7af`)
- Point the readme workflow at claude.md (`e2b5ca4`)
- List the hooks in a table and keep their reasons in prek.toml (`7ae7d6c`)
- Frame the generated readme by github's questions (`5874c60`)
- Keep only first-reader lines in the readme (`85313c1`)
- Add getting started for a fresh clone (`3d256fd`)
- Point the readme hooks at prek.toml, drop the table (`3786f2d`)
- Start a session at the repository or worktree root (`6e4bdfa`)
- Break prose at semantic boundaries (`cc32af3`)
- Name models by their aliases (`e316a6b`)
- Describe the reader by role, not by person (`2265b38`)
- Name an openspec workflow by its id (`2fb5d9a`)
- Keep behavior in specs and only terms in docs/ (`80b1f2c`)
- Drop the docs/ check before an archive (`6f2c857`)
- Define the rules instead of listing them (`1ea9664`)
- Say what a model recalls is never a source (`021d12a`)
- Follow clean and hexagonal architecture (`7961dd3`)
- Bring the readme in line with the template (`0a2c01d`)

### 🏗️ Build & CI

- Move to mise 2026.12.8 and lockfile v5 (`e733918`)

### ⚙️ Miscellaneous Tasks

- Bump openspec to 2.3.0 (`09ba67a`)
- Open configs with a link to their docs, drop retold comments (`405f954`)
- Require copier 9.19.1 (`b23b0d9`)
- Sort the pinned tools (`eff4246`)
- Drop the jinja suffix from claude.md (`6445ed7`)

### 🎨 Styling

- Indent shell scripts by two spaces and split them into steps (`008e906`)
- Follow the opening docs link with a blank line (`8d63a32`)

## 2026.12.1 — 2026-12-08

### 🚀 Features

- Keep design values out of specs and assumptions out of tasks (`4133ec1`)
- Read a type's role from the pattern's official guide (`04e258c`)

### ⚙️ Miscellaneous Tasks

- Drop the strike list (`2bd7fcd`)

## 2026.12.0 — 2026-12-05

### 🚀 Features

- Let the word to finish stand for the review (`5bcb249`)
- Settle questions by official sources (`7d6efa7`)
- Bind every agent by the project's rules (`9c75916`)
- Keep expected and actual apart in tests (`96d95f6`)
- Work through the JetBrains IDE's MCP server (`b2e7e4e`)
- Check new type names in the design (`4a42247`)

### 📚 Documentation

- Restructure the readme, contributing and security (`55dd364`)
- Check a change against the working tree (`3490b69`)

## 2026.11.0 — 2026-11-28

### 🚀 Features

- Add the template skeleton (`eb2843b`)
- Add the editorconfig (`f08a00b`)
- Set up git-flow (`2f405a0`)
- Add the prek hooks (`05cf62f`)
- Set up openspec (`7b8e299`)
- Ask for the title and description (`46ddbd3`)
- Set up the project on generation (`f373442`)
- Publish each release with its changelog (`6378d70`)

### 📚 Documentation

- Explain how to use the template (`6235727`)
- Add security and contributing (`0e5c980`)

### 🏗️ Build & CI

- Run the generated project's checks (`04721f1`)

### ⚙️ Miscellaneous Tasks

- Pin copier (`8005d39`)
