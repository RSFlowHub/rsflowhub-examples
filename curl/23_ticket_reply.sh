#!/usr/bin/env bash
# RSFlowHub AI API Example: Support Ticket Reply Generator
# Endpoint: POST /api/v1/ai/ticket-reply

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Ticket Reply API..."

curl -s -X POST "$BASE_URL/ai/ticket-reply" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "ticket": "My webhook server is receiving 429 Too Many Requests errors since this morning. How can I increase our rate limit?",
    "subject": "Rate limit 429 errors on webhooks",
    "customer_name": "Elena Rostova",
    "business_name": "RSFlowHub Support",
    "tone": "professional",
    "instructions": "Explain that rate limits are governed by the subscription plan tier, and provide the direct URL to upgrade plan or contact enterprise sales."
  }' | (command -v jq >/dev/null && jq . || cat)
