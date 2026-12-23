# Subdomains and custom domains

Set `TOKEN` in the same command as each `curl`, as in SKILL.md.

## Claim a subdomain

Free, and needed before the first upload. Every file the user uploads goes on `myname.plop.so`. 3 to 30 lowercase letters, numbers or hyphens.

```bash
curl -sS https://plop.so/api/claim -H "Authorization: Bearer $TOKEN" -d '{"username":"myname"}'
```

## Add a custom domain

$5/month per domain. Run the same command again to recheck a domain that isn't working.

```bash
curl -sS https://plop.so/api/domains -H "Authorization: Bearer $TOKEN" -d '{"hostname":"example.com"}'
```

1. If the response has `checkout_url`, the domain isn't paid for. Give the user the link and let them pay.
2. After they pay, run the command again. It returns the DNS `record` to add, a CNAME to `plop.so`.
3. Have the user add the record. On Cloudflare it must be DNS only. A root domain like `example.com` needs a DNS provider that allows a CNAME there, as Cloudflare does.
4. List domains until `status` is `active`. `errors` says what is still wrong. They can be left over from before the DNS change, so recheck before acting on them.

## List domains

```bash
curl -sS https://plop.so/api/domains -H "Authorization: Bearer $TOKEN"
```

`inactive` means the domain isn't set up, usually because its subscription ended. Adding it again brings back its links.

## Remove a custom domain

This ends its subscription right away with no refund, and deletes the named links on it. Confirm with the user first. The plops stay at their `username.plop.so` URLs.

```bash
curl -sS -X DELETE https://plop.so/api/domains -H "Authorization: Bearer $TOKEN" -d '{"hostname":"example.com"}'
```
