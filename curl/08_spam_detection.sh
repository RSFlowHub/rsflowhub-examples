#!/usr/bin/env bash
# RSFlowHub AI API Example: Spam & Phishing Detection
# Endpoint: POST /api/v1/ai/spam-detection

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Spam Detection API..."

curl -s -X POST "$BASE_URL/ai/spam-detection" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "text": "CONGRATULATIONS! You have been chosen for a free $1,000 Amazon gift card. Click bit.ly/claim-fast to verify your bank login immediately!",
    "content_type": "email",
    "strictness": "high"
  }' | (command -v jq >/dev/null && jq . || cat)
