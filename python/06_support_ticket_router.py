"""
06_support_ticket_router.py - Automated Support Ticket Classification & Department Routing.
Demonstrates analyzing an incoming customer query and determining priority, sentiment, and route.
"""

import json
from rsflowhub_client import RSFlowHubClient, RSFlowHubError

def route_ticket(ticket_text: str, subject: str):
    client = RSFlowHubClient()
    
    print(f"\n📨 Analyzing Ticket: '{subject}'")
    
    payload = {
        "ticket": ticket_text,
        "subject": subject,
        "customer_context": "Tier 1 Enterprise Customer ($1,500/mo spend)",
        "available_departments": ["security", "billing", "api_support", "sales"]
    }
    
    try:
        response = client.request("POST", "ai/ticket-workflow", data=payload)
        data = response["data"]
        
        print("✅ Routing Intelligence:")
        print(f"   • Recommended Action: {data.get('action')}")
        print(f"   • Assigned Department: {data.get('department')}")
        print(f"   • Priority Level:      {data.get('priority')}")
        print(f"   • Urgency Score:       {data.get('urgency_score')}/10")
        print(f"   • Reasoning:           {data.get('reasoning')}")
        
    except RSFlowHubError as err:
        print(f"❌ Ticket Workflow Error: {err.error_code} - {err}")

if __name__ == "__main__":
    route_ticket(
        subject="URGENT: Suspicious unauthorized API calls detected on our account",
        ticket_text=(
            "Our security dashboard triggered multiple alerts. It looks like our production "
            "master key made 10,000 calls from an unrecognized IP in Moscow. Please freeze "
            "the key immediately and audit this session!"
        )
    )
    
    route_ticket(
        subject="Request for annual volume discount",
        ticket_text=(
            "We are planning to double our monthly usage to 5M requests next quarter. "
            "Who can we speak with about enterprise volume tiers?"
        )
    )
