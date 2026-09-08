"""
03_multilingual_translation.py - High accuracy translation across multiple languages.
"""

import json
from rsflowhub_client import RSFlowHubClient, RSFlowHubError

def run_translation_demo():
    client = RSFlowHubClient()
    
    marketing_copy = (
        "RSFlowHub allows developers to integrate intelligent AI APIs into their apps with "
        "just a single line of code and zero prompt-tuning headaches."
    )
    
    target_languages = ["Spanish", "German", "Japanese", "Hindi"]
    
    print(f"🌍 Translating English text into {', '.join(target_languages)}...")
    
    try:
        response = client.translate(
            text=marketing_copy,
            target_languages=target_languages,
            tone="professional"
        )
        print("\n✅ Translation Result:")
        print(json.dumps(response["data"], indent=2, ensure_ascii=False))
        print(f"Request ID: {response.get('request_id')} | Version: {response.get('meta', {}).get('version')}")
    except RSFlowHubError as err:
        print(f"❌ Error: {err.error_code} - {err}")

if __name__ == "__main__":
    run_translation_demo()
