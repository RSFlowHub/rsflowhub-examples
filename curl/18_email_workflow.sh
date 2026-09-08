#!/usr/bin/env bash
# RSFlowHub AI API Example: Email Automation & Workflow Routing
# Endpoint: POST /api/v1/ai/email-workflow

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Email Workflow API..."

curl -s -X POST "$BASE_URL/ai/email-workflow" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "subject": "Inquiry regarding Enterprise SSO and SLA guarantees",
    "email_content": "We are evaluating RSFlowHub for our fintech platform with 10M daily requests. Do you provide SAML SSO, dedicated VPC endpoints, and 99.99% SLA?",
    "allowed_actions": ["reply", "forward", "escalate", "archive"],
    "allowed_departments": ["sales", "enterprise_support", "billing", "security"],
    "workflow_first": true
  }' | (command -v jq >/dev/null && jq . || cat)
