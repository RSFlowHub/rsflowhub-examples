#!/usr/bin/env node
/**
 * E-Commerce Natural Language Search Query Parser
 * Transforms conversational user queries into structured SQL / Elasticsearch filter parameters.
 */

const API_KEY = process.env.RSFLOWHUB_API_KEY || 'rfh_live_your_api_key_here';
const BASE_URL = (process.env.RSFLOWHUB_BASE_URL || 'https://rsflowhub.com/api/v1').replace(/\/+$/, '');

async function parseUserSearch(searchQuery) {
  console.log(`\n======================================================`);
  console.log(`🔎 User Query: "${searchQuery}"`);
  console.log(`======================================================`);

  const schema = {
    category: { type: 'string', description: 'Product category' },
    brand: { type: 'string', description: 'Brand name or null' },
    max_price: { type: 'number', description: 'Maximum price filter' },
    min_price: { type: 'number', description: 'Minimum price filter' },
    color: { type: 'string', description: 'Color preference' },
    attributes: { type: 'array', description: 'Key feature attributes' },
    sort_by: { type: 'string', description: 'price_asc, price_desc, rating, relevance' },
  };

  const context = {
    domain: 'ecommerce_electronics',
    currency: 'USD',
  };

  try {
    const response = await fetch(`${BASE_URL}/ai/search-query-parse`, {
      method: 'POST',
      headers: {
        'Content-Type': 'application/json',
        'X-API-Key': API_KEY,
      },
      body: JSON.stringify({
        query: searchQuery,
        schema,
        context,
      }),
    });

    const json = await response.json();
    if (!response.ok || !json.success) {
      console.error('❌ Failed to parse search query:', json);
      return;
    }

    const filters = json.data;
    console.log('✅ Structured Search Filters:');
    console.dir(filters, { depth: null, colors: true });

    // Build simulated SQL Query
    console.log('\n📦 Generated SQL WHERE Clause:');
    const conditions = [];
    if (filters.category) conditions.push(`category = '${filters.category}'`);
    if (filters.brand) conditions.push(`brand = '${filters.brand}'`);
    if (filters.color) conditions.push(`color = '${filters.color}'`);
    if (filters.max_price) conditions.push(`price <= ${filters.max_price}`);
    if (filters.min_price) conditions.push(`price >= ${filters.min_price}`);

    const sql = `SELECT * FROM products WHERE ${conditions.length ? conditions.join(' AND ') : '1=1'} ORDER BY ${filters.sort_by || 'relevance'};`;
    console.log(`   ${sql}`);

  } catch (err) {
    console.error('❌ Request error:', err.message);
  }
}

async function run() {
  await parseUserSearch('wireless noise cancelling Sony headphones under $250 in black sorted by highest rating');
  await parseUserSearch('budget mechanical keyboard with blue switches under 50 dollars');
}

run();
