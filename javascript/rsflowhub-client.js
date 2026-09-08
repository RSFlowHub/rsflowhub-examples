/**
 * RSFlowHub JavaScript / Node.js Client Wrapper
 * Zero external dependencies (uses Node.js 18+ native fetch)
 */

const fs = require('fs');
const path = require('path');

// Simple zero-dependency .env loader fallback
function loadEnv() {
  const envPath = path.resolve(process.cwd(), '.env');
  if (fs.existsSync(envPath)) {
    const lines = fs.readFileSync(envPath, 'utf8').split('\n');
    for (const line of lines) {
      const match = line.match(/^\s*([\w.-]+)\s*=\s*(.*)?\s*$/);
      if (match) {
        const key = match[1];
        let val = match[2] || '';
        val = val.trim().replace(/^['"]|['"]$/g, '');
        if (!process.env[key]) {
          process.env[key] = val;
        }
      }
    }
  }
}

loadEnv();

class RSFlowHubError extends Error {
  constructor(message, statusCode, errorCode, details = {}) {
    super(message);
    this.name = 'RSFlowHubError';
    this.statusCode = statusCode;
    this.errorCode = errorCode;
    this.details = details;
  }
}

class RSFlowHubClient {
  constructor(options = {}) {
    this.apiKey = options.apiKey || process.env.RSFLOWHUB_API_KEY;
    if (!this.apiKey) {
      throw new Error(
        'RSFlowHub API key is missing. Pass it to constructor { apiKey: "..." } or set RSFLOWHUB_API_KEY.'
      );
    }

    this.baseUrl = (options.baseUrl || process.env.RSFLOWHUB_BASE_URL || 'https://rsflowhub.com/api/v1').replace(/\/+$/, '');
    this.timeoutMs = options.timeoutMs || 30000;
  }

  async request(method, endpoint, body = null, queryParams = null) {
    let cleanEndpoint = endpoint.replace(/^\/+/, '');
    if (!cleanEndpoint.startsWith('v1/') && !this.baseUrl.includes('v1')) {
      cleanEndpoint = `v1/${cleanEndpoint}`;
    }

    let url = `${this.baseUrl}/${cleanEndpoint}`;
    if (queryParams && Object.keys(queryParams).length > 0) {
      const search = new URLSearchParams(queryParams).toString();
      url += `?${search}`;
    }

    const headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      'X-API-Key': this.apiKey,
      'User-Agent': 'rsflowhub-js-examples/1.0',
    };

    const controller = new AbortController();
    const timeoutId = setTimeout(() => controller.abort(), this.timeoutMs);

    try {
      const response = await fetch(url, {
        method: method.toUpperCase(),
        headers,
        body: body ? JSON.stringify(body) : undefined,
        signal: controller.signal,
      });

      clearTimeout(timeoutId);

      const json = await response.json().catch(() => null);

      if (!response.ok || !json?.success) {
        const errObj = json?.error || {};
        const errCode = errObj.code || json?.error_code || `HTTP_${response.status}`;
        const message = errObj.message || json?.message || `Request failed with status ${response.status}`;
        const details = errObj.details || json?.details || {};
        throw new RSFlowHubError(message, response.status, errCode, details);
      }

      return json;
    } catch (err) {
      clearTimeout(timeoutId);
      if (err instanceof RSFlowHubError) throw err;
      if (err.name === 'AbortError') {
        throw new RSFlowHubError(`Request timed out after ${this.timeoutMs}ms`, 408, 'REQUEST_TIMEOUT');
      }
      throw new RSFlowHubError(err.message, 500, 'CLIENT_REQUEST_ERROR');
    }
  }

  // Chat Completion (POST /ai/chat)
  chat(message, options = {}) {
    return this.request('POST', 'ai/chat', {
      message,
      system_prompt: options.systemPrompt || options.system_prompt,
      conversation: options.conversation,
    });
  }

  // Multilingual Translation (POST /ai/translation)
  translate(text, options = {}) {
    const payload = { text, tone: options.tone || 'professional' };
    if (options.targetLanguages || options.target_languages) {
      payload.target_languages = options.targetLanguages || options.target_languages;
    } else if (options.targetLanguage || options.target_language) {
      payload.target_language = options.targetLanguage || options.target_language;
      payload.translate = true;
    }
    return this.request('POST', 'ai/translation', payload);
  }

  // Sentiment Analysis (POST /ai/sentiment-analysis)
  sentiment(text, aspects = []) {
    return this.request('POST', 'ai/sentiment-analysis', {
      text,
      aspects: aspects.length ? aspects : undefined,
    });
  }

  // Text Summarization (POST /ai/text-summarize)
  summarize(text, options = {}) {
    return this.request('POST', 'ai/text-summarize', {
      text,
      length: options.length || 'short',
      format: options.format || 'bullet_points',
    });
  }

  // Structured JSON Extractor (POST /ai/json-extractor)
  extractJson(text, schema, customInstructions = null) {
    const payload = { text, schema };
    if (customInstructions) payload.custom_instructions = customInstructions;
    return this.request('POST', 'ai/json-extractor', payload);
  }

  // Spam Detection (POST /ai/spam-detection)
  spamDetection(text, options = {}) {
    return this.request('POST', 'ai/spam-detection', {
      text,
      content_type: options.contentType || options.content_type || 'general',
      strictness: options.strictness || 'medium',
    });
  }

  // Search Query Parse (POST /ai/search-query-parse)
  parseSearch(query, schema = null, context = null) {
    const payload = { query };
    if (schema) payload.schema = schema;
    if (context) payload.context = context;
    return this.request('POST', 'ai/search-query-parse', payload);
  }

  // Intent Detection (POST /ai/intent-detection)
  intentDetection(text, options = {}) {
    const payload = { text };
    if (options.intentTypes || options.intent_types) payload.intent_types = options.intentTypes || options.intent_types;
    if (options.intentEntities || options.intent_entities) payload.intent_entities = options.intentEntities || options.intent_entities;
    return this.request('POST', 'ai/intent-detection', payload);
  }

  // Grammar Fix (POST /ai/grammar-fix)
  grammarFix(text, options = {}) {
    return this.request('POST', 'ai/grammar-fix', {
      text,
      tone: options.tone || 'professional',
      dialect: options.dialect || 'US',
      return_explanations: options.returnExplanations ?? true,
    });
  }

  // PII Redaction (POST /ai/pii-redaction)
  piiRedaction(text, redactTypes = null) {
    return this.request('POST', 'ai/pii-redaction', {
      text,
      redact_types: redactTypes || ['names', 'emails', 'phones', 'ssn'],
      redaction_style: 'placeholder',
      return_entities: true,
    });
  }

  // Comment Analyze (POST /ai/comment-analyze)
  commentAnalyze(comment, platform = 'general', businessContext = null) {
    const payload = { comment, platform };
    if (businessContext) payload.business_context = businessContext;
    return this.request('POST', 'ai/comment-analyze', payload);
  }

  // Comment Reply (POST /ai/comment-reply)
  commentReply(comment, options = {}) {
    const payload = { comment, tone: options.tone || 'friendly' };
    if (options.businessName || options.business_name) {
      payload.business_name = options.businessName || options.business_name;
    }
    return this.request('POST', 'ai/comment-reply', payload);
  }

  // Comment Moderation (POST /ai/comment-moderate)
  moderateComment(comment, platform = 'general') {
    return this.request('POST', 'ai/comment-moderate', {
      comment,
      platform,
    });
  }

  // Email Analyze (POST /ai/email-analyze)
  emailAnalyze(emailContent, options = {}) {
    const payload = { email_content: emailContent };
    if (options.subject) payload.subject = options.subject;
    if (options.allowedCategories || options.allowed_categories) {
      payload.allowed_categories = options.allowedCategories || options.allowed_categories;
    }
    return this.request('POST', 'ai/email-analyze', payload);
  }

  // Email Reply Generator (POST /ai/email-reply)
  emailReply(emailText, options = {}) {
    const payload = { email_text: emailText, tone: options.tone || 'professional' };
    if (options.senderName || options.sender_name) payload.sender_name = options.senderName || options.sender_name;
    if (options.rules) payload.rules = options.rules;
    return this.request('POST', 'ai/email-reply', payload);
  }

  // Email Workflow Routing (POST /ai/email-workflow)
  emailWorkflow(emailContent, options = {}) {
    const payload = { email_content: emailContent };
    if (options.subject) payload.subject = options.subject;
    if (options.allowedActions || options.allowed_actions) {
      payload.allowed_actions = options.allowedActions || options.allowed_actions;
    }
    if (options.allowedDepartments || options.allowed_departments) {
      payload.allowed_departments = options.allowedDepartments || options.allowed_departments;
    }
    return this.request('POST', 'ai/email-workflow', payload);
  }

  // Review Analyze (POST /ai/review-analyze)
  reviewAnalyze(review, options = {}) {
    const payload = { review };
    if (options.rating !== undefined) payload.rating = options.rating;
    if (options.context) payload.context = options.context;
    return this.request('POST', 'ai/review-analyze', payload);
  }

  // Review Summary (POST /ai/review-summary)
  reviewSummary(reviews) {
    return this.request('POST', 'ai/review-summary', { reviews });
  }

  // Review Reply Generator (POST /ai/review-reply)
  reviewReply(review, options = {}) {
    const payload = { review, tone: options.tone || 'friendly' };
    if (options.rating !== undefined) payload.rating = options.rating;
    if (options.businessName || options.business_name) {
      payload.business_name = options.businessName || options.business_name;
    }
    return this.request('POST', 'ai/review-reply', payload);
  }

  // Review Insights (POST /ai/review-insights)
  reviewInsights(reviews, context = null) {
    const payload = { reviews };
    if (context) payload.context = context;
    return this.request('POST', 'ai/review-insights', payload);
  }

  // Support Ticket Analyze (POST /ai/ticket-analyze)
  ticketAnalyze(ticket, options = {}) {
    const payload = { ticket };
    if (options.subject) payload.subject = options.subject;
    if (options.customerContext || options.customer_context) {
      payload.customer_context = options.customerContext || options.customer_context;
    }
    return this.request('POST', 'ai/ticket-analyze', payload);
  }

  // Support Ticket Reply (POST /ai/ticket-reply)
  ticketReply(ticket, options = {}) {
    const payload = { ticket, tone: options.tone || 'professional' };
    if (options.subject) payload.subject = options.subject;
    if (options.customerName || options.customer_name) {
      payload.customer_name = options.customerName || options.customer_name;
    }
    return this.request('POST', 'ai/ticket-reply', payload);
  }

  // Ticket Workflow Routing (POST /ai/ticket-workflow)
  ticketWorkflow(ticket, options = {}) {
    const payload = { ticket };
    if (options.subject) payload.subject = options.subject;
    if (options.availableDepartments || options.available_departments) {
      payload.available_departments = options.availableDepartments || options.available_departments;
    }
    return this.request('POST', 'ai/ticket-workflow', payload);
  }

  // Content Generation (POST /ai/content-generation)
  generateContent(prompt, options = {}) {
    return this.request('POST', 'ai/content-generation', {
      prompt,
      tone: options.tone || 'professional',
      format: options.format || 'paragraph',
      audience: options.audience || 'general',
    });
  }

  // Image Generation (POST /ai/image-generation)
  generateImage(prompt, size = '1024x1024') {
    return this.request('POST', 'ai/image-generation', {
      prompt,
      size,
    });
  }

  // FAQ Matcher (POST /ai/faq-match)
  faqMatch(collectionId, query, options = {}) {
    return this.request('POST', 'ai/faq-match', {
      collection_id: collectionId,
      query,
      min_confidence: options.minConfidence ?? 0.4,
      top_n: options.topN ?? 1,
    });
  }

  // Knowledge Base Grounded Q&A / RAG (POST /knowledge-bases/{id}/ask)
  askKnowledgeBase(kbId, query, maxContextItems = 3) {
    return this.request('POST', `knowledge-bases/${kbId}/ask`, {
      query,
      max_context_items: maxContextItems,
    });
  }
}

module.exports = {
  RSFlowHubClient,
  RSFlowHubError,
};
