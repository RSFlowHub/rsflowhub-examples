"""
RSFlowHub Python SDK Client
Official lightweight client wrapper for RSFlowHub AI APIs.
"""

import os
import json
from typing import Any, Dict, Optional, Union
import requests
from dotenv import load_dotenv

load_dotenv()


class RSFlowHubError(Exception):
    """Base exception for RSFlowHub API errors."""
    def __init__(self, message: str, status_code: Optional[int] = None, error_code: Optional[str] = None, details: Optional[Dict[str, Any]] = None):
        super().__init__(message)
        self.status_code = status_code
        self.error_code = error_code
        self.details = details or {}

    def __str__(self) -> str:
        return f"[{self.error_code or self.status_code or 'ERROR'}] {super().__str__()}"


class RSFlowHubClient:
    """Official lightweight Python client for RSFlowHub AI APIs."""

    def __init__(
        self,
        api_key: Optional[str] = None,
        base_url: Optional[str] = None,
        timeout: int = 30
    ):
        self.api_key = api_key or os.getenv("RSFLOWHUB_API_KEY")
        if not self.api_key:
            raise ValueError(
                "RSFlowHub API key not found. Pass it as `RSFlowHubClient(api_key='...')` "
                "or set the `RSFLOWHUB_API_KEY` environment variable."
            )

        self.base_url = (base_url or os.getenv("RSFLOWHUB_BASE_URL", "https://rsflowhub.com/api/v1")).rstrip("/")
        self.timeout = timeout
        self.session = requests.Session()
        self.session.headers.update({
            "Content-Type": "application/json",
            "Accept": "application/json",
            "X-API-Key": self.api_key,
            "User-Agent": "rsflowhub-python-examples/1.0"
        })

    def request(self, method: str, endpoint: str, data: Optional[Dict[str, Any]] = None, params: Optional[Dict[str, Any]] = None) -> Dict[str, Any]:
        """Execute HTTP request against RSFlowHub API."""
        endpoint = endpoint.lstrip("/")
        if not endpoint.startswith("v1/") and "v1" not in self.base_url:
            url = f"{self.base_url}/v1/{endpoint}"
        else:
            url = f"{self.base_url}/{endpoint}"

        try:
            resp = self.session.request(
                method=method.upper(),
                url=url,
                json=data if method.upper() in ["POST", "PUT", "PATCH"] else None,
                params=params,
                timeout=self.timeout
            )
        except requests.exceptions.RequestException as e:
            raise RSFlowHubError(f"Network error communicating with RSFlowHub: {str(e)}")

        # Parse JSON response
        try:
            res_json = resp.json()
        except ValueError:
            resp.raise_for_status()
            raise RSFlowHubError(f"Invalid non-JSON response received from server: {resp.text}", status_code=resp.status_code)

        if not resp.ok or not res_json.get("success", False):
            error_obj = res_json.get("error", {})
            error_code = error_obj.get("code") or res_json.get("error_code", f"HTTP_{resp.status_code}")
            message = error_obj.get("message") or res_json.get("message", "An unknown error occurred.")
            details = error_obj.get("details", {})
            raise RSFlowHubError(message=message, status_code=resp.status_code, error_code=error_code, details=details)

        return res_json

    def chat(self, message: str, system_prompt: Optional[str] = None, conversation: Optional[list] = None) -> Dict[str, Any]:
        """Chat Completion API (POST /ai/chat)"""
        payload: Dict[str, Any] = {"message": message}
        if system_prompt:
            payload["system_prompt"] = system_prompt
        if conversation:
            payload["conversation"] = conversation
        return self.request("POST", "ai/chat", data=payload)

    def translate(self, text: str, target_language: Optional[str] = None, target_languages: Optional[list] = None, tone: str = "professional") -> Dict[str, Any]:
        """Multilingual Translation API (POST /ai/translation)"""
        payload: Dict[str, Any] = {"text": text, "tone": tone}
        if target_languages:
            payload["target_languages"] = target_languages
        elif target_language:
            payload["target_language"] = target_language
            payload["translate"] = True
        return self.request("POST", "ai/translation", data=payload)

    def sentiment(self, text: str, aspects: Optional[list] = None) -> Dict[str, Any]:
        """Sentiment Analysis API (POST /ai/sentiment-analysis)"""
        payload: Dict[str, Any] = {"text": text}
        if aspects:
            payload["aspects"] = aspects
        return self.request("POST", "ai/sentiment-analysis", data=payload)

    def summarize(self, text: str, length: str = "short", format_type: str = "bullet_points") -> Dict[str, Any]:
        """Text Summarization API (POST /ai/text-summarize)"""
        payload = {
            "text": text,
            "length": length,
            "format": format_type
        }
        return self.request("POST", "ai/text-summarize", data=payload)

    def extract_json(self, text: str, schema: Dict[str, Any], custom_instructions: Optional[str] = None) -> Dict[str, Any]:
        """Structured JSON Extractor API (POST /ai/json-extractor)"""
        payload = {"text": text, "schema": schema}
        if custom_instructions:
            payload["custom_instructions"] = custom_instructions
        return self.request("POST", "ai/json-extractor", data=payload)

    def spam_detection(self, text: str, content_type: str = "general", strictness: str = "medium") -> Dict[str, Any]:
        """Spam Detection API (POST /ai/spam-detection)"""
        return self.request("POST", "ai/spam-detection", data={
            "text": text,
            "content_type": content_type,
            "strictness": strictness
        })

    def parse_search(self, query: str, schema: Optional[Dict[str, Any]] = None, context: Optional[Dict[str, Any]] = None) -> Dict[str, Any]:
        """Search Query Parser API (POST /ai/search-query-parse)"""
        payload: Dict[str, Any] = {"query": query}
        if schema:
            payload["schema"] = schema
        if context:
            payload["context"] = context
        return self.request("POST", "ai/search-query-parse", data=payload)

    def intent_detection(self, text: str, intent_types: Optional[list] = None, intent_entities: Optional[dict] = None) -> Dict[str, Any]:
        """Intent Detection API (POST /ai/intent-detection)"""
        payload: Dict[str, Any] = {"text": text}
        if intent_types:
            payload["intent_types"] = intent_types
        if intent_entities:
            payload["intent_entities"] = intent_entities
        return self.request("POST", "ai/intent-detection", data=payload)

    def grammar_fix(self, text: str, tone: str = "professional", dialect: str = "US", return_explanations: bool = true) -> Dict[str, Any]:
        """Grammar Fix API (POST /ai/grammar-fix)"""
        return self.request("POST", "ai/grammar-fix", data={
            "text": text,
            "tone": tone,
            "dialect": dialect,
            "return_explanations": return_explanations
        })

    def pii_redaction(self, text: str, redact_types: Optional[list] = None) -> Dict[str, Any]:
        """PII Redaction API (POST /ai/pii-redaction)"""
        return self.request("POST", "ai/pii-redaction", data={
            "text": text,
            "redact_types": redact_types or ["names", "emails", "phones", "ssn"],
            "redaction_style": "placeholder",
            "return_entities": True
        })

    def comment_analyze(self, comment: str, platform: str = "general", business_context: Optional[str] = None) -> Dict[str, Any]:
        """Comment Analyze API (POST /ai/comment-analyze)"""
        payload = {"comment": comment, "platform": platform}
        if business_context:
            payload["business_context"] = business_context
        return self.request("POST", "ai/comment-analyze", data=payload)

    def comment_reply(self, comment: str, business_name: Optional[str] = None, tone: str = "friendly") -> Dict[str, Any]:
        """Comment Reply Generator API (POST /ai/comment-reply)"""
        payload = {"comment": comment, "tone": tone}
        if business_name:
            payload["business_name"] = business_name
        return self.request("POST", "ai/comment-reply", data=payload)

    def comment_moderate(self, comment: str, platform: str = "general") -> Dict[str, Any]:
        """Comment Moderation API (POST /ai/comment-moderate)"""
        return self.request("POST", "ai/comment-moderate", data={"comment": comment, "platform": platform})

    def email_analyze(self, email_content: str, subject: Optional[str] = None, allowed_categories: Optional[list] = None) -> Dict[str, Any]:
        """Email Analyze API (POST /ai/email-analyze)"""
        payload = {"email_content": email_content}
        if subject:
            payload["subject"] = subject
        if allowed_categories:
            payload["allowed_categories"] = allowed_categories
        return self.request("POST", "ai/email-analyze", data=payload)

    def email_reply(self, email_text: str, sender_name: Optional[str] = None, rules: Optional[list] = None, tone: str = "professional") -> Dict[str, Any]:
        """Email Reply Generator API (POST /ai/email-reply)"""
        payload = {"email_text": email_text, "tone": tone}
        if sender_name:
            payload["sender_name"] = sender_name
        if rules:
            payload["rules"] = rules
        return self.request("POST", "ai/email-reply", data=payload)

    def email_workflow(self, email_content: str, subject: Optional[str] = None, allowed_actions: Optional[list] = None, allowed_departments: Optional[list] = None) -> Dict[str, Any]:
        """Email Workflow API (POST /ai/email-workflow)"""
        payload = {"email_content": email_content}
        if subject:
            payload["subject"] = subject
        if allowed_actions:
            payload["allowed_actions"] = allowed_actions
        if allowed_departments:
            payload["allowed_departments"] = allowed_departments
        return self.request("POST", "ai/email-workflow", data=payload)

    def review_analyze(self, review: str, rating: Optional[int] = None, context: Optional[str] = None) -> Dict[str, Any]:
        """Review Analyze API (POST /ai/review-analyze)"""
        payload: Dict[str, Any] = {"review": review}
        if rating is not None:
            payload["rating"] = rating
        if context:
            payload["context"] = context
        return self.request("POST", "ai/review-analyze", data=payload)

    def review_summary(self, reviews: list) -> Dict[str, Any]:
        """Review Summary API (POST /ai/review-summary)"""
        return self.request("POST", "ai/review-summary", data={"reviews": reviews})

    def review_reply(self, review: str, rating: Optional[int] = None, business_name: Optional[str] = None, tone: str = "friendly") -> Dict[str, Any]:
        """Review Reply Generator API (POST /ai/review-reply)"""
        payload = {"review": review, "tone": tone}
        if rating is not None:
            payload["rating"] = rating
        if business_name:
            payload["business_name"] = business_name
        return self.request("POST", "ai/review-reply", data=payload)

    def review_insights(self, reviews: list, context: Optional[str] = None) -> Dict[str, Any]:
        """Review Insights API (POST /ai/review-insights)"""
        payload = {"reviews": reviews}
        if context:
            payload["context"] = context
        return self.request("POST", "ai/review-insights", data=payload)

    def ticket_analyze(self, ticket: str, subject: Optional[str] = None, customer_context: Optional[str] = None) -> Dict[str, Any]:
        """Support Ticket Analyze API (POST /ai/ticket-analyze)"""
        payload = {"ticket": ticket}
        if subject:
            payload["subject"] = subject
        if customer_context:
            payload["customer_context"] = customer_context
        return self.request("POST", "ai/ticket-analyze", data=payload)

    def ticket_reply(self, ticket: str, subject: Optional[str] = None, customer_name: Optional[str] = None, tone: str = "professional") -> Dict[str, Any]:
        """Support Ticket Reply Generator API (POST /ai/ticket-reply)"""
        payload = {"ticket": ticket, "tone": tone}
        if subject:
            payload["subject"] = subject
        if customer_name:
            payload["customer_name"] = customer_name
        return self.request("POST", "ai/ticket-reply", data=payload)

    def ticket_workflow(self, ticket: str, subject: Optional[str] = None, available_departments: Optional[list] = None) -> Dict[str, Any]:
        """Ticket Workflow Routing API (POST /ai/ticket-workflow)"""
        payload = {"ticket": ticket}
        if subject:
            payload["subject"] = subject
        if available_departments:
            payload["available_departments"] = available_departments
        return self.request("POST", "ai/ticket-workflow", data=payload)

    def content_generation(self, prompt: str, tone: str = "professional", format_type: str = "paragraph", audience: str = "general") -> Dict[str, Any]:
        """Content Generation API (POST /ai/content-generation)"""
        return self.request("POST", "ai/content-generation", data={
            "prompt": prompt,
            "tone": tone,
            "format": format_type,
            "audience": audience
        })

    def image_generation(self, prompt: str, size: str = "1024x1024") -> Dict[str, Any]:
        """Image Generation API (POST /ai/image-generation)"""
        return self.request("POST", "ai/image-generation", data={"prompt": prompt, "size": size})

    def faq_match(self, collection_id: int, query: str, min_confidence: float = 0.4, top_n: int = 1) -> Dict[str, Any]:
        """FAQ Matcher API (POST /ai/faq-match)"""
        return self.request("POST", "ai/faq-match", data={
            "collection_id": collection_id,
            "query": query,
            "min_confidence": min_confidence,
            "top_n": top_n
        })

    def ask_knowledge_base(self, kb_id: Union[int, str], query: str, max_context_items: int = 3) -> Dict[str, Any]:
        """Knowledge Base Grounded Q&A / RAG API (POST /knowledge-bases/{id}/ask)"""
        return self.request("POST", f"knowledge-bases/{kb_id}/ask", data={
            "query": query,
            "max_context_items": max_context_items
        })

