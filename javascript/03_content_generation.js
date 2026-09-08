/**
 * 03_content_generation.js - Automated Content & Copy Generation
 * Endpoint: POST /api/v1/ai/content-generation
 * Run with: node 03_content_generation.js
 */

const { RSFlowHubClient } = require('./rsflowhub-client');

async function main() {
  const client = new RSFlowHubClient();

  console.log('✍️ Generating developer marketing copy...');

  const result = await client.generateContent(
    'Announce the release of our new high-throughput AI API Gateway on Twitter/X with hashtags.',
    {
      tone: 'excited',
      format: 'social_post',
      audience: 'developers',
    }
  );

  console.log('\n✅ Generated Content:');
  console.log(result.data.result);
}

main().catch(console.error);
