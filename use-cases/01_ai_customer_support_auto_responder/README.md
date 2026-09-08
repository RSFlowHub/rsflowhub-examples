# AI Customer Support Auto-Responder 🎫

An intelligent helpdesk automation script that auto-categorizes incoming support tickets, determines priority and department routing, and drafts context-aware responses using RSFlowHub AI APIs.

## 💡 How It Works

```mermaid
flowchart LR
    A[Incoming Ticket] --> B[RSFlowHub Ticket Workflow API]
    B --> C[Determine Dept, Urgency & Priority]
    C --> D[RSFlowHub Ticket Reply API]
    D --> E[Human Agent Review & 1-Click Send]
```

## 🚀 Running the Example

1. **Install dependencies:**
   ```bash
   pip install -r requirements.txt
   ```

2. **Configure your API Key:**
   Ensure `RSFLOWHUB_API_KEY` is set in your environment or parent `.env`.

3. **Run the script:**
   ```bash
   python responder.py
   ```
