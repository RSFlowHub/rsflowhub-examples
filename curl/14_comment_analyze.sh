#!/usr/bin/env bash
# RSFlowHub AI API Example: Social Media Comment Analysis
# Endpoint: POST /api/v1/ai/comment-analyze

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Comment Analyze API..."

curl -s -X POST "$BASE_URL/ai/comment-analyze" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "comment": "Do you ship to Mumbai? I would love to order this handcrafted leather jacket today!",
    "platform": "Instagram",
    "post_context": "Photo of our new winter leather jacket collection",
    "business_context": "We are an artisanal e-commerce shop delivering worldwide with free express shipping across India."
  }' | (command -v jq >/dev/null && jq . || cat)
