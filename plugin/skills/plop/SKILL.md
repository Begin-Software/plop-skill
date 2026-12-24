---
name: plop
description: Puts a text file online at plop.so and returns a link, or changes a file already there without changing its link. Use when the user says "plop" or wants to share, publish, host or get a link to a page, report or other text file such as HTML, Markdown or SVG. Also use to list or delete the user's plops.
---

# plop

Anyone with the link can open a plop. If the file holds secrets or private data, ask the user before uploading it.

## Upload

Call `upload_file` with the whole file as `content`. The extension in `filename` decides how the link opens. HTML, Markdown, SVG, JSON and TXT open in the browser. CSV and most code files download, so if the user wants people to read one, put it in an HTML page.

Set `supporting` to `true` for a file that's only there for another one, like a stylesheet a page loads or the data behind a report. Use `false` for a file the user will open or share.

Give the user the link from the response. It never changes.

The tool only takes text. For an image, PDF, video or other binary file, tell the user they can upload it at https://plop.so/plops.

## Update

To change something already uploaded, call `upload_file` with its link as `alias` and the whole new file as `content`. The link stays the same and shows the new version.

Do this whenever you revise a file you uploaded. Upload without `alias` only for a separate file. If you don't have the link, find it with `list_plops`.

## Named links

Only when the user asks for a readable link, set `alias` to `/path` for their plop.so address, or `example.com/path` for a domain they've already added to plop. If a plop is already at that name, this updates it. People could guess a name, so for anything private keep the random link. The response has two links. Give the user the named one.

## List and delete

`list_plops` leaves out supporting files unless you set `include_supporting`.

`delete_plop` takes the 10 characters at the end of a plop's random link, not its name. It removes every version and can't be undone, so confirm with the user first unless they just asked for that exact file to be deleted.

## HTML pages

plop blocks some things that work when you open the file locally, and the page shows no error:

- Scripts, stylesheets and fonts from other sites, including CDNs and Google Fonts. Put scripts and CSS inline.
- Fonts embedded as `data:` URLs. Use system fonts.
- Requests to other sites, iframes of other sites, scripts that run code from a string, and web workers made from blobs.

Images, video and audio work from any `https:` or `data:` URL. Relative links to local files don't work, because each upload is a single file.
