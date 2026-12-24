# plop

Ask for a page, a report or a chart, or add a photo or PDF, then say "plop it". You get a link that opens in any browser. Ask for a change and the same link shows the new version.

## Try it

- "Make a one-page invitation to a picnic on Saturday and plop it."
- "Move the picnic to Sunday."
- "Plop this photo."
- "Plop this report at /report."
- "Show me my plops."
- "Delete the picnic page."

The first time, you log in to plop.so or create an account, and pick the address your links start with, like `you.plop.so`.

It works with any file up to 100 MB. Pages, PDFs and common images, video and audio open in the browser. Others, like CSV, HEIC and MOV, download.

Pages and text that Claude writes work right away. To send a photo, PDF or other file you attached to a Claude chat, you need a paid plan and one setting. Open Settings, then Capabilities, and add `plop.so` under Allowed websites. On Team and Enterprise, an admin does that. Claude Code on your computer doesn't need it. You can also upload files yourself at [plop.so](https://plop.so/plops).

## What it sends

The plugin is one skill and one connector, `https://mcp.plop.so/mcp`. It has no code of its own. To send a file you already have, Claude runs one `curl` command that uploads it to `plop.so`, with a link that takes only that file and stops working after 20 minutes.

When you ask for an upload, or a change to a file you uploaded, it sends the whole file and its name to your plop account. It also sends the link to use, if you picked or are updating one, and whether the file is only there for another file. It can list your files and delete them. It doesn't send the rest of your conversation.

Anyone with a link can open the file. Links are random, so nobody finds one unless you share it. If you pick a name like `/report`, people could guess it. plop keeps your files until you delete them. The [privacy policy](https://plop.so/privacy) has the rest.

## Help

If a link shows an old version, reload the page. If uploads fail, disconnect plop and connect it again. For anything else, read [the docs](https://plop.so/docs/mcp) or email support@plop.so.
