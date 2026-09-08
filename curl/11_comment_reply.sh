#!/usr/bin/env bash
# RSFlowHub AI API Example: Social Media Comment Reply Generator
# Endpoint: POST /api/v1/ai/comment-reply

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Comment Reply API..."

curl -s -X POST "$BASE_URL/ai/comment-reply" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "comment": "Does this mechanical keyboard support hot-swappable switches?",
    "business_name": "KeyTech Studio",
    "business_context": "We sell premium mechanical keyboards. All our keyboards support 3-pin and 5-pin hot-swap switches.",
    "platform": "Instagram",
    "tone": "friendly",
    "instructions": "Be welcoming and include a link or mention to check our switch customization guide."
  }' | (command -v jq >/dev/null && jq . || cat)
