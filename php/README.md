# RSFlowHub AI APIs — PHP 8.x Examples & Client Wrapper 🐘

Modern, clean PHP 8.1+ examples using native `curl` and optional `RSFlowHubClient.php` wrapper for the RSFlowHub Developer AI Platform.

## 🚀 Quickstart

1. **Navigate to the directory:**
   ```bash
   cd php
   ```

2. **Configure your API Key:**
   ```bash
   cp .env.example .env
   ```
   Open `.env` and set `RSFLOWHUB_API_KEY=rfh_live_...`.

3. **Run any script directly using the PHP CLI:**
   ```bash
   php 01_quickstart.php
   php 02_chat_and_translation.php
   ```

---

## 📦 Client Wrapper (`RSFlowHubClient.php`)

This directory provides a zero-dependency PHP client class that works across standard PHP scripts, Laravel, Symfony, WordPress, or custom frameworks:

```php
require_once __DIR__ . '/RSFlowHubClient.php';

$client = new RSFlowHubClient();

// Chat Completion
$chat = $client->chat('Explain dependency injection in PHP.');
echo $chat['data']['result'];

// PII Redaction
$clean = $client->redactPii('Customer phone is +1-555-0199 and email is john@doe.com');
echo $clean['data']['redacted_text'];
```

---

## 📜 Example Scripts

| Script | Focus Area | Description |
| :--- | :--- | :--- |
| [`01_quickstart.php`](01_quickstart.php) | Minimal Hello World | Raw PHP `curl_init` call with zero external packages |
| [`02_chat_and_translation.php`](02_chat_and_translation.php) | Language & Chat | Combines conversational chat with multilingual translation |
| [`03_pii_redaction_and_grammar.php`](03_pii_redaction_and_grammar.php) | Data Privacy & Polish | Masks sensitive info and enhances business communication |
| [`04_customer_review_insights.php`](04_customer_review_insights.php) | Reviews & Replies | Extracts review sentiment and drafts an auto-reply |
| [`05_support_ticket_workflow.php`](05_support_ticket_workflow.php) | Helpdesk Automation | Determines ticket priority, department routing, and reply |
