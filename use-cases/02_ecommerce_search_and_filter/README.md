# E-Commerce Natural Language Search Query Parser 🛒

Converts user conversational search inputs into structured SQL / Elasticsearch queries using the RSFlowHub Search Query Parser API.

## 💡 Why This Matters

Traditional e-commerce search bars fail when users enter complex multi-parameter phrases like:
> *"wireless noise cancelling Sony headphones under $250 in black sorted by highest rating"*

This script uses `POST /api/v1/ai/search-query-parse` to cleanly extract:
- `brand: "Sony"`
- `category: "headphones"`
- `color: "black"`
- `max_price: 250`
- `attributes: ["wireless", "noise cancelling"]`
- `sort_by: "rating"`

And compiles it immediately into an executable SQL query!

## 🚀 Running the Example

```bash
cd use-cases/02_ecommerce_search_and_filter
node parse_search.js
```
