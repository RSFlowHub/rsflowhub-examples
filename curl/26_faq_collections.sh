#!/usr/bin/env bash
# RSFlowHub AI API Example: Manage FAQ Collections
# Endpoint: POST /api/v1/ai/faq-collections

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub FAQ Collections API..."

curl -s -X POST "$BASE_URL/ai/faq-collections" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "name": "Platform Billing & API FAQs",
    "faqs": [
      {
        "id": "faq_1",
        "question": "How are credits calculated for API calls?",
        "answer": "Credits are calculated using our transparent base credit rate plus token volume with zero hidden surcharge."
      },
      {
        "id": "faq_2",
        "question": "What happens if an upstream model fails?",
        "answer": "Our gateway automatically triggers multi-provider failover within 1500ms and absorbs any price difference."
      }
    ]
  }' | (command -v jq >/dev/null && jq . || cat)
