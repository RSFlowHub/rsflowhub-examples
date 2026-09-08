<?php

declare(strict_types=1);

/**
 * 02_chat_and_translation.php - Chat Completion and Multilingual Translation
 * Run with: php 02_chat_and_translation.php
 */

require_once __DIR__ . '/RSFlowHubClient.php';

try {
    $client = new RSFlowHubClient();

    echo "🤖 [Part 1] Running Conversational Chat Completion...\n";
    $chatRes = $client->chat(
        message: "How does asynchronous job queueing work in Laravel using Redis?",
        systemPrompt: "You are a senior PHP / Laravel architect. Provide a high-level summary with key benefits."
    );

    $chatResult = $chatRes['data']['result'] ?? [];
    $chatMessage = is_array($chatResult) ? ($chatResult['message'] ?? json_encode($chatResult)) : $chatResult;
    echo "\nAnswer:\n" . $chatMessage . "\n";
    echo "Request ID: {$chatRes['request_id']}\n";

    echo "\n------------------------------------------------------------\n";
    echo "🌍 [Part 2] Running Multilingual Translation...\n";

    $snippet = "RSFlowHub provides instant developer AI APIs with guaranteed latency and reliable error handling.";
    $transRes = $client->translate(
        text: $snippet,
        targetLanguages: ['French', 'Spanish', 'German']
    );

    echo "\nTranslations:\n";
    print_r($transRes['data']);

} catch (RSFlowHubException $e) {
    echo "❌ RSFlowHub Error [{$e->errorCode}]: {$e->getMessage()}\n";
    if (!empty($e->details)) {
        echo "Details: " . json_encode($e->details, JSON_PRETTY_PRINT) . "\n";
    }
} catch (Exception $e) {
    echo "❌ General Error: {$e->getMessage()}\n";
}
