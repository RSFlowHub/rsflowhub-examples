<?php

declare(strict_types=1);

/**
 * 03_pii_redaction_and_grammar.php - Data Privacy (PII Scrubbing) and Grammar Correction
 * Run with: php 03_pii_redaction_and_grammar.php
 */

require_once __DIR__ . '/RSFlowHubClient.php';

try {
    $client = new RSFlowHubClient();

    // 1. PII Redaction
    echo "🛡️ [1] Scrubbing Personally Identifiable Information (PII)...\n";
    $rawText = "Please contact employee Robert Miles at robert.miles@company.com or phone +1-555-019-2834 regarding SSN 000-12-3456.";

    $piiResult = $client->redactPii($rawText, ['names', 'emails', 'phones', 'ssn']);

    echo "Original:\n  {$rawText}\n\n";
    echo "Sanitized Output:\n  " . ($piiResult['data']['redacted_text'] ?? json_encode($piiResult['data'])) . "\n";

    echo "\n------------------------------------------------------------\n";

    // 2. Grammar Fix
    echo "✍️ [2] Polishing Grammar and Tone...\n";
    $grammarRes = $client->request('POST', 'ai/grammar-fix', [
        'text' => 'We was going to deploy the server yesterday but it fail due to wrong configuration setting.',
        'tone' => 'professional',
        'dialect' => 'US',
        'return_explanations' => true,
    ]);

    echo "Corrected Sentence:\n  " . ($grammarRes['data']['corrected_text'] ?? $grammarRes['data']['result']) . "\n";

} catch (RSFlowHubException $e) {
    echo "❌ API Error: {$e->getMessage()}\n";
}
