# zodiacOS for Claude

Plan and run your day in [zodiacOS](https://zodiacos.app) from Claude. The plugin connects Claude to
your zodiacOS workspace and teaches it the zodiacOS way of working: it proposes, you confirm, and
nothing changes until you do.

> **Status: in development.** The connector it points at opens with zodiacOS's first release, and
> the plugin is listed after that; [CHANGELOG.md](CHANGELOG.md) will say when.

## What it holds

- **The connector** (`.mcp.json`): one remote server, `https://my.zodiacos.app/api/mcp`. You sign in
  with your zodiacOS account the first time.
- **One short skill**, `zodiacos`: what zodiacOS is, how to connect, that for the day, the week or
  money Claude starts with the connector's `method_read`, and the safety facts. zodiacOS's own
  guidance comes from the connector, with your data, never from this repository.

## What you can do with it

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

On claude.ai and the desktop app, install it from the plugin directory once it is listed, then
connect zodiacOS from the plugin's Connectors tab. Skills need Code execution and file creation
turned on in Claude's settings. You need a zodiacOS account.

## Without the plugin

- **Claude Free:** add the connector alone (Settings, then Connectors, add a custom connector with
  `https://my.zodiacos.app/api/mcp`), then paste [the project block](fallback/project-block.md) into a
  Claude project's instructions and talk to zodiacOS inside that project.
- **A paid plan without the directory** (some Team and Enterprise setups): upload
  [the skill file](fallback/zodiacos-skill.zip) in Customize, then Skills, and add the connector.

Both carry the plugin's skill word for word (`scripts/fallback.sh` builds them, and CI checks them).

## Prompts

[PROMPTS.md](PROMPTS.md) has one-message prompts to start the day, close the day and plan the week,
and the two prompts for a Claude scheduled task that drafts the morning brief and the close. Each one
only points Claude at the connector.

## Privacy

The plugin holds only instructions. Your workspace stays in zodiacOS, and Claude reads it through
the zodiacOS connector on the account you approve. The privacy policy is published on
zodiacos.app before the first release.

## Repository layout

```text
.claude-plugin/marketplace.json   this repo as a plugin marketplace
plugins/zodiacos/                 the plugin
  .claude-plugin/plugin.json      its manifest
  .mcp.json                       the zodiacOS connector
  skills/zodiacos/SKILL.md        the one short skill
  README.md, LICENSE
fallback/                         the skill file and the project block, built from the skill
PROMPTS.md                        one-message and scheduled prompts
scripts/fallback.sh               builds and checks the fallback
```

## Contributing and security

See [CONTRIBUTING.md](CONTRIBUTING.md). Report a vulnerability privately as described in
[SECURITY.md](SECURITY.md), never in a public issue. Licensed under [MIT](LICENSE).
