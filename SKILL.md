---
name: plop-upload
description: Upload files to plop.so and get public (but unguessable) URLs. Use when sharing files, uploading to plop, or getting a public link.
---

# Plop API

All endpoints require `Authorization: Bearer $TOKEN`. Get token: `TOKEN=$(jq -r '.access_token' ~/.plop/config.json)`

## Login (if no token or expired)

1. Request device code:

```bash
curl -s -X POST https://plop.so/api/auth/device/code \
  -H "Content-Type: application/json" \
  -d '{"client_id":"plop-cli","scope":"openid"}'
```

Response has `verification_uri_complete`, `user_code`, `device_code`, and `interval`.

2. Open `verification_uri_complete` in the user's browser with `open` (macOS) or `xdg-open` (Linux). Then poll for token:

```bash
curl -s -X POST https://plop.so/api/auth/device/token \
  -H "Content-Type: application/json" \
  -d '{"client_id":"plop-cli","grant_type":"urn:ietf:params:oauth:grant-type:device_code","device_code":"DEVICE_CODE"}'
```

Poll every `interval` seconds until response has `access_token` or `token`. Save to `~/.plop/config.json` as `{"access_token":"...","expires_at":...}`.

## Upload

```bash
curl -s -X POST https://plop.so/upload \
  -H "Authorization: Bearer $TOKEN" \
  -F "file=@path/to/file" \
  -F "alias=ccar.se/optional-path"
```

`alias` is optional. Every upload gets a random permanent URL, returned as `url`. To also give it a name, pass `/path` (user's subdomain), `domain.com/path`, or `sub.plop.so/path`, returned as `alias_url`.

## Update

Upload with `alias` set to the plop's URL, random (`https://plop.so/q7x2m4k9p1`) or named. The URL stays the same and serves the new version. When revising something you already uploaded, update it instead of making a new plop.

Response JSON: `id`, `version`, `url`, `version_url`, and `alias_url` if named. Any URL plus `@N` serves version N, e.g. `https://plop.so/q7x2m4k9p1@1`.

## Other operations (read the relevant file when needed)

- **claim.md** — Claim a username subdomain (username.plop.so)
- **domains.md** — List, add, recheck, remove custom domains
