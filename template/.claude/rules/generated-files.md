# Generated files

`permissions.deny` in `.claude/settings.json`
keeps the session from editing what is generated:
`CLAUDE.md` and the template's rules, which `copier update` rewrites,
and the OpenSpec skills;
regenerate the skills with `mise exec -- openspec update`,
run only from a global profile that keeps `verify`.
