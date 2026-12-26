---
name: plop-upload
description: Uploads a file to plop.so and returns a public link, or updates a file already there without changing its link. Use when the user wants to share, publish, host or get a link to a file such as an HTML mockup, report, screenshot, PDF or video, even if they don't mention plop. Also use to revise, list or delete earlier plops, and to set up a plop subdomain or custom domain.
---

# Plop

Anyone with the link can open a plop. If the file holds secrets or private data, ask the user before uploading it.

## Upload

```bash
TOKEN=$(jq -r .access_token ~/.plop/config.json)
curl -sS https://plop.so/upload -H "Authorization: Bearer $TOKEN" -F "file=@report.html" -F "supporting=false"
```

`supporting` is required. Use `true` for a file that's only there for another one, like a font or image a page loads, a part of a bigger file, or the data behind a report. Use `false` for a file the user will open or share. Supporting files work the same but stay out of the user's file list. Each upload sets this again, so to change it, upload a new version.

Give the user `url` from the response, like `https://username.plop.so/q7x2m4k9p1`. It never changes. It uses the user's default domain.

Set `TOKEN` in the same command as `curl`, since shell variables often don't last between commands.

If the token file is missing or the response is `Unauthorized`, run `bash scripts/login.sh` from this skill's folder, then retry. It opens a browser page and waits for the user to approve, so tell them first. It can take minutes, so run it in the background if your commands time out.

If the response says to pick a username first, ask the user for one and claim it as shown in [domains.md](domains.md), then retry. It can't be changed later.

## Update

To change something already uploaded, add its full URL as `alias`. The link stays the same and shows the new version.

```bash
TOKEN=$(jq -r .access_token ~/.plop/config.json)
curl -sS https://plop.so/upload -H "Authorization: Bearer $TOKEN" -F "file=@report.html" -F "supporting=false" -F "alias=https://username.plop.so/q7x2m4k9p1"
```

Do this whenever you revise a file you uploaded. Upload without `alias` only for a separate file. If you don't have the URL, find it in the list below.

Each version also has its own random link, `version_url` in the response. Nobody can get to old versions from the plop's URL, but anyone who has a version's link can still open it. Share one only if the user asks for a link that never updates.

To find or take back an old version, see below.

## Named links

Only when the user asks for a readable link, set `alias` to `/path` for their plop subdomain, or `example.com/path` for their own domain. Give them `alias_url` from the response. If a plop is already at that name, this updates it.

To claim a subdomain, or to add, check, remove or make default a custom domain, read [domains.md](domains.md).

## List and delete

```bash
TOKEN=$(jq -r .access_token ~/.plop/config.json)
curl -sS https://plop.so/api/plops -H "Authorization: Bearer $TOKEN" | jq -r '.plops[] | select(.supporting | not) | "\(.url) v\(.version) \(.filename)"'
curl -sS -X DELETE https://plop.so/plop/q7x2m4k9p1 -H "Authorization: Bearer $TOKEN"
```

That leaves out supporting files. Drop the `select` to see them, such as when you need a font you uploaded before.

Each plop in the list has `versions`, newest first, each with its own `url`. To delete one version, use the ID at the end of that `url` in place of the plop's ID.

Deleting a plop removes every version. Neither kind of delete can be undone, so confirm with the user first.

## HTML pages

Plop blocks some things that work when you open the file locally, and the page shows no error:

- Scripts, stylesheets and fonts from most other sites. These work: cdnjs, jsDelivr, unpkg, `cdn.tailwindcss.com`, `code.jquery.com`, `cdn.plot.ly` and Google Fonts. Put anything else inline.
- `fetch` to other sites, even the ones above. Put data inline. Plotly maps stay blank, because Plotly fetches the map shapes itself.
- `eval`, which Alpine and Vue need for templates written in the page. Vega needs it too, unless you pass `{ast: true}` to `vegaEmbed`.
- Iframes of other sites and web workers made from blobs.

After uploading, open the page in a browser if you can, since these only fail once it's on plop.

Images, video and audio work from any `https:` or `data:` URL. Relative links to local files don't work, because each upload is a single file.

Add `.md` to an HTML plop's `url` to read it as Markdown, or `.html` to a Markdown plop's to show it as a page.
