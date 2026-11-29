# Contributing

Thanks for helping. A few rules keep this plugin safe for everyone who installs it.

## The rules

1. **Method, never personal content.** Skills describe how to work with zodiacOS in general. No
   names, places, figures, accounts, or anything about a real person's life or work.
2. **Proposals, not actions.** Skills never tell Claude to change a user's workspace without the
   user's confirmation, never to message anyone, and never to execute money.
3. **Records, not advice.** The money skill never recommends investments or trades.
4. **Plain words.** Short sentences, concrete steps, no filler.

## Before you open a pull request

```sh
claude plugin validate . --strict
claude plugin validate ./plugins/zodiacos --strict
npx -y markdownlint-cli2@0.18.1 "**/*.md"
```

CI runs the same, plus a secret scan. Use the pull request template, keep each PR to one change,
and add a line under `[Unreleased]` in [CHANGELOG.md](CHANGELOG.md).

## Conduct

Everyone here follows the [code of conduct](CODE_OF_CONDUCT.md).
