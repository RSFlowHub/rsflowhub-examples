#!/usr/bin/env bash
# RSFlowHub AI API Example: Conversational Chat Completion
# Endpoint: POST /api/v1/ai/chat

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Chat Completion API..."

curl -s -X POST "$BASE_URL/ai/chat" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "message": "Give me 3 best practices for writing clean RESTful APIs.",
    "system_prompt": "You are a senior backend architect. Keep your response concise and structured."
  }' | (command -v jq >/dev/null && jq . || cat)
