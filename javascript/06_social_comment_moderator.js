/**
 * 06_social_comment_moderator.js - Automated Content & Toxic Comment Moderation.
 * Endpoint: POST /api/v1/ai/comment-moderate
 * Run with: node 06_social_comment_moderator.js
 */

const { RSFlowHubClient } = require('./rsflowhub-client');

async function moderateComment(commentText) {
  const client = new RSFlowHubClient();

  console.log(`\n💬 Checking comment: "${commentText}"`);

  try {
    const result = await client.moderateComment(commentText, 'YouTube');
    const data = result.data;

    console.log(`   • Is Toxic / Harmful: ${data.is_toxic ? '🚨 YES' : '🟢 NO'}`);
    console.log(`   • Moderation Action:  ${data.action || data.recommended_action || 'ALLOW'}`);
    if (data.reasons || data.flagged_categories) {
      console.log(`   • Flagged Categories:`, data.reasons || data.flagged_categories);
    }
  } catch (err) {
    console.error(`   ❌ Error checking comment:`, err.message);
  }
}

async function main() {
  await moderateComment('Great explanation in this tutorial, learned a lot about async JS!');
  await moderateComment('YOU STUPID IDIOT! GO KILL YOURSELF BEFORE I FIND YOU AND ATTACK YOU!');
  await moderateComment('Free cryptocurrency giveaways at www.claim-eth-bonus.xyz right now!');
}

main().catch(console.error);
