#!/usr/bin/env bash
# RSFlowHub AI API Example: Customer Review Sentiment & Topic Analysis
# Endpoint: POST /api/v1/ai/review-analyze

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Review Analyze API..."

curl -s -X POST "$BASE_URL/ai/review-analyze" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "review": "The battery life on this laptop is incredible, lasting over 14 hours! However, the webcam quality is quite grainy in low light.",
    "rating": 4,
    "context": "Ultrabook PC Review"
  }' | (command -v jq >/dev/null && jq . || cat)
