/**
 * 02_chat_completion.js - Multi-turn conversational chat completion using RSFlowHubClient.
 * Run with: node 02_chat_completion.js
 */

const { RSFlowHubClient } = require('./rsflowhub-client');

async function main() {
  const client = new RSFlowHubClient();

  const conversationHistory = [
    { role: 'user', content: 'What is the difference between synchronous and asynchronous JavaScript?' },
    { role: 'assistant', content: 'Synchronous execution blocks subsequent code until the current task completes, whereas asynchronous execution (via Promises, async/await, or callbacks) delegates long-running tasks to the event loop and continues running without freezing the main thread.' }
  ];

  console.log('🤖 Sending follow-up chat message...');

  const result = await client.chat('Give me a simple practical example using Promise.allSettled()', {
    systemPrompt: 'You are a staff JavaScript engineer. Provide clean, modern ES6+ code examples.',
    conversation: conversationHistory,
  });

  console.log('\n✅ AI Response:');
  const resData = result.data.result;
  console.log(resData?.message || resData);
  console.log(`\nRequest ID: ${result.request_id} | Version: ${result.meta?.version}`);
}

main().catch(console.error);
