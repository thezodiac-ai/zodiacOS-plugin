# Prompts for zodiacOS

Ready-made messages for your Claude. Each one only points Claude at the zodiacOS connector: the
steps and the words come from zodiacOS itself, through the connector's answers. None of them asks
Claude to confirm your day, seal it or close your week. Those stay your tap in zodiacOS.

## One message

Send one of these in a Claude chat with zodiacOS connected.

### Start the day

```text
Start my day in zodiacOS. Use the zodiacOS connector: call ritual_read (view: next, ritual: start), go through its cards with me one at a time, and send my answers with ritual_write (action: answer). I confirm my day in zodiacOS.
```

### Close the day

```text
Close my day in zodiacOS. Use the zodiacOS connector: call ritual_read (view: next, ritual: close), go through its cards with me one at a time, and send my answers with ritual_write (action: answer). Leave what you can't know for me. I seal my day in zodiacOS.
```

### Plan the week

```text
Plan my week in zodiacOS. Use the zodiacOS connector: call ritual_read (view: next, ritual: week), go through its cards with me one at a time, and send my answers with ritual_write (action: answer). I close my week in zodiacOS.
```

## On a schedule

On a paid Claude plan, Claude can draft the morning brief and the close for you every day, ready for
you to confirm in zodiacOS. The easiest way is zodiacOS's own Setup, then Week, then "Let your Claude
draft it": it fills in your time, your city and your latest time for you.

To write one by hand, replace each `{…}` and send it in a new Claude chat. Claude proposes a daily
task: check the time, press Schedule, then open the task, choose Run now once, and pick Allow for all
scheduled runs when Claude asks about zodiacOS. The marker (`zos:brief:v1`, `zos:close:v1`) is how
zodiacOS knows a draft came from your schedule. Keep it as it is. There is no scheduled prompt for
the week: planning it is yours.

**The morning brief.** `{latest}` is 12:00 PM, the brief's latest time.

```text
Every day at {time}, {city} time, draft my morning brief in zodiacOS.
Use the zodiacOS connector: call ritual_read (view: next, ritual: start), answer only what my record shows, and send it with ritual_write (action: answer). Put zos:brief:v1 in run.prompt on every write.
If this runs outside {time} to {latest} {city} time, stop and draft nothing.
Never confirm my day. I confirm it in zodiacOS.
```

**The close.** `{latest}` is your close's latest time in Setup, then Week (an hour before lights-out
unless you changed it).

```text
Every day at {time}, {city} time, draft my day’s close in zodiacOS.
Use the zodiacOS connector: call ritual_read (view: next, ritual: close), answer only what my record shows, and send it with ritual_write (action: answer). Leave what you can’t know for me. Put zos:close:v1 in run.prompt on every write.
If this runs outside {time} to {latest} {city} time, stop and draft nothing.
Never seal my day. I seal it in zodiacOS.
```
