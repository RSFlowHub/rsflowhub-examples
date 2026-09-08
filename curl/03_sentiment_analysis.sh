#!/usr/bin/env bash
# RSFlowHub AI API Example: Aspect-Based Sentiment Analysis
# Endpoint: POST /api/v1/ai/sentiment-analysis

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Sentiment Analysis API..."

curl -s -X POST "$BASE_URL/ai/sentiment-analysis" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "text": "The API response time is blazing fast and docs are crystal clear, but the dashboard dark mode needs slightly better contrast.",
    "aspects": ["performance", "documentation", "ui_design"]
  }' | (command -v jq >/dev/null && jq . || cat)
