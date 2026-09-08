#!/usr/bin/env bash
# RSFlowHub AI API Example: Long Document Text Summarization
# Endpoint: POST /api/v1/ai/text-summarize

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Text Summarization API..."

curl -s -X POST "$BASE_URL/ai/text-summarize" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "text": "RSFlowHub is an AI API infrastructure platform designed to bridge developer applications with large language models seamlessly. By offering ready-to-use microservice endpoints for tasks like sentiment analysis, natural language search parsing, translation, and structured data extraction, developers avoid the complexities of model fine-tuning, prompt drift, token pricing math, and upstream rate limits. With unified credit wallets and multi-provider failover, RSFlowHub guarantees high reliability for production workloads.",
    "length": "short",
    "format": "bullet_points",
    "target_audience": "executives"
  }' | (command -v jq >/dev/null && jq . || cat)
