# RSFlowHub Postman Collection & Environment 📮

Quickly test and inspect all RSFlowHub Developer AI APIs inside Postman or Insomnia.

## 🚀 Quick Setup

1. **Download or clone this repository.**
2. Open **Postman** and click **Import** (top left).
3. Select both files from this directory:
   - [`RSFlowHub_API_Collection.json`](RSFlowHub_API_Collection.json)
   - [`RSFlowHub_Environment.json`](RSFlowHub_Environment.json)
4. Select **RSFlowHub Environment** in the top-right environment selector.
5. Edit the environment variable `apiKey` to match your actual key from [RSFlowHub Dashboard](https://rsflowhub.com/dashboard/api-keys).
6. Execute any request!

---

## ⚙️ Environment Variables

| Variable | Default Value | Description |
| :--- | :--- | :--- |
| `baseUrl` | `https://rsflowhub.com/api/v1` | RSFlowHub API base URL (or `http://localhost/api/v1` for local) |
| `apiKey` | `rfh_live_your_api_key_here` | Your developer API key (passed via `X-API-Key` header) |
