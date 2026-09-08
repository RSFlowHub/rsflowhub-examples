#!/usr/bin/env bash
# RSFlowHub AI API Example: Content & Copy Generation
# Endpoint: POST /api/v1/ai/content-generation

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Content Generation API..."

curl -s -X POST "$BASE_URL/ai/content-generation" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "prompt": "Write an engaging LinkedIn product launch announcement for RSFlowHub developer AI APIs.",
    "tone": "professional",
    "format": "linkedin_post",
    "audience": "software engineers and CTOs"
  }' | (command -v jq >/dev/null && jq . || cat)
