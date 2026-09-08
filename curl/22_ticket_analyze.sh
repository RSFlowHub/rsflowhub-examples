#!/usr/bin/env bash
# RSFlowHub AI API Example: Support Ticket Analysis
# Endpoint: POST /api/v1/ai/ticket-analyze

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Ticket Analyze API..."

curl -s -X POST "$BASE_URL/ai/ticket-analyze" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "ticket": "I am getting a 401 Unauthorized error whenever I use my newly generated secondary API key in production, but my primary key works fine.",
    "subject": "Secondary API key authentication failure in production",
    "customer_context": "Account ID #4092, Enterprise Plan active."
  }' | (command -v jq >/dev/null && jq . || cat)
