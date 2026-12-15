# zodiacOS

Plan and run your day in [zodiacOS](https://zodiacos.app) from Claude. This plugin adds the zodiacOS
connector and one short skill that tells Claude what zodiacOS is and where to start. Claude then reads
and changes your tasks, calendar, pillars, habits, notes and money records through the connector, on
the account you approve when you sign in.

## Use it

In Claude Code:

```text
/plugin marketplace add thezodiac-ai/zodiacOS-plugin
/plugin install zodiacos@zodiacos
```

On claude.ai and the desktop app, install it from the plugin directory once it is listed. After you install it, connect zodiacOS from the plugin's Connectors tab and sign in. Then ask Claude
"plan my day", "close my day", "plan my week" or "check my money". Ready-made messages are in
[PROMPTS.md](https://github.com/thezodiac-ai/zodiacOS-plugin/blob/main/PROMPTS.md).

## What it sends

The plugin holds instructions only. Claude reads and writes your zodiacOS workspace through the
connector at `https://my.zodiacos.app/api/mcp`; every change it makes is logged with its run and can be
undone in the app. Money is records only: nothing here moves money or places an order.

Licensed under [MIT](LICENSE).
