# SoloAgenticDev

A workflow for one developer building software with coding agents, packaged as a Claude Code
plugin.
Purpose, pillars and the loop: `README.md`. How each step runs: `guide/`. Principles:
`docs/principles.md`.

## Working notes for Claude

- This repo is both the workflow's definition and the plugin that delivers it.
- The plugin content stays general so it can be shared. Anything specific to one developer
  (names, projects, branch names, preferences) belongs in that developer's own settings or in the
  project's own documents, never in the core.
- Skills, agents and hooks point to the README, the guide and the principles instead of restating
  them. The role texts in `templates/roles/` are the one home of the build roles' steps, because
  other agent tools read them without the README or the guide.
- Changes to the workflow are discussed and agreed with the developer before they are written.
- Verify Claude Code plugin, skill, hook and subagent details against the current documentation
  before relying on them.
