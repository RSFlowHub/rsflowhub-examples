"""
07_knowledge_base_search.py - Retrieval-Augmented Generation (RAG) & Vector Knowledge Base Search.
Demonstrates asking a grounded question against an indexed RSFlowHub Knowledge Base.
"""

import os
from rsflowhub_client import RSFlowHubClient, RSFlowHubError

def run_rag_query():
    client = RSFlowHubClient()
    
    # Replace with your actual knowledge base ID from RSFlowHub Dashboard
    kb_id = os.getenv("RSFLOWHUB_KB_ID", "1")
    
    user_query = "What is the policy for processing enterprise contract refunds?"
    
    print(f"📚 Querying Knowledge Base #{kb_id} for: '{user_query}'...")
    
    payload = {
        "query": user_query,
        "max_context_items": 3,
        "temperature": 0.2
    }
    
    try:
        response = client.request("POST", f"knowledge-bases/{kb_id}/ask", data=payload)
        
        print("\n✅ Grounded AI Answer:")
        print(response.get("data", {}).get("answer", response.get("data", {}).get("result")))
        
        sources = response.get("data", {}).get("sources", [])
        if sources:
            print(f"\n📑 Retrieved {len(sources)} Source Document(s):")
            for idx, src in enumerate(sources, 1):
                print(f"   [{idx}] Score: {src.get('score', 'N/A')} | Title: {src.get('title', 'Document')}")
                
        print(f"Request ID: {response.get('request_id')}")
        
    except RSFlowHubError as err:
        print(f"❌ Knowledge Base Search Error: {err.error_code} - {err}")
        if "not found" in str(err).lower():
            print("💡 Tip: Create a knowledge base first in your RSFlowHub dashboard or via POST /v1/knowledge-bases.")

if __name__ == "__main__":
    run_rag_query()
