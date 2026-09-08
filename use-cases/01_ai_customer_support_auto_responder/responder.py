#!/usr/bin/env python3
"""
AI Customer Support Auto-Responder
Demonstrates how to triage incoming tickets and generate context-aware replies using RSFlowHub AI APIs.
"""

import os
import sys
import requests
from dotenv import load_dotenv

load_dotenv()

API_KEY = os.getenv("RSFLOWHUB_API_KEY")
BASE_URL = os.getenv("RSFLOWHUB_BASE_URL", "https://rsflowhub.com/api/v1").rstrip("/")

if not API_KEY:
    print("❌ Error: RSFLOWHUB_API_KEY is not set. Set it in .env or environment variable.")
    sys.exit(1)

HEADERS = {
    "Content-Type": "application/json",
    "X-API-Key": API_KEY,
}


def triage_and_reply(ticket_id: str, customer_name: str, subject: str, message_body: str):
    print(f"\n==================================================")
    print(f"🎫 Ingesting Ticket #{ticket_id} from {customer_name}")
    print(f"Subject: {subject}")
    print(f"Body:    \"{message_body}\"")
    print(f"==================================================")

    # Step 1: Analyze Workflow, Urgency & Department
    print("\n🔍 [Step 1] Routing ticket & analyzing urgency...")
    workflow_payload = {
        "ticket": message_body,
        "subject": subject,
        "customer_context": f"Customer: {customer_name}, Plan: Growth Tier ($299/mo)",
        "available_departments": ["billing", "dev_support", "sales", "general_inquiries"]
    }

    resp = requests.post(f"{BASE_URL}/ai/ticket-workflow", json=workflow_payload, headers=HEADERS)
    if resp.status_code != 200:
        print(f"❌ Failed to route ticket: {resp.text}")
        return

    workflow_data = resp.json().get("data", {})
    action = workflow_data.get("action", "reply")
    department = workflow_data.get("department", "general_inquiries")
    priority = workflow_data.get("priority", "medium")
    reasoning = workflow_data.get("reasoning", "Standard inquiry")

    print(f"   • Assigned Department: {department.upper()}")
    print(f"   • Priority Level:      {priority.upper()}")
    print(f"   • Recommended Action:  {action.upper()}")
    print(f"   • Triage Logic:        {reasoning}")

    # Step 2: Generate Context-Aware Empathetic Reply
    print("\n✍️ [Step 2] Drafting AI reply for human agent review...")
    reply_payload = {
        "ticket": message_body,
        "subject": subject,
        "customer_name": customer_name,
        "business_name": "CloudScale Support",
        "customer_context": f"Customer on Growth Tier. Routing target: {department}.",
        "tone": "empathetic",
        "instructions": (
            "Acknowledge the issue, apologize for any inconvenience, provide the next troubleshooting step, "
            "and assure them our engineering team is actively monitoring the ticket."
        )
    }

    reply_resp = requests.post(f"{BASE_URL}/ai/ticket-reply", json=reply_payload, headers=HEADERS)
    if reply_resp.status_code != 200:
        print(f"❌ Failed to draft reply: {reply_resp.text}")
        return

    reply_data = reply_resp.json().get("data", {})
    draft_reply = reply_data.get("reply", reply_data.get("result", ""))

    print("\n📨 Generated Draft Email:")
    print("--------------------------------------------------")
    print(draft_reply)
    print("--------------------------------------------------")
    print("✅ Ready for human agent 1-click approval!")


if __name__ == "__main__":
    triage_and_reply(
        ticket_id="TCK-1049",
        customer_name="David Vance",
        subject="Webhook delivery failing with HTTP 504 timeout",
        message_body=(
            "Our webhook endpoint started receiving 504 Gateway Timeouts on every payment event "
            "starting 30 minutes ago. We have 50 customers currently blocked at checkout. "
            "Please investigate immediately!"
        )
    )
