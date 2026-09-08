"""
04_sentiment_and_spam_filter.py - Combined Sentiment Analysis and Spam Detection.
Demonstrates analyzing user feedback and filtering malicious content before saving to a database.
"""

import json
from rsflowhub_client import RSFlowHubClient, RSFlowHubError

def analyze_user_submission(text: str):
    client = RSFlowHubClient()
    print(f"\n--- Ingesting Text: \"{text}\" ---")
    
    # 1. Run Spam Detection
    print("🔍 [Step 1] Checking for spam / phishing...")
    try:
        spam_res = client.spam_detection(text, content_type="comment", strictness="high")
        is_spam = spam_res.get("data", {}).get("is_spam", False)
        print(f"   • Spam Verdict: {'🚨 SPAM DETECTED' if is_spam else '🟢 SAFE'}")
        if is_spam:
            print(f"   • Reason: {spam_res.get('data', {}).get('reason')}")
            return
    except RSFlowHubError as err:
        print(f"   • Spam check error: {err}")
        return

    # 2. Run Aspect-Based Sentiment Analysis
    print("🧠 [Step 2] Analyzing sentiment & emotions...")
    try:
        sentiment_res = client.sentiment(text, aspects=["delivery", "quality", "pricing"])
        print("   • Sentiment Output:")
        print(json.dumps(sentiment_res["data"], indent=4))
    except RSFlowHubError as err:
        print(f"   • Sentiment error: {err}")

if __name__ == "__main__":
    # Test case 1: Genuine customer review
    analyze_user_submission(
        "I received the jacket in 2 days. The material quality is top notch, though $180 feels slightly steep."
    )
    
    # Test case 2: Malicious spam attempt
    analyze_user_submission(
        "CLAIM YOUR $500 WALMART VOUCHER TODAY! Click http://bit.ly/scam-promo before it expires!"
    )
