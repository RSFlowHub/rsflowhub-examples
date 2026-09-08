#!/usr/bin/env bash
# RSFlowHub AI API Example: Professional Email Reply Generator
# Endpoint: POST /api/v1/ai/email-reply

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Email Reply API..."

curl -s -X POST "$BASE_URL/ai/email-reply" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "email_text": "Hi, I was charged $49 on my credit card even though I cancelled my account yesterday. Please refund this charge immediately.",
    "sender_name": "Sarah Connor",
    "recipient_name": "RSFlowHub Billing Care",
    "tone": "professional",
    "rules": [
      "Be empathetic and reassuring.",
      "Inform them that cancellations made within 48 hours are automatically eligible for an instant reversal.",
      "Ask them to confirm the last 4 digits of the card used."
    ]
  }' | (command -v jq >/dev/null && jq . || cat)
