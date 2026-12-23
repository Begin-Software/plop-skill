# Domains

```bash
# List
curl -s https://plop.so/api/domains -H "Authorization: Bearer $TOKEN"

# Add ($5/month). Adding one again makes Cloudflare recheck it.
curl -s -X POST https://plop.so/api/domains \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"hostname":"example.com"}'

# Remove
curl -s -X DELETE https://plop.so/api/domains \
  -H "Authorization: Bearer $TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"hostname":"example.com"}'
```

If the domain is not paid for, Add returns only `checkout_url`. Give the user that link. After they pay, the domain shows up in List by itself.

Otherwise Add and List return each domain's `status`, plus the one DNS `record` it needs (a CNAME to plop.so). If the user's DNS is on Cloudflare, the record must be DNS only. The domain goes live by itself once the record is visible, and `errors` says what is still wrong. A root domain like example.com only works if the DNS provider allows a CNAME there. Cloudflare does.

An `inactive` domain is not set up, usually because its subscription ended. Add it again to bring it back with its aliases.

Removing a domain ends its subscription right away, with no refund, and deletes the aliases on it. Confirm with the user first. The plops stay at their plop.so URLs.
