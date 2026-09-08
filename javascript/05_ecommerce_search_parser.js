/**
 * 05_ecommerce_search_parser.js - Extract structured filters from natural-language search query.
 * Endpoint: POST /api/v1/ai/search-query-parse
 * Run with: node 05_ecommerce_search_parser.js
 */

const { RSFlowHubClient } = require('./rsflowhub-client');

async function main() {
  const client = new RSFlowHubClient();

  const userQuery = 'white mechanical keyboard under $80 with brown switches and RGB lighting';

  console.log(`🔎 Parsing Natural-Language Query: "${userQuery}"`);

  const schema = {
    product_type: { type: 'string' },
    max_price: { type: 'number' },
    color: { type: 'string' },
    switch_type: { type: 'string' },
    rgb_backlit: { type: 'boolean' },
    connectivity: { type: 'string' },
  };

  const context = {
    domain: 'computer_peripherals',
    currency: 'USD',
  };

  const response = await client.parseSearch(userQuery, schema, context);

  console.log('\n✅ Parsed Structured Filters:');
  console.dir(response.data, { depth: null, colors: true });
}

main().catch(console.error);
