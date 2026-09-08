#!/usr/bin/env bash
# RSFlowHub AI API Example: Account Usage & Key Diagnostics
# Endpoint: GET /api/v1/account/usage

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Account Usage API..."

curl -s -X GET "$BASE_URL/account/usage" \
  -H "Accept: application/json" \
  -H "X-API-Key: $API_KEY" | (command -v jq >/dev/null && jq . || cat)
