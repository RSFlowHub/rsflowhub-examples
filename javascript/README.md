# RSFlowHub AI APIs — JavaScript & Node.js Examples ⚡

Clean, modern Node.js (v18+) examples using native `fetch` (zero required npm dependencies) for the RSFlowHub Developer AI Platform.

## 🚀 Quickstart

1. **Navigate to the directory:**
   ```bash
   cd javascript
   ```

2. **Configure your API Key:**
   ```bash
   cp .env.example .env
   ```
   Open `.env` and paste your RSFlowHub API Key (`rfh_live_...`).

3. **Run any script directly:**
   ```bash
   node 01_quickstart.js
   node 02_chat_completion.js
   ```

---

## 📦 Client SDK Wrapper (`rsflowhub-client.js`)

This directory includes a clean zero-dependency client module that you can copy-paste or import directly into your Node.js or browser backend:

```javascript
const { RSFlowHubClient } = require('./rsflowhub-client');

const client = new RSFlowHubClient({ apiKey: 'rfh_live_...' });

// Chat Completion
const chat = await client.chat('Explain event-driven architecture.');
console.log(chat.data.result);

// E-Commerce Search Query Parsing
const filters = await client.parseSearch('black winter jacket under $100');
console.log(filters.data);
```

---

## 📜 Example Scripts

| Script | Purpose | Description |
| :--- | :--- | :--- |
| [`01_quickstart.js`](01_quickstart.js) | Minimal Hello World | Raw Node 18 native `fetch` call without dependencies |
| [`02_chat_completion.js`](02_chat_completion.js) | Chatbot Assistant | Maintains conversation history and system instructions |
| [`03_content_generation.js`](03_content_generation.js) | Copywriting Engine | Generates marketing copy and social media posts |
| [`04_sentiment_analysis.js`](04_sentiment_analysis.js) | Customer Feedback | Aspect-based sentiment analysis on user reviews |
| [`05_ecommerce_search_parser.js`](05_ecommerce_search_parser.js) | Intelligent Search | Parses natural-language search into database filters |
| [`06_social_comment_moderator.js`](06_social_comment_moderator.js) | Automated Moderation | Detects hate speech, toxicity, and phishing |
