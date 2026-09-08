#!/usr/bin/env bash
# RSFlowHub AI API Example: Customer Review Reply Generator
# Endpoint: POST /api/v1/ai/review-reply

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Review Reply API..."

curl -s -X POST "$BASE_URL/ai/review-reply" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "review": "The software is remarkably fast and easy to setup, but the missing CSV export button was disappointing.",
    "rating": 3,
    "business_name": "DataFlow Analytics",
    "customer_name": "Marcus",
    "tone": "empathetic",
    "instructions": "Thank them warmly, let them know CSV export is rolling out in next Tuesday release, and offer an early beta access link."
  }' | (command -v jq >/dev/null && jq . || cat)
