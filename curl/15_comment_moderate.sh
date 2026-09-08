#!/usr/bin/env bash
# RSFlowHub AI API Example: Social Media Comment Moderation
# Endpoint: POST /api/v1/ai/comment-moderate

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Comment Moderate API..."

curl -s -X POST "$BASE_URL/ai/comment-moderate" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "comment": "Get 10,000 free followers right now at http://cheat-followers.fake !!! Instant delivery!",
    "platform": "YouTube",
    "context": "Video tutorial on web development"
  }' | (command -v jq >/dev/null && jq . || cat)
