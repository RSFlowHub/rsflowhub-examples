# RSFlowHub AI APIs — Python Examples & SDK 🐍

Production-ready, type-hinted Python 3.9+ integration examples for the RSFlowHub Developer AI Platform.

## 📦 Setup & Prerequisites

1. **Clone and navigate to python directory:**
   ```bash
   cd python
   ```

2. **Create a virtual environment:**
   ```bash
   python -m venv venv
   # On Windows:
   .\venv\Scripts\activate
   # On Linux/macOS:
   source venv/bin/activate
   ```

3. **Install dependencies:**
   ```bash
   pip install -r requirements.txt
   ```

4. **Configure your API Key:**
   ```bash
   cp .env.example .env
   ```
   Open `.env` and paste your RSFlowHub API Key (`rfh_live_...`).

---

## 🚀 Reusable Client Wrapper (`rsflowhub_client.py`)

This directory includes a lightweight, zero-bloat client SDK wrapper that handles authentication, error code decoding, and payload structuring.

```python
from rsflowhub_client import RSFlowHubClient

client = RSFlowHubClient(api_key="rfh_live_...")

# Chat Completion
chat = client.chat(message="Explain GraphQL vs REST")
print(chat["data"]["result"])

# Multilingual Translation
translated = client.translate(
    text="Welcome to RSFlowHub!",
    target_languages=["Spanish", "French", "German"]
)
print(translated["data"])
```

---

## 📜 Example Scripts

| Script | Purpose | Key Features |
| :--- | :--- | :--- |
| [`01_quickstart.py`](01_quickstart.py) | 30-Second Hello World | Uses raw `requests` library without wrappers |
| [`02_chat_completion.py`](02_chat_completion.py) | Conversational Bot | Multi-turn conversation history & system prompts |
| [`03_multilingual_translation.py`](03_multilingual_translation.py) | Language Localization | Multi-language translation in a single API call |
| [`04_sentiment_and_spam_filter.py`](04_sentiment_and_spam_filter.py) | Safety & Moderation Pipeline | Chained spam detection and aspect sentiment analysis |
| [`05_structured_json_extractor.py`](05_structured_json_extractor.py) | Unstructured Data ETL | Extracts typed JSON according to defined schema |
| [`06_support_ticket_router.py`](06_support_ticket_router.py) | Helpdesk Automation | Auto-tags urgency, intent, priority & department |
| [`07_knowledge_base_search.py`](07_knowledge_base_search.py) | Vector RAG Search | Semantic search & grounded Q&A over indexed docs |

---

## 🛡️ Error Handling in Python

All client methods raise `RSFlowHubError` with structured access to HTTP status and error taxonomy:

```python
from rsflowhub_client import RSFlowHubClient, RSFlowHubError

client = RSFlowHubClient()

try:
    response = client.chat("Hello!")
except RSFlowHubError as err:
    if err.error_code == "INSUFFICIENT_CREDITS":
        print(f"Top up needed: {err.details.get('topup_url')}")
    elif err.error_code == "UNAUTHORIZED_API_KEY":
        print("Check your X-API-Key!")
    else:
        print(f"Server error: {err}")
```
