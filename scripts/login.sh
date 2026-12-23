#!/bin/sh
# Signs in to plop.so through the browser and saves the token to ~/.plop/config.json.
# Never prints the token, so it stays out of the agent's transcript.
set -eu

api=https://plop.so/api/auth/device
post() { curl -sS "$1" -H "Content-Type: application/json" -d "$2"; }

code=$(post "$api/code" '{"client_id":"plop-cli","scope":"openid"}')
device_code=$(printf %s "$code" | jq -r '.device_code // empty')
if [ -z "$device_code" ]; then
  echo "Could not start login: $code" >&2
  exit 1
fi
url=$(printf %s "$code" | jq -r .verification_uri_complete)
interval=$(printf %s "$code" | jq -r '.interval // 5')
deadline=$(($(date +%s) + $(printf %s "$code" | jq -r '.expires_in // 1800')))

echo "Approve the login at $url"
if command -v open >/dev/null; then open "$url"
elif command -v xdg-open >/dev/null; then xdg-open "$url" >/dev/null 2>&1 &
fi

while [ "$(date +%s)" -lt "$deadline" ]; do
  sleep "$interval"
  reply=$(post "$api/token" "{\"client_id\":\"plop-cli\",\"grant_type\":\"urn:ietf:params:oauth:grant-type:device_code\",\"device_code\":\"$device_code\"}")
  if printf %s "$reply" | jq -e '.access_token // .token' >/dev/null; then
    umask 077
    mkdir -p ~/.plop
    rm -f ~/.plop/config.json
    # The plop CLI reads this file too, and expects expires_at in milliseconds.
    printf %s "$reply" | jq '{access_token: (.access_token // .token), expires_at: ((now + (.expires_in // 86400)) * 1000 | floor)}' > ~/.plop/config.json
    echo "Logged in."
    exit 0
  fi
  case $(printf %s "$reply" | jq -r .error) in
    authorization_pending) ;;
    slow_down) interval=$((interval + 5)) ;;
    *) echo "Login failed: $reply" >&2; exit 1 ;;
  esac
done
echo "The login link expired. Run this again." >&2
exit 1
