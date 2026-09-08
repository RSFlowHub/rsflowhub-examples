/**
 * 01_quickstart.js - Minimal 30-second Node.js example using native fetch.
 * Run with: node 01_quickstart.js
 */

const API_KEY = process.env.RSFLOWHUB_API_KEY || 'rfh_live_your_api_key_here';
const BASE_URL = process.env.RSFLOWHUB_BASE_URL || 'https://rsflowhub.com/api/v1';

async function main() {
  console.log('🚀 Calling RSFlowHub Chat API via native fetch...');

  const response = await fetch(`${BASE_URL}/ai/chat`, {
    method: 'POST',
    headers: {
      'Content-Type': 'application/json',
      'X-API-Key': API_KEY,
    },
    body: JSON.stringify({
      message: 'Why is vector embedding search better than keyword search for AI FAQ systems?',
      system_prompt: 'You are an AI architect. Answer in two crisp bullet points.',
    }),
  });

  const data = await response.json();

  if (response.ok && data.success) {
    console.log('\n✅ Result:');
    const result = data.data.result;
    console.log(result?.message || result);
    console.log('\n📋 Meta:', data.meta);
  } else {
    console.error('\n❌ Request Failed:', data);
  }
}

main().catch(console.error);
