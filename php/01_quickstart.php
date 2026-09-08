<?php

declare(strict_types=1);

/**
 * 01_quickstart.php - 30-Second PHP Quickstart
 * Demonstrates calling RSFlowHub using native PHP curl without dependencies.
 * Run with: php 01_quickstart.php
 */

$apiKey = getenv('RSFLOWHUB_API_KEY') ?: 'rfh_live_your_api_key_here';
$baseUrl = getenv('RSFLOWHUB_BASE_URL') ?: 'https://rsflowhub.com/api/v1';

$payload = [
    'message' => 'Explain the architectural benefits of decoupling the UI from backend AI APIs in three bullet points.',
    'system_prompt' => 'You are a principal software architect.',
];

echo "🚀 Sending request to RSFlowHub Chat API...\n";

$ch = curl_init("{$baseUrl}/ai/chat");
curl_setopt_array($ch, [
    CURLOPT_RETURNTRANSFER => true,
    CURLOPT_POST => true,
    CURLOPT_POSTFIELDS => json_encode($payload),
    CURLOPT_HTTPHEADER => [
        'Content-Type: application/json',
        'X-API-Key: ' . $apiKey,
    ],
]);

$response = curl_exec($ch);
$httpCode = curl_getinfo($ch, CURLINFO_HTTP_CODE);
curl_close($ch);

$data = json_decode((string) $response, true);

if ($httpCode === 200 && !empty($data['success'])) {
    echo "\n✅ Success!\n";
    $result = $data['data']['result'] ?? [];
    $message = is_array($result) ? ($result['message'] ?? json_encode($result)) : $result;
    echo "Result:\n" . $message . "\n\n";
    echo "📋 Response Meta:\n";
    echo "   • Request ID: {$data['request_id']}\n";
    echo "   • Version: " . ($data['meta']['version'] ?? 'v1') . "\n";
    echo "   • Timestamp: " . ($data['meta']['timestamp'] ?? 'N/A') . "\n";
} else {
    echo "\n❌ Call Failed (HTTP {$httpCode}):\n";
    echo $response . "\n";
}
