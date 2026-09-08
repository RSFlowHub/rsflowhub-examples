#!/usr/bin/env bash
# RSFlowHub AI API Example: Grammar Fix & Tone Enhancement
# Endpoint: POST /api/v1/ai/grammar-fix

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Grammar Fix API..."

curl -s -X POST "$BASE_URL/ai/grammar-fix" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "text": "Yesterday I go to the meeting and he dont know where is the document files.",
    "tone": "professional",
    "dialect": "US",
    "return_explanations": true
  }' | (command -v jq >/dev/null && jq . || cat)
