"""
01_quickstart.py - 30 Second RSFlowHub Python Quickstart
Shows how to invoke RSFlowHub using standard 'requests' library without any SDK.
"""

import os
import requests
from dotenv import load_dotenv

load_dotenv()

API_KEY = os.getenv("RSFLOWHUB_API_KEY", "rfh_live_your_api_key_here")
BASE_URL = os.getenv("RSFLOWHUB_BASE_URL", "https://rsflowhub.com/api/v1")

headers = {
    "Content-Type": "application/json",
    "X-API-Key": API_KEY,
}

payload = {
    "message": "Explain the role of microservices in modern cloud architecture in two sentences.",
    "system_prompt": "You are a tech lead speaking to engineering interns."
}

print(f"🚀 Calling RSFlowHub Chat API at {BASE_URL}/ai/chat ...")

response = requests.post(f"{BASE_URL}/ai/chat", json=payload, headers=headers)

if response.status_code == 200:
    data = response.json()
    print("\n✅ Execution Succeeded!")
    print(f"Request ID: {data.get('request_id')}")
    result = data.get('data', {}).get('result', {})
    if isinstance(result, dict):
        print(f"AI Result:\n{result.get('message', result)}")
    else:
        print(f"AI Result:\n{result}")
    
    meta = data.get("meta", {})
    print(f"\n📋 Response Meta:")
    print(f"   • Version: {meta.get('version')}")
    print(f"   • Timestamp: {meta.get('timestamp')}")
else:
    print(f"\n❌ Request failed with HTTP {response.status_code}:")
    print(response.text)
