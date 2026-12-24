# plop-skill

An [agent skill](https://agentskills.io) that lets AI coding agents upload files to [plop.so](https://plop.so) and get permanent public (but unguessable) URLs.

Plop is a file hosting service — upload any file, get a permanent link. Supports custom domains and subdomain aliases.

## Install

```bash
npx skills add -g https://github.com/Begin-Software/plop-skill
```

That installs `skills/plop-upload`.

## Plugin

[plugin/](plugin) is for people who use plop in Claude or ChatGPT. Its skill uploads through plop's connector, so it needs no token on your computer. When you change how plop works, update both skills.

Claude's directory reads `plugin/` from `main`. ChatGPT's takes a ZIP, with the listing and test cases in [openai/](openai) added. Claude rejects those files, so keep them out of `plugin/`. To make the ZIP:

```bash
rm -f /tmp/plop.zip
(cd plugin && zip -r /tmp/plop.zip skills logo.svg README.md LICENSE)
(cd openai && zip -r /tmp/plop.zip .codex-plugin .mcp.json)
```

Raise `version` in both `plugin.json` files with each release.
