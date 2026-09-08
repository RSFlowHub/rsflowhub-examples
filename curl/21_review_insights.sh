#!/usr/bin/env bash
# RSFlowHub AI API Example: Customer Review Actionable Insights
# Endpoint: POST /api/v1/ai/review-insights

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Review Insights API..."

curl -s -X POST "$BASE_URL/ai/review-insights" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "reviews": [
      {"text": "The UI is clean and modern, but lack of dark mode hurts my eyes during late night coding.", "rating": 4},
      {"text": "API response time is blazing fast. Migrated 10k users in under an hour without a glitch.", "rating": 5},
      {"text": "Billing invoices do not display our company VAT tax ID. Accounting is complaining.", "rating": 2}
    ],
    "context": "B2B Developer Infrastructure Platform"
  }' | (command -v jq >/dev/null && jq . || cat)
