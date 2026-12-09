#!/usr/bin/env bash
set -euo pipefail
out="${RP_OUTPUT:-og.png}"
args=()
if [ -n "${RP_URL:-}" ]; then
  endpoint=screenshot
  args+=(--data-urlencode "url=$RP_URL" --data-urlencode "width=1200" --data-urlencode "height=630")
elif [ -n "${RP_TITLE:-}" ]; then
  endpoint=og
  args+=(--data-urlencode "title=$RP_TITLE")
  for pair in "subtitle=${RP_SUBTITLE:-}" "site=${RP_SITE:-}" "bg=${RP_BG:-}" "color=${RP_COLOR:-}"; do
    [ -n "${pair#*=}" ] && args+=(--data-urlencode "$pair")
  done
else
  echo "::error::Set either 'title' or 'url'"; exit 1
fi
mkdir -p "$(dirname -- "$out")"
tmp="$(mktemp)"
trap 'rm -f "$tmp"' EXIT
code=$(curl -sS --max-time 60 -G "https://renderpress.dev/v1/$endpoint" \
  -H "x-api-key: $RP_API_KEY" "${args[@]}" -o "$tmp" -w '%{http_code}')
if [ "$code" != 200 ]; then
  echo "::error::RenderPress returned HTTP $code: $(head -c 300 "$tmp")"; exit 1
fi
cp -- "$tmp" "$out"
echo "path=$out" >> "${GITHUB_OUTPUT:-/dev/null}"
echo "Wrote $out"
