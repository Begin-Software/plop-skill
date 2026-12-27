---
name: plop
description: Puts a file online at plop.so and returns a link, or changes a file already there without changing its link. Use when the user says "plop" or wants to share, publish, host or get a link to a file such as a page, report, image, PDF or video. Also use to list or delete the user's plops.
---

# plop

Anyone with the link can open a plop. If the file holds secrets or private data, ask the user before uploading it.

## Upload

How depends on where the file is:

- **Text you wrote**, like HTML or Markdown. Call `upload_file` with the whole file as `content`.
- **A file in ChatGPT, or in Codex if `file` takes a path**. Call `upload_file` with it as `file`.
- **A file on disk anywhere else**, like an image, PDF, video or finished report. Call `create_upload_link`, then send the file to the link it returns. The answer to that has the file's public link.

The extension in `filename` decides how the link opens. HTML, Markdown, JSON, TXT, SVG, PNG, JPEG, GIF, WebP, PDF, MP4, WebM, MP3 and WAV open in the browser. Others download, like CSV, HEIC, MOV and most code files. If the user wants people to see one of those, convert it or put it in an HTML page. A file can be up to 100 MB.

Set `supporting` to `true` for a file that's only there for another one, like an image a page loads or the data behind a report. Use `false` for a file the user will open or share.

Give the user the file's link from the response. It never changes.

If you can't send the file, because the app blocks plop.so or the file isn't on your disk, send short text as `content` instead. For anything else, give the user the upload link. It opens a page where they choose the file and get its public link. If you made the file, give them that too, so they have it to choose. Tell them the upload link works for 20 minutes. If you need the public link afterwards, call `list_plops` with `include_supporting`. The newest upload is first, under the name of the file they chose. Don't redraw or rebuild the file so that you can send it as text.

In a Claude chat, the user can skip that page next time. On a paid plan, they or their admin add plop.so under Settings > Capabilities > Allowed websites.

## Update

To change something already uploaded, upload the whole new file the same way, with its link as `alias`. The link stays the same and shows the new version.

Do this whenever you revise a file you uploaded. Upload without `alias` only for a separate file. If you don't have the link, find it with `list_plops`.

## Named links

Only when the user asks for a readable link, set `alias` to `/path` for their plop.so address, or `example.com/path` for a domain they've already added to plop. If a plop is already at that name, this updates it. People could guess a name, so for anything private keep the random link. Give the user the named link from the response.

## List and delete

`list_plops` leaves out supporting files unless you set `include_supporting`.

`delete_plop` takes the 10 characters at the end of a plop's random link, not its name. It removes every version and can't be undone, so confirm with the user first unless they just asked for that exact file to be deleted.

## HTML pages

plop blocks some things that work when you open the file locally, and the page shows no error:

- Scripts, stylesheets and fonts from most other sites. These work: cdnjs, jsDelivr, unpkg, `cdn.tailwindcss.com`, `code.jquery.com`, `cdn.plot.ly` and Google Fonts. Put anything else inline.
- Requests to other sites, even the ones above. Put data inline. Plotly maps stay blank, because Plotly fetches the map shapes itself.
- Scripts that run code from a string, which Alpine and Vue need for templates written in the page. Vega needs it too, unless you pass `{ast: true}` to `vegaEmbed`.
- Iframes of other sites and web workers made from blobs.

Images, video and audio work from any `https:` or `data:` URL. Relative links to local files don't work, because each upload is a single file. Upload an image first, with `supporting` set to `true`, and use its link in the page.
