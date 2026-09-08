<?php

declare(strict_types=1);

/**
 * 04_customer_review_insights.php - In-depth customer review analysis and reply generator.
 * Run with: php 04_customer_review_insights.php
 */

require_once __DIR__ . '/RSFlowHubClient.php';

try {
    $client = new RSFlowHubClient();

    $review = "The coffee maker brews excellent espresso and heats up in 30 seconds. However, the water tank is a bit small and needs constant refilling.";
    $rating = 4;
    $context = "Premium Kitchen Appliances";

    echo "☕ Analyzing Customer Review: \"{$review}\"\n";

    // 1. Analyze Review
    $analysis = $client->reviewAnalyze($review, $rating, $context);
    echo "\n✅ Review Sentiment & Topics:\n";
    print_r($analysis['data']);

    // 2. Generate Professional Reply
    echo "\n💬 Generating Context-Aware Business Reply...\n";
    $reply = $client->request('POST', 'ai/review-reply', [
        'review' => $review,
        'rating' => $rating,
        'business_name' => 'BaristaCraft Co.',
        'customer_name' => 'Alex',
        'tone' => 'friendly',
        'instructions' => 'Thank them for praising the brew speed and note that a larger optional water reservoir accessory is releasing next month.',
    ]);

    echo "\nDraft Response:\n" . ($reply['data']['reply'] ?? $reply['data']['result']) . "\n";

} catch (RSFlowHubException $e) {
    echo "❌ Error [{$e->errorCode}]: {$e->getMessage()}\n";
}
