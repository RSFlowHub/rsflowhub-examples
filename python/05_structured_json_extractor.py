"""
05_structured_json_extractor.py - Transform messy text into clean typed JSON schema.
"""

import json
from rsflowhub_client import RSFlowHubClient, RSFlowHubError

def run_extraction_demo():
    client = RSFlowHubClient()
    
    unstructured_text = """
    Patient Mark Harrison (DOB: 1984-11-23) visited Dr. Sarah Jenkins on August 12, 2026.
    Diagnosed with acute seasonal rhinitis. Prescribed Cetirizine 10mg once daily for 14 days.
    Follow-up recommended in 3 weeks if symptoms persist. Next appointment: 2026-09-02.
    """
    
    target_schema = {
        "patient_name": "string",
        "date_of_birth": "YYYY-MM-DD",
        "physician": "string",
        "visit_date": "YYYY-MM-DD",
        "diagnosis": "string",
        "medications": [
            {
                "name": "string",
                "dosage": "string",
                "frequency": "string",
                "duration_days": "integer"
            }
        ],
        "follow_up_required": "boolean",
        "next_appointment_date": "YYYY-MM-DD or null"
    }
    
    print("📋 Extracting typed JSON from medical report text...")
    
    try:
        response = client.extract_json(
            text=unstructured_text,
            schema=target_schema,
            custom_instructions="Ensure all dates follow strict ISO-8601 YYYY-MM-DD format."
        )
        print("\n✅ Extracted Structured Data:")
        print(json.dumps(response["data"]["result"], indent=2))
        print(f"Request ID: {response.get('request_id')}")
    except RSFlowHubError as err:
        print(f"❌ Extraction Error: {err.error_code} - {err}")

if __name__ == "__main__":
    run_extraction_demo()
