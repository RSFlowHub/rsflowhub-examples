/**
 * 04_sentiment_analysis.js - Aspect-Based Sentiment Analysis in JavaScript.
 * Endpoint: POST /api/v1/ai/sentiment-analysis
 * Run with: node 04_sentiment_analysis.js
 */

const { RSFlowHubClient } = require('./rsflowhub-client');

async function main() {
  const client = new RSFlowHubClient();

  const feedback = 'The onboarding tutorial was very clear and smooth, but the API dashboard analytics page took over 5 seconds to load.';

  console.log(`📝 Analyzing feedback: "${feedback}"`);

  const response = await client.sentiment(feedback, ['onboarding', 'analytics_speed', 'dashboard_ui']);

  console.log('\n✅ Sentiment Analysis Output:');
  console.dir(response.data, { depth: null, colors: true });
}

main().catch(console.error);
