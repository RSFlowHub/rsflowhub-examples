# RSFlowHub AI APIs — Official Examples, SDKs & Recipes 🚀

[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](https://opensource.org/licenses/MIT)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)
[![Platform](https://img.shields.io/badge/RSFlowHub-Platform-6366f1.svg)](https://rsflowhub.com)
[![API Docs](https://img.shields.io/badge/Docs-API%20Reference-00d26a.svg)](https://rsflowhub.com/docs)
[![iOS Swift](https://img.shields.io/badge/iOS-Swift%205.9+-FA7343.svg?logo=swift&logoColor=white)](ios-swift/)
[![Android Kotlin](https://img.shields.io/badge/Android-Kotlin%20Coroutines-7F52FF.svg?logo=kotlin&logoColor=white)](android-kotlin/)
[![Postman](https://img.shields.io/badge/Postman-Collection-orange.svg)](postman/)

> **Official open-source community repository for [RSFlowHub](https://rsflowhub.com)** — The high-performance Developer AI API Infrastructure Platform.
>
> Production-ready code snippets, client SDK wrappers, and real-world implementation recipes across **cURL**, **Python**, **JavaScript / Node.js**, **PHP**, **iOS (Swift)**, and **Android (Kotlin)**.

---

## 📑 Table of Contents

- [Why RSFlowHub?](#-why-rsflowhub)
- [Quickstart (30 Seconds)](#-quickstart-30-seconds)
- [Repository Structure](#-repository-structure)
- [Ready-to-Use APIs Catalog](#-ready-to-use-apis-catalog)
- [Languages & Frameworks](#-languages--frameworks)
  - [cURL / Shell](#curl--shell)
  - [Python](#python)
  - [JavaScript / Node.js](#javascript--nodejs)
  - [PHP](#php)
  - [iOS / Swift (SwiftUI)](#ios--swift-swiftui)
  - [Android / Kotlin (Jetpack Compose)](#android--kotlin-jetpack-compose)
- [Postman Collection](#-postman-collection)
- [Real-World Use-Case Blueprints](#-real-world-use-case-blueprints)
- [Immutable Response Envelope & Error Matrix](#-immutable-response-envelope--error-matrix)
- [Contributing](#-contributing)
- [License & Support](#-license--support)

---

## ⚡ Why RSFlowHub?

Integrating raw Large Language Models (LLMs) requires managing prompt engineering, upstream API keys, token cost math, rate-limiting, and error failovers. 

**RSFlowHub** simplifies this with **Ready-to-Use AI APIs**:
- 🔑 **Single Unified API Key**: One `X-API-Key` unlocks 28+ pre-tuned, production-hardened AI APIs.
- 📱 **Native Mobile Support**: Drop-in SDK wrappers for **Swift (iOS/macOS)** and **Kotlin (Android)**.
- 💰 **Transparent Pay-As-You-Go Credits**: Pay only for what you execute with real-time pre-auth locks and margin transparency.
- 🛡️ **Immutable Response Envelopes**: Guaranteed JSON structure (`success`, `data`, `telemetry`, `request_id`) that never breaks downstream production code.
- ⚡ **Sub-second Latency & Auto-Failover**: Multi-provider failover ensures 99.95% uptime SLA.

---

## 🏁 Quickstart (30 Seconds)

### 1. Get Your Free API Key
Sign up at [RSFlowHub](https://rsflowhub.com) and copy your API key from the [Developer Dashboard](https://rsflowhub.com/dashboard/api-keys).

### 2. Export Your Key
```bash
export RSFLOWHUB_API_KEY="rfh_live_your_actual_key_here"
export RSFLOWHUB_BASE_URL="https://rsflowhub.com/api/v1"
```

### 3. Make Your First Call (cURL)
```bash
curl -X POST "$RSFLOWHUB_BASE_URL/ai/chat" \
  -H "Content-Type: application/json" \
  -H "X-API-Key: $RSFLOWHUB_API_KEY" \
  -d '{
    "message": "Explain quantum computing in one sentence."
  }'
```

**Response (`200 OK`):**
```json
{
  "success": true,
  "request_id": "req_8f9a2b1c4d5e",
  "data": {
    "result": {
      "message": "Quantum computing uses the principles of quantum mechanics, like superposition and entanglement, to process complex data exponentially faster than classical computers."
    }
  },
  "meta": {
    "version": "v1",
    "timestamp": "2026-09-08T17:25:00.000000Z"
  }
}
```

---

## 📁 Repository Structure

```
rsflowhub-examples/
├── curl/                  # Instant shell/bash scripts for all endpoints
├── python/                # Python 3.9+ scripts & rsflowhub_client.py wrapper
├── javascript/            # Node.js (v18+) native fetch scripts & client module
├── php/                   # Modern PHP 8.x scripts & RSFlowHubClient.php wrapper
├── ios-swift/             # iOS Swift 5.9+ SDK wrapper, SwiftUI ViewModel & examples
├── android-kotlin/        # Android Kotlin Coroutines SDK wrapper & Compose ViewModel
├── postman/               # Ready-to-import Postman Collection & Environment
├── use-cases/             # Production-ready end-to-end applications:
│   ├── 01_ai_customer_support_auto_responder/
│   ├── 02_ecommerce_search_and_filter/
│   └── 03_content_moderation_and_pii_scrubber/
├── .github/               # Community issue & PR templates
├── .env.example           # Environment configuration blueprint
├── CONTRIBUTING.md        # Community contribution guide
└── LICENSE                # MIT License
```

---

## 🧩 Ready-to-Use APIs Catalog (All 28 Endpoints)

RSFlowHub provides 28 purpose-built, developer-friendly endpoints. Every endpoint has runnable code samples across cURL, Python, JavaScript/Node.js, PHP, iOS Swift, Android Kotlin, and Postman.

| # | API Name | Endpoint | Category | Base Credits | Runnable Code Examples |
| :-: | :--- | :--- | :--- | :-: | :--- |
| **1** | **Chat Completion** | `POST /api/v1/ai/chat` | Conversational | 1 | [cURL](curl/01_ai_chat.sh) • [Python](python/02_chat_completion.py) • [JS](javascript/02_chat_completion.js) • [PHP](php/02_chat_and_translation.php) • [iOS](ios-swift/01_Quickstart.swift) • [Android](android-kotlin/01_Quickstart.kt) |
| **2** | **Multilingual Translation** | `POST /api/v1/ai/translation` | Text & Language | 1 | [cURL](curl/02_translation.sh) • [Python](python/03_multilingual_translation.py) • [PHP](php/02_chat_and_translation.php) • [iOS](ios-swift/03_TranslationAndSentiment.swift) |
| **3** | **Aspect Sentiment Analysis** | `POST /api/v1/ai/sentiment-analysis` | Text & Language | 1 | [cURL](curl/03_sentiment_analysis.sh) • [Python](python/04_sentiment_and_spam_filter.py) • [JS](javascript/04_sentiment_analysis.js) • [Android](android-kotlin/03_ReviewAndFeedbackAnalyzer.kt) |
| **4** | **Text Summarization** | `POST /api/v1/ai/text-summarize` | Text & Language | 1 | [cURL](curl/04_text_summarize.sh) • [Python](python/01_quickstart.py) • [JS](javascript/rsflowhub-client.js) • [PHP](php/RSFlowHubClient.php) |
| **5** | **Grammar Fix & Polish** | `POST /api/v1/ai/grammar-fix` | Text & Language | 1 | [cURL](curl/05_grammar_fix.sh) • [PHP](php/03_pii_redaction_and_grammar.php) • [Python](python/rsflowhub_client.py) |
| **6** | **PII Redaction & Anonymizer** | `POST /api/v1/ai/pii-redaction` | Safety & Moderation | 1 | [cURL](curl/06_pii_redaction.sh) • [PHP](php/03_pii_redaction_and_grammar.php) • [iOS](ios-swift/RSFlowHubClient.swift) • [Android](android-kotlin/RSFlowHubClient.kt) |
| **7** | **Structured JSON Extractor** | `POST /api/v1/ai/json-extractor` | Data & Extraction | 2 | [cURL](curl/07_json_extractor.sh) • [Python](python/05_structured_json_extractor.py) • [JS](javascript/rsflowhub-client.js) |
| **8** | **Spam & Phishing Detection** | `POST /api/v1/ai/spam-detection` | Safety & Moderation | 2 | [cURL](curl/08_spam_detection.sh) • [Python](python/04_sentiment_and_spam_filter.py) |
| **9** | **Search Query Parser** | `POST /api/v1/ai/search-query-parse` | Data & Extraction | 3 | [cURL](curl/09_search_query_parse.sh) • [JS](javascript/05_ecommerce_search_parser.js) • [Python](python/rsflowhub_client.py) |
| **10** | **Intent Detection** | `POST /api/v1/ai/intent-detection` | Text & Language | 1 | [cURL](curl/10_intent_detection.sh) • [Python](python/rsflowhub_client.py) • [JS](javascript/rsflowhub-client.js) • [PHP](php/RSFlowHubClient.php) |
| **11** | **Social Comment Analysis** | `POST /api/v1/ai/comment-analyze` | Social & Community | 2 | [cURL](curl/11_comment_analyze.sh) • [Python](python/rsflowhub_client.py) • [PHP](php/RSFlowHubClient.php) |
| **12** | **Social Comment Reply** | `POST /api/v1/ai/comment-reply` | Social & Community | 2 | [cURL](curl/12_comment_reply.sh) • [JS](javascript/06_social_comment_moderator.js) • [Python](python/rsflowhub_client.py) |
| **13** | **Social Comment Moderation** | `POST /api/v1/ai/comment-moderate` | Safety & Moderation | 2 | [cURL](curl/13_comment_moderate.sh) • [JS](javascript/06_social_comment_moderator.js) • [iOS](ios-swift/RSFlowHubClient.swift) |
| **14** | **Email Analysis & Intent** | `POST /api/v1/ai/email-analyze` | Email Automation | 2 | [cURL](curl/14_email_analyze.sh) • [Python](python/rsflowhub_client.py) • [Use Case](use-cases/01_ai_customer_support_auto_responder/) |
| **15** | **Email Reply Generator** | `POST /api/v1/ai/email-reply` | Email Automation | 2 | [cURL](curl/15_email_reply.sh) • [Python](python/rsflowhub_client.py) • [Use Case](use-cases/01_ai_customer_support_auto_responder/) |
| **16** | **Email Workflow Routing** | `POST /api/v1/ai/email-workflow` | Email Automation | 3 | [cURL](curl/16_email_workflow.sh) • [Python](python/rsflowhub_client.py) • [PHP](php/RSFlowHubClient.php) |
| **17** | **Review Sentiment Analysis** | `POST /api/v1/ai/review-analyze` | Customer Reviews | 3 | [cURL](curl/17_review_analyze.sh) • [PHP](php/04_customer_review_insights.php) • [Android](android-kotlin/03_ReviewAndFeedbackAnalyzer.kt) |
| **18** | **Batch Review Summary** | `POST /api/v1/ai/review-summary` | Customer Reviews | 2 | [cURL](curl/18_review_summary.sh) • [Python](python/rsflowhub_client.py) • [PHP](php/RSFlowHubClient.php) |
| **19** | **Review Reply Generator** | `POST /api/v1/ai/review-reply` | Customer Reviews | 2 | [cURL](curl/19_review_reply.sh) • [PHP](php/04_customer_review_insights.php) • [JS](javascript/rsflowhub-client.js) |
| **20** | **Customer Review Insights** | `POST /api/v1/ai/review-insights` | Customer Reviews | 3 | [cURL](curl/20_review_insights.sh) • [Python](python/rsflowhub_client.py) • [PHP](php/RSFlowHubClient.php) |
| **21** | **Support Ticket Analysis** | `POST /api/v1/ai/ticket-analyze` | Customer Support | 2 | [cURL](curl/21_ticket_analyze.sh) • [Python](python/06_support_ticket_router.py) • [PHP](php/RSFlowHubClient.php) |
| **22** | **Support Ticket Reply** | `POST /api/v1/ai/ticket-reply` | Customer Support | 2 | [cURL](curl/22_ticket_reply.sh) • [Python](python/rsflowhub_client.py) • [JS](javascript/rsflowhub-client.js) |
| **23** | **Ticket Workflow Routing** | `POST /api/v1/ai/ticket-workflow` | Customer Support | 3 | [cURL](curl/23_ticket_workflow.sh) • [Python](python/06_support_ticket_router.py) • [PHP](php/05_support_ticket_workflow.php) • [iOS](ios-swift/RSFlowHubClient.swift) • [Android](android-kotlin/RSFlowHubClient.kt) |
| **24** | **Content Generation** | `POST /api/v1/ai/content-generation` | Content & Copy | 2 | [cURL](curl/24_content_generation.sh) • [Python](python/rsflowhub_client.py) • [JS](javascript/rsflowhub-client.js) • [PHP](php/RSFlowHubClient.php) |
| **25** | **AI Image Generation** | `POST /api/v1/ai/image-generation` | Vision & Image | 5 | [cURL](curl/25_image_generation.sh) • [Python](python/rsflowhub_client.py) • [PHP](php/RSFlowHubClient.php) |
| **26** | **FAQ Matcher** | `POST /api/v1/ai/faq-match` | FAQ & Chatbots | 1 | [cURL](curl/26_faq_match.sh) • [Python](python/rsflowhub_client.py) • [JS](javascript/rsflowhub-client.js) |
| **27** | **Knowledge Base RAG Q&A** | `POST /api/v1/knowledge-bases/{id}/ask` | FAQ & RAG | 3 | [cURL](curl/27_knowledge_base_ask.sh) • [Python](python/07_knowledge_base_search.py) • [PHP](php/RSFlowHubClient.php) |
| **28** | **Account Usage & Credits** | `GET /api/v1/account/usage` | Account & Usage | 0 | [cURL](curl/30_account_usage.sh) • [Python](python/rsflowhub_client.py) |

---

## 💻 Languages & Frameworks

### cURL / Shell
Fast, dependency-free terminal scripts with auto-formatted JSON output using `jq`.
- 📁 Browse the [curl/](curl/) directory.
- Run any script directly:
  ```bash
  chmod +x curl/*.sh
  ./curl/01_ai_chat.sh
  ```

### Python
Idiomatic Python 3.9+ code using `requests`. Includes an optional lightweight client wrapper `rsflowhub_client.py`.
- 📁 Browse the [python/](python/) directory.
- Setup:
  ```bash
  cd python
  pip install -r requirements.txt
  cp .env.example .env
  python 01_quickstart.py
  ```

### JavaScript / Node.js
Modern Node.js (v18+) examples using native `fetch` (zero external dependencies).
- 📁 Browse the [javascript/](javascript/) directory.
- Setup:
  ```bash
  cd javascript
  cp .env.example .env
  node 01_quickstart.js
  ```

### PHP
Modern PHP 8.x examples using standard `curl_init` or Guzzle. Includes a reusable `RSFlowHubClient.php` wrapper.
- 📁 Browse the [php/](php/) directory.
- Setup:
  ```bash
  cd php
  cp .env.example .env
  php 01_quickstart.php
  ```

### iOS / Swift (SwiftUI)
Native Swift 5.9+ SDK wrapper using `URLSession`, `async`/`await`, and `Codable`. Includes a drop-in **SwiftUI `ChatViewModel`**.
- 📁 Browse the [ios-swift/](ios-swift/) directory.
- Quick snippet:
  ```swift
  let client = RSFlowHubClient(apiKey: "rfh_live_...")
  let response = try await client.chat(message: "Explain SwiftUI StateObject")
  print(response.data.result)
  ```

### Android / Kotlin (Jetpack Compose)
Native Kotlin SDK wrapper using **Kotlin Coroutines (`suspend`)** and zero third-party dependencies. Includes a **Jetpack Compose `ChatViewModel`** with `StateFlow`.
- 📁 Browse the [android-kotlin/](android-kotlin/) directory.
- Quick snippet:
  ```kotlin
  val client = RSFlowHubClient(apiKey = "rfh_live_...")
  val reply = client.chat(message = "Explain Android WorkManager")
  println(reply)
  ```

---

## 📮 Postman Collection

Test all RSFlowHub endpoints without writing a single line of code!
- Ready-to-import collection: [`postman/RSFlowHub_API_Collection.json`](postman/RSFlowHub_API_Collection.json)
- Environment file: [`postman/RSFlowHub_Environment.json`](postman/RSFlowHub_Environment.json)
- Quick guide: [Postman Setup Guide](postman/README.md)

---

## 🏗️ Real-World Use-Case Blueprints

Ready-to-deploy mini-applications solving real business workflows:

1. **[AI Customer Support Auto-Responder (Python)](use-cases/01_ai_customer_support_auto_responder/)**
   - Ingests incoming customer tickets or emails.
   - Categorizes priority and intent.
   - Generates empathetic, brand-aligned draft replies automatically.

2. **[E-Commerce Natural Language Search Parser (Node.js)](use-cases/02_ecommerce_search_and_filter/)**
   - Converts conversational search queries (e.g. *"lightweight noise-cancelling headphones under $150 in white"*) into clean, structured SQL/Elasticsearch database filters.

3. **[Toxic Content Moderation & PII Scrubber (PHP)](use-cases/03_content_moderation_and_pii_scrubber/)**
   - Validates user-generated comments or forum posts.
   - Scrubs sensitive emails/phone numbers/SSNs.
   - Flags toxic content or spam before database storage.

---

## 🛡️ Immutable Response Envelope & Error Matrix

RSFlowHub strictly adheres to immutable response envelopes so your production code never breaks.

### Standard Success Envelope (`200 OK`)
```json
{
  "success": true,
  "request_id": "req_1234567890ab",
  "data": {
    "result": {
      "message": "AI generated completion or extracted structured output..."
    }
  },
  "meta": {
    "version": "v1",
    "timestamp": "2026-09-08T17:25:00.000000Z"
  }
}
```

### Standard Error Response (`4xx / 5xx`)
```json
{
  "success": false,
  "request_id": "req_err_9876543210cd",
  "error": {
    "code": "INSUFFICIENT_CREDITS",
    "message": "Your account does not have enough credits to perform this request. Upgrade or recharge.",
    "details": {
      "required_credits": 2,
      "current_balance": 0
    }
  },
  "meta": {
    "version": "v1",
    "timestamp": "2026-09-08T17:25:00.000000Z"
  }
}
```

### Common Error Codes

| Status Code | Error Code | Description |
| :---: | :--- | :--- |
| `401` | `API_KEY_MISSING` | No API key was provided in the `X-API-Key` request header or body. |
| `401` | `INVALID_API_KEY` | The provided key doesn't exist, is inactive, expired, or revoked. |
| `401` | `UNAUTHORIZED` | General authorization failure. Missing valid API context. |
| `402` | `INSUFFICIENT_CREDITS` | Wallet balance is lower than required credits for this endpoint. |
| `404` | `ENDPOINT_NOT_FOUND` | The requested API endpoint does not exist. |
| `415` | `UNSUPPORTED_MEDIA_TYPE` | Unsupported media type. Please send `Content-Type: application/json`. |
| `422` | `VALIDATION_ERROR` | Request payload failed validation. Check `error.details` for field errors. |
| `429` | `RATE_LIMIT_EXCEEDED` | Request rate limit exceeded within current 1-minute window. |
| `500` | `INTERNAL_SERVER_ERROR` | Unexpected platform error. Safe to retry with exponential backoff. |
| `503` | `AI_PROVIDER_ERROR` | Upstream AI engine timed out or unreachable. Zero credits are deducted. |

---

## 🤝 Contributing

We love contributions! Please read our [Contributing Guide](CONTRIBUTING.md) to learn how to add new examples, language snippets, or use cases.

---

## 📄 License & Links

- **License**: Released under the permissive [MIT License](LICENSE).
- **Official Website**: [https://rsflowhub.com](https://rsflowhub.com)
- **Interactive API Playground**: [https://rsflowhub.com/apis](https://rsflowhub.com/apis)
- **Documentation**: [https://rsflowhub.com/docs](https://rsflowhub.com/docs)
- **Account & API Keys**: [https://rsflowhub.com/dashboard/api-keys](https://rsflowhub.com/dashboard/api-keys)
