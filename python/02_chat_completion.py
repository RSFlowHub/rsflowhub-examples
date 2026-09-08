"""
02_chat_completion.py - Multi-turn conversational chat completion using RSFlowHubClient.
"""

from rsflowhub_client import RSFlowHubClient, RSFlowHubError

def run_chat_demo():
    client = RSFlowHubClient()
    
    # Define past conversation history to maintain context
    conversation_history = [
        {"role": "user", "content": "I am building a SaaS app in FastAPI and PostgreSQL."},
        {"role": "assistant", "content": "That's a great tech stack! FastAPI offers high throughput with async support, and PostgreSQL provides robust relational data modeling."}
    ]
    
    new_user_message = "What async ORM or query builder do you recommend for this setup?"
    
    print("🤖 Sending conversational prompt with history...")
    try:
        response = client.chat(
            message=new_user_message,
            system_prompt="You are a senior Python software engineer. Give concise, direct advice with code syntax.",
            conversation=conversation_history
        )
        result = response["data"]["result"]
        reply_text = result.get("message", result) if isinstance(result, dict) else result
        print(f"\n✅ Assistant Reply:\n{reply_text}")
        print(f"Request ID: {response.get('request_id')}")
    except RSFlowHubError as err:
        print(f"❌ Error: {err.error_code} - {err}")
        if err.details:
            print(f"Details: {err.details}")

if __name__ == "__main__":
    run_chat_demo()
