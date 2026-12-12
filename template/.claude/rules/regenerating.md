# Regenerating

`permissions.deny` in `.claude/settings.json`
keeps the session from editing what is generated:
`CLAUDE.md` and the template's rules, which `copier update` rewrites,
and the OpenSpec skills;
regenerate the skills with `mise run skills:openspec:regenerate`,
which writes every workflow whatever the global OpenSpec profile;
`openspec update` would cut them back to that profile.
