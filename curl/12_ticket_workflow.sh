#!/usr/bin/env bash
# RSFlowHub AI API Example: Customer Support Ticket Routing & Workflow
# Endpoint: POST /api/v1/ai/ticket-workflow

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Ticket Workflow API..."

curl -s -X POST "$BASE_URL/ai/ticket-workflow" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "ticket": "I was charged twice on my credit card for invoice #INV-4921 yesterday. I demand an immediate refund and cancellation of my membership!",
    "subject": "Double Charge on Credit Card",
    "customer_context": "Customer on Annual Pro Plan for 8 months. Account status active.",
    "available_departments": ["billing", "technical_support", "sales", "executive_escalation"]
  }' | (command -v jq >/dev/null && jq . || cat)
