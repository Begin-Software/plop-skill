# plop-skill

An [agent skill](https://agentskills.io) that lets AI coding agents upload files to [plop.so](https://plop.so) and get permanent public (but unguessable) URLs.

Plop is a file hosting service — upload any file, get a permanent link. Supports custom domains and subdomain aliases.

## Install

```bash
npx skills add -g https://github.com/Begin-Software/plop-skill
```

That installs `skills/plop-upload`.

## Plugin

[plugin/](plugin) is for people who use plop in Claude or ChatGPT, and it's what both plugin directories list. Its skill uploads through plop's connector instead of `curl`. When you change how plop works, update both skills. Raise `version` in both of the plugin's `plugin.json` files with each release.
