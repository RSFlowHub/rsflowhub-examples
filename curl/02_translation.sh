#!/usr/bin/env bash
# RSFlowHub AI API Example: Multilingual Translation
# Endpoint: POST /api/v1/ai/translation

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Multilingual Translation API..."

curl -s -X POST "$BASE_URL/ai/translation" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "text": "Welcome to RSFlowHub. Discover high performance developer AI APIs designed for scale.",
    "target_languages": ["Spanish", "German", "French", "Japanese"],
    "tone": "professional",
    "preserve_formatting": true
  }' | (command -v jq >/dev/null && jq . || cat)
