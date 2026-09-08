# RSFlowHub AI APIs — cURL & Bash Examples 🐚

Quick, dependency-free terminal scripts for testing and automating all ready-to-use RSFlowHub AI endpoints.

## 🚀 Quickstart

1. **Set your API Key and Base URL:**
   ```bash
   export RSFLOWHUB_API_KEY="rfh_live_your_actual_key_here"
   export RSFLOWHUB_BASE_URL="https://rsflowhub.com/api/v1"
   ```

2. **Make scripts executable:**
   ```bash
   chmod +x *.sh
   ```

3. **Run any script directly:**
   ```bash
   ./01_ai_chat.sh
   ./02_translation.sh
   ```

> **Tip**: Install [`jq`](https://jqlang.github.io/jq/) to pretty-print JSON responses in your terminal.

---

## 📜 Full Available Scripts Catalog (All 28+ APIs)

| Script | Endpoint | Category | Description |
| :--- | :--- | :--- | :--- |
| [`01_ai_chat.sh`](01_ai_chat.sh) | `POST /ai/chat` | Conversational | Multi-turn conversational AI completion |
| [`02_translation.sh`](02_translation.sh) | `POST /ai/translation` | Text & Language | Multilingual contextual translation |
| [`03_sentiment_analysis.sh`](03_sentiment_analysis.sh) | `POST /ai/sentiment-analysis` | Text & Language | Aspect-based sentiment analysis |
| [`04_text_summarize.sh`](04_text_summarize.sh) | `POST /ai/text-summarize` | Text & Language | Executive summaries and bullet points |
| [`05_grammar_fix.sh`](05_grammar_fix.sh) | `POST /ai/grammar-fix` | Text & Language | Tone adjustment and grammar correction |
| [`06_pii_redaction.sh`](06_pii_redaction.sh) | `POST /ai/pii-redaction` | Safety & Moderation | Redact sensitive emails, phones, SSNs |
| [`07_json_extractor.sh`](07_json_extractor.sh) | `POST /ai/json-extractor` | Data & Extraction | Unstructured text to typed JSON schema |
| [`08_spam_detection.sh`](08_spam_detection.sh) | `POST /ai/spam-detection` | Safety & Moderation | Detect spam, phishing, and scam copy |
| [`09_search_query_parse.sh`](09_search_query_parse.sh) | `POST /ai/search-query-parse` | Data & Extraction | Extract structured database search filters |
| [`10_review_analyze.sh`](10_review_analyze.sh) | `POST /ai/review-analyze` | Customer Reviews | Review sentiment, key topics, and rating |
| [`11_comment_reply.sh`](11_comment_reply.sh) | `POST /ai/comment-reply` | Social Media | Smart social media comment replies |
| [`12_ticket_workflow.sh`](12_ticket_workflow.sh) | `POST /ai/ticket-workflow` | Customer Support | Next action, priority, and department route |
| [`13_intent_detection.sh`](13_intent_detection.sh) | `POST /ai/intent-detection` | Text & Language | Customer intent and entity recognition |
| [`14_comment_analyze.sh`](14_comment_analyze.sh) | `POST /ai/comment-analyze` | Social Media | Comment sentiment, tone, and action priority |
| [`15_comment_moderate.sh`](15_comment_moderate.sh) | `POST /ai/comment-moderate` | Social Media | Automated toxic comment filter and moderation |
| [`16_email_analyze.sh`](16_email_analyze.sh) | `POST /ai/email-analyze` | Email Automation | Content, urgency, category, and intent analysis |
| [`17_email_reply.sh`](17_email_reply.sh) | `POST /ai/email-reply` | Email Automation | Professional, context-aware email replies |
| [`18_email_workflow.sh`](18_email_workflow.sh) | `POST /ai/email-workflow` | Email Automation | Auto-routing and workflow decision engine |
| [`19_review_summary.sh`](19_review_summary.sh) | `POST /ai/review-summary` | Customer Reviews | Batch review summary and pros/cons extractor |
| [`20_review_reply.sh`](20_review_reply.sh) | `POST /ai/review-reply` | Customer Reviews | Professional Google & Amazon review replies |
| [`21_review_insights.sh`](21_review_insights.sh) | `POST /ai/review-insights` | Customer Reviews | Actionable business recommendations & topics |
| [`22_ticket_analyze.sh`](22_ticket_analyze.sh) | `POST /ai/ticket-analyze` | Customer Support | Helpdesk ticket classification and urgency |
| [`23_ticket_reply.sh`](23_ticket_reply.sh) | `POST /ai/ticket-reply` | Customer Support | Context-appropriate support ticket replies |
| [`24_content_generation.sh`](24_content_generation.sh) | `POST /ai/content-generation` | Content Generation | Long-form articles, copy, and social posts |
| [`25_image_generation.sh`](25_image_generation.sh) | `POST /ai/image-generation` | Vision & Image | Generate images from natural language prompts |
| [`26_faq_collections.sh`](26_faq_collections.sh) | `POST /ai/faq-collections` | FAQ & RAG | Manage FAQ collections for semantic matching |
| [`27_faq_match.sh`](27_faq_match.sh) | `POST /ai/faq-match` | FAQ & RAG | Hybrid vector-similarity FAQ matcher |
| [`28_knowledge_bases.sh`](28_knowledge_bases.sh) | `POST /knowledge-bases` | FAQ & RAG | Index documents & perform grounded vector RAG |
| [`29_chatbots.sh`](29_chatbots.sh) | `POST /chatbots` | Conversational | Support chatbots with connected knowledge bases |
| [`30_account_usage.sh`](30_account_usage.sh) | `GET /account/usage` | Account & Usage | Retrieve real-time credit & usage statistics |
