# zodiacOS for Claude

Plan and run your day in [zodiacOS](https://zodiacos.app) from Claude. The plugin connects Claude to
your zodiacOS workspace and teaches it the zodiacOS way of working: it proposes, you confirm, and
nothing changes until you do.

> **Status: in development.** The plugin is not installable yet. Its skills and connector land
> before the first release; [CHANGELOG.md](CHANGELOG.md) will say when.

## What it will do

- **Use zodiacOS:** read and change your tasks, calendar blocks, pillars, habits, notes and
  registers, and undo what Claude changed, run by run.
- **Be your assistant:** start the day, say what's next, plan or lighten a day, one decision at a
  time, from what your workspace actually shows.
- **Run the rituals:** the morning brief, the close of the day and the weekly plan.
- **Keep your money records:** where you stand against the plan you declared, with every figure's
  date. Records only: it never advises on investments and never moves money.

## Install (once released)

In Claude Code:

```text
/plugin marketplace add thezodiac-ai/zodiacOS-plugin
/plugin install zodiacos@zodiacos
```

On claude.ai and the desktop app, install it from the plugin directory once it is listed. You need
a zodiacOS account; the plugin asks you to connect it the first time.

## Privacy

The plugin holds only instructions. Your workspace stays in zodiacOS, and Claude reads it through
the zodiacOS connector on the account you approve. The privacy policy is published on
zodiacos.app before the first release.

## Repository layout

```text
.claude-plugin/marketplace.json   this repo as a plugin marketplace
plugins/zodiacos/                 the plugin
  .claude-plugin/plugin.json      its manifest
```

## Contributing and security

See [CONTRIBUTING.md](CONTRIBUTING.md). Report a vulnerability privately as described in
[SECURITY.md](SECURITY.md), never in a public issue. Licensed under [MIT](LICENSE).
