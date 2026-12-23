# Changelog

All notable changes to this plugin. The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and versions follow [Semantic Versioning](https://semver.org/). The version in
`plugins/zodiacos/.claude-plugin/plugin.json` is the one users are pinned to.

## [Unreleased]

### Added

- The repository: marketplace manifest, plugin manifest, licence, community files and CI.
- The plugin: the zodiacOS connector (`.mcp.json`), one short `zodiacos` skill, and the plugin's own
  README and licence.
- The fallback for Claude without the plugin: a skill file and a project block, built from the skill
  and checked in CI.
- PROMPTS.md: one-message prompts to start the day, close the day and plan the week, and the two
  scheduled prompts for the morning brief and the close.

### Changed

- The `zodiacos` skill reads the user's life record first (note_read context) beside record_read in any
  planning, close or insight conversation, and says when a piece is [OPEN] instead of filling it in.
- The repository moved to the thezodiac-ai organisation; links now point to thezodiac-ai/zodiacOS-plugin,
  and the secret scan runs the gitleaks command-line tool instead of its GitHub Action.
