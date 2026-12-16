#!/usr/bin/env bash
# Generate an image with OpenAI (model gpt-image-2) and save it as PNG.
# Usage: bash .claude/skills/gpt-image-gen/generate.sh "<prompt>" <output-path>.png [size] [quality]
# Needs curl. Uses jq when present, otherwise Python for JSON building and base64 decoding.
# The model is gpt-image-2 on purpose. Do not change it.
set -euo pipefail

PROMPT="${1:?usage: generate.sh \"<prompt>\" <output.png> [size] [quality]}"
OUT="${2:?usage: generate.sh \"<prompt>\" <output.png> [size] [quality]}"
SIZE="${3:-1024x1024}"
QUALITY="${4:-medium}"
MODEL="gpt-image-2"   # Do not replace. Errors come from the key or the parameters, not the model name.

fail() { echo "ERROR: $*" >&2; exit 1; }

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "$SCRIPT_DIR/../../.." && pwd)"

# --- API key: environment first, then .env in the project root ---
if [ -z "${OPENAI_API_KEY:-}" ] && [ -f "$PROJECT_ROOT/.env" ]; then
  OPENAI_API_KEY="$(grep -E '^[[:space:]]*OPENAI_API_KEY[[:space:]]*=' "$PROJECT_ROOT/.env" | tail -n1 \
    | sed -E 's/^[^=]*=[[:space:]]*//; s/[[:space:]]*$//; s/\r$//; s/^"(.*)"$/\1/; s/^'"'"'(.*)'"'"'$/\1/')"
fi
[ -n "${OPENAI_API_KEY:-}" ] || fail "OPENAI_API_KEY is empty. Paste your key into $PROJECT_ROOT/.env (OPENAI_API_KEY=sk-...)."

# --- Pick a Python for the fallback ---
PY=""
for c in python3 python; do
  if command -v "$c" >/dev/null 2>&1 && "$c" -c "import sys" >/dev/null 2>&1; then PY="$c"; break; fi
done
HAVE_JQ=0; command -v jq >/dev/null 2>&1 && HAVE_JQ=1
[ "$HAVE_JQ" = 1 ] || [ -n "$PY" ] || fail "Neither jq nor Python is available."

mkdir -p "$(dirname "$OUT")"
TMP="$(mktemp)"; PAYLOAD="$(mktemp)"
trap 'rm -f "$TMP" "$PAYLOAD"' EXIT

# --- Build the JSON payload safely (quotes in the prompt must not break JSON) ---
if [ "$HAVE_JQ" = 1 ]; then
  jq -n --arg model "$MODEL" --arg prompt "$PROMPT" --arg size "$SIZE" --arg quality "$QUALITY" \
    '{model:$model, prompt:$prompt, size:$size, quality:$quality, output_format:"png"}' > "$PAYLOAD"
else
  "$PY" -c 'import json,sys; print(json.dumps({"model":sys.argv[1],"prompt":sys.argv[2],"size":sys.argv[3],"quality":sys.argv[4],"output_format":"png"}))' \
    "$MODEL" "$PROMPT" "$SIZE" "$QUALITY" > "$PAYLOAD"
fi

# --- Call the API ---
HTTP_CODE="$(curl -sS -X POST "https://api.openai.com/v1/images/generations" \
  -H "Authorization: Bearer $OPENAI_API_KEY" \
  -H "Content-Type: application/json" \
  --data-binary "@$PAYLOAD" \
  -o "$TMP" -w '%{http_code}')" || fail "curl failed."

if [ "$HTTP_CODE" != "200" ]; then
  if [ "$HAVE_JQ" = 1 ]; then MSG="$(jq -r '.error.message // empty' "$TMP" 2>/dev/null || true)"
  else MSG="$("$PY" -c 'import json,sys; print(json.load(open(sys.argv[1])).get("error",{}).get("message",""))' "$TMP" 2>/dev/null || true)"; fi
  fail "OpenAI API call failed (model $MODEL). HTTP $HTTP_CODE: ${MSG:-$(head -c 500 "$TMP")}"
fi

# --- Decode: jq + base64, or Python as a fallback ---
if [ "$HAVE_JQ" = 1 ] && command -v base64 >/dev/null 2>&1; then
  jq -e -r '.data[0].b64_json // empty' "$TMP" >/dev/null 2>&1 || fail "No b64_json in the API response: $(head -c 500 "$TMP")"
  jq -r '.data[0].b64_json' "$TMP" | base64 --decode > "$OUT"
else
  "$PY" -c 'import json,base64,sys; d=json.load(open(sys.argv[1])); open(sys.argv[2],"wb").write(base64.b64decode(d["data"][0]["b64_json"]))' "$TMP" "$OUT"
fi

# --- Verify ---
[ -s "$OUT" ] || fail "File is empty or missing: $OUT"
echo "OK: $OUT ($(wc -c < "$OUT" | tr -d ' ') bytes)"
