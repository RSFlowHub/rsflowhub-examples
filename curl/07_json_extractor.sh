#!/usr/bin/env bash
# RSFlowHub AI API Example: Structured JSON Extractor
# Endpoint: POST /api/v1/ai/json-extractor

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub JSON Extractor API..."

curl -s -X POST "$BASE_URL/ai/json-extractor" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "text": "Invoice INV-2026-991 issued to Acme Corp on 2026-08-15 for 5 Cloud Licenses at $120 each. Total amount due is $600. Status: unpaid.",
    "schema": {
      "invoice_number": "string",
      "client": "string",
      "date": "YYYY-MM-DD",
      "quantity": "integer",
      "unit_price": "number",
      "total": "number",
      "paid": "boolean"
    }
  }' | (command -v jq >/dev/null && jq . || cat)
