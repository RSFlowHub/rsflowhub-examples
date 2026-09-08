#!/usr/bin/env bash
# RSFlowHub AI API Example: E-Commerce Natural Language Search Query Parser
# Endpoint: POST /api/v1/ai/search-query-parse

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Search Query Parser API..."

curl -s -X POST "$BASE_URL/ai/search-query-parse" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "query": "running shoes for men under $100 in blue size 10 nike or adidas",
    "schema": {
      "category": {"type": "string"},
      "gender": {"type": "string"},
      "max_price": {"type": "number"},
      "color": {"type": "string"},
      "size": {"type": "string"},
      "brands": {"type": "array"}
    },
    "context": {
      "domain": "ecommerce",
      "currency": "USD"
    }
  }' | (command -v jq >/dev/null && jq . || cat)
