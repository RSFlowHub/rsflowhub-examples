#!/usr/bin/env bash
# RSFlowHub AI API Example: Central Knowledge Bases (CRUD & Ask)
# Endpoint: POST /api/v1/knowledge-bases

API_KEY="${RSFLOWHUB_API_KEY:-rfh_live_your_api_key_here}"
BASE_URL="${RSFLOWHUB_BASE_URL:-https://rsflowhub.com/api/v1}"

echo ">> Calling RSFlowHub Knowledge Bases API..."

# 1. Create a Knowledge Base
curl -s -X POST "$BASE_URL/knowledge-bases" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $API_KEY" \
  -d '{
    "name": "Developer Engineering Docs",
    "description": "Central knowledge base containing architecture documentation, database schemas, and API guides."
  }' | (command -v jq >/dev/null && jq . || cat)
