#!/usr/bin/env bash
# RSFlowHub AI API Example: Personally Identifiable Information (PII) Redaction
# Endpoint: POST /api/v1/ai/pii-redaction

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub PII Redaction API..."

curl -s -X POST "$BASE_URL/ai/pii-redaction" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "text": "Hello support, my name is Jane Doe. You can reach me at jane.doe@acme.corp or +1 (555) 234-5678. My billing SSN is 123-45-6789.",
    "redact_types": ["names", "emails", "phones", "ssn"],
    "redaction_style": "placeholder",
    "return_entities": true
  }' | (command -v jq >/dev/null && jq . || cat)
