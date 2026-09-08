#!/usr/bin/env bash
# RSFlowHub AI API Example: Customer Review Summary & Pros/Cons Extraction
# Endpoint: POST /api/v1/ai/review-summary

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Review Summary API..."

curl -s -X POST "$BASE_URL/ai/review-summary" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "reviews": [
      "The noise cancellation on these headphones is top tier, but the earcups get warm after 2 hours.",
      "Incredible soundstage and battery lasted 30+ hours on my international flight.",
      "The companion app crashes occasionally on iOS 17 when toggling the equalizer.",
      "Best purchase of the year! Super crisp highs and punchy bass."
    ]
  }' | (command -v jq >/dev/null && jq . || cat)
