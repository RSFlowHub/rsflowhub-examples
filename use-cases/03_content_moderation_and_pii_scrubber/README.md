# Content Moderation & PII Scrubber Pipeline 🛡️

A two-stage automated safety pipeline that scrubs sensitive personal information (PII) and blocks toxic content before saving comments to your database using RSFlowHub AI APIs.

## 💡 How It Works

```mermaid
flowchart TD
    A[Incoming User Comment] --> B[RSFlowHub Comment Moderation API]
    B --> C{Is Toxic / Spam?}
    C -- Yes --> D[🚨 Block / Flag for Admin Review]
    C -- No --> E[RSFlowHub PII Redaction API]
    E --> F[Mask Phone, Email & SSN]
    F --> G[💾 Safe DB Insert]
```

## 🚀 Running the Example

```bash
cd use-cases/03_content_moderation_and_pii_scrubber
php scrubber.php
```
