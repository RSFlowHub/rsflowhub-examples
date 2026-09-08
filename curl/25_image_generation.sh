#!/usr/bin/env bash
# RSFlowHub AI API Example: Image Generation
# Endpoint: POST /api/v1/ai/image-generation

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Image Generation API..."

curl -s -X POST "$BASE_URL/ai/image-generation" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "prompt": "A modern futuristic developer workspace overlooking a cyberpunk skyline at dusk, cinematic lighting, ultra-detailed 8k.",
    "size": "1024x1024"
  }' | (command -v jq >/dev/null && jq . || cat)
