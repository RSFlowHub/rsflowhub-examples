<?php

declare(strict_types=1);

/**
 * Toxic Content Moderation and PII Scrubber Pipeline
 * Pre-processes user-submitted text to ensure data privacy and community safety.
 */

$apiKey = getenv('RSFLOWHUB_API_KEY') ?: 'rfh_live_your_api_key_here';
$baseUrl = rtrim((string) (getenv('RSFLOWHUB_BASE_URL') ?: 'https://rsflowhub.com/api/v1'), '/');

function postApi(string $url, array $payload, string $apiKey): array
{
    $ch = curl_init($url);
    curl_setopt_array($ch, [
        CURLOPT_RETURNTRANSFER => true,
        CURLOPT_POST => true,
        CURLOPT_POSTFIELDS => json_encode($payload, JSON_THROW_ON_ERROR),
        CURLOPT_HTTPHEADER => [
            'Content-Type: application/json',
            'X-API-Key: ' . $apiKey,
        ],
    ]);

    $res = curl_exec($ch);
    $code = curl_getinfo($ch, CURLINFO_HTTP_CODE);
    curl_close($ch);

    $json = json_decode((string) $res, true);
    if ($code !== 200 || empty($json['success'])) {
        throw new RuntimeException("API error ({$code}): {$res}");
    }

    return $json;
}

function processSubmission(string $author, string $rawComment, string $baseUrl, string $apiKey): void
{
    echo "\n======================================================\n";
    echo "📝 Processing submission by {$author}:\n";
    echo "   \"{$rawComment}\"\n";
    echo "======================================================\n";

    // Step 1: Moderate Comment
    echo "🛡️ [Stage 1] Checking content moderation...\n";
    $modRes = postApi("{$baseUrl}/ai/comment-moderate", [
        'comment' => $rawComment,
        'platform' => 'Web Community Forum',
    ], $apiKey);

    $modData = $modRes['data'];
    $isToxic = !empty($modData['is_toxic']);

    if ($isToxic) {
        echo "🚨 BLOCKED: Comment flagged as toxic or harmful!\n";
        echo "   Action: REJECT / HIDE\n";
        echo "   Reason: " . ($modData['reason'] ?? 'Community guidelines violation') . "\n";
        return;
    }

    echo "   • Status: 🟢 APPROVED (Safe for public display)\n";

    // Step 2: Scrub Sensitive PII Data
    echo "\n🔒 [Stage 2] Scrubbing PII (emails, phones, credentials)...\n";
    $piiRes = postApi("{$baseUrl}/ai/pii-redaction", [
        'text' => $rawComment,
        'redact_types' => ['names', 'emails', 'phones', 'ssn'],
        'redaction_style' => 'placeholder',
        'return_entities' => true,
    ], $apiKey);

    $cleanText = $piiRes['data']['redacted_text'] ?? $rawComment;

    echo "   • Sanitized Content:\n     \"{$cleanText}\"\n";
    echo "💾 [Stage 3] Saving sanitized comment safely to database.\n";
}

// Test Run
try {
    // Clean comment with PII
    processSubmission(
        "John",
        "Loved the presentation! Feel free to call me directly at 555-892-1049 or email me at john.smith@acme.io.",
        $baseUrl,
        $apiKey
    );

    // Toxic abusive comment
    processSubmission(
        "TrollUser",
        "You people are absolute trash! Go die in a fire!",
        $baseUrl,
        $apiKey
    );
} catch (Exception $e) {
    echo "❌ Error: " . $e->getMessage() . "\n";
}
