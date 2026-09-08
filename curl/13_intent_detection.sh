#!/usr/bin/env bash
# RSFlowHub AI API Example: Intent Detection
# Endpoint: POST /api/v1/ai/intent-detection

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Intent Detection API..."

curl -s -X POST "$BASE_URL/ai/intent-detection" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "text": "I want to cancel my subscription on web and talk to the billing team about a refund.",
    "intent_types": ["billing_support", "subscription_cancel", "technical_issue"],
    "intent_entities": {
      "subscription_cancel": ["channel", "reason"]
    }
  }' | (command -v jq >/dev/null && jq . || cat)
