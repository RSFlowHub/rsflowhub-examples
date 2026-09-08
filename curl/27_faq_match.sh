#!/usr/bin/env bash
# RSFlowHub AI API Example: Semantic FAQ Matcher
# Endpoint: POST /api/v1/ai/faq-match

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub FAQ Matcher API..."

curl -s -X POST "$BASE_URL/ai/faq-match" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "collection_id": 1,
    "query": "What occurs if the AI provider goes down?",
    "min_confidence": 0.4,
    "top_n": 1
  }' | (command -v jq >/dev/null && jq . || cat)
