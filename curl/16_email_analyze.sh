#!/usr/bin/env bash
# RSFlowHub AI API Example: Email Content, Intent & Sentiment Analysis
# Endpoint: POST /api/v1/ai/email-analyze

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Email Analyze API..."

curl -s -X POST "$BASE_URL/ai/email-analyze" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "subject": "Issue with my recent renewal invoice #INV-882",
    "email_content": "Hello, I was double charged for my Pro tier renewal this morning. Please rectify this immediately as I am very frustrated with this recurring billing glitch.",
    "allowed_categories": ["billing", "sales", "technical_support", "spam"],
    "allowed_intents": ["refund_request", "cancellation", "bug_report"]
  }' | (command -v jq >/dev/null && jq . || cat)
