#!/usr/bin/env bash
# RSFlowHub AI API Example: Support Chatbots API
# Endpoint: POST /api/v1/chatbots

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Chatbots API..."

curl -s -X POST "$BASE_URL/chatbots" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "name": "E-Commerce Support Assistant",
    "mode": "support",
    "description": "Customer support chatbot assisting buyers with order tracking and return requests."
  }' | (command -v jq >/dev/null && jq . || cat)
