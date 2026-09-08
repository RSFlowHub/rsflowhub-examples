<?php

declare(strict_types=1);

/**
 * RSFlowHub PHP Client Wrapper
 * Zero external dependencies (uses PHP's built-in curl & json extensions)
 */

class RSFlowHubException extends Exception
{
    public function __construct(
        string $message,
        public readonly int $statusCode = 0,
        public readonly ?string $errorCode = null,
        public readonly array $details = []
    ) {
        parent::__construct($message, $statusCode);
    }
}

class RSFlowHubClient
{
    private string $apiKey;
    private string $baseUrl;
    private int $timeout;

    public function __construct(?string $apiKey = null, ?string $baseUrl = null, int $timeout = 30)
    {
        $this->loadEnvFile();

        $this->apiKey = $apiKey ?: (string) (getenv('RSFLOWHUB_API_KEY') ?: ($_ENV['RSFLOWHUB_API_KEY'] ?? ''));
        if (empty($this->apiKey)) {
            throw new InvalidArgumentException(
                'RSFlowHub API key not found. Pass it to constructor or set RSFLOWHUB_API_KEY environment variable.'
            );
        }

        $base = $baseUrl ?: (string) (getenv('RSFLOWHUB_BASE_URL') ?: ($_ENV['RSFLOWHUB_BASE_URL'] ?? 'https://rsflowhub.com/api/v1'));
        $this->baseUrl = rtrim($base, '/');
        $this->timeout = $timeout;
    }

    private function loadEnvFile(): void
    {
        $envPath = __DIR__ . '/.env';
        if (file_exists($envPath)) {
            $lines = file($envPath, FILE_IGNORE_NEW_LINES | FILE_SKIP_EMPTY_LINES);
            foreach ($lines as $line) {
                if (str_starts_with(trim($line), '#')) {
                    continue;
                }
                if (str_contains($line, '=')) {
                    [$key, $value] = explode('=', $line, 2);
                    $key = trim($key);
                    $value = trim(trim($value), "\"'");
                    if (!isset($_ENV[$key])) {
                        $_ENV[$key] = $value;
                        putenv("{$key}={$value}");
                    }
                }
            }
        }
    }

    /**
     * Send HTTP request to RSFlowHub API
     */
    public function request(string $method, string $endpoint, ?array $body = null, ?array $queryParams = null): array
    {
        $endpoint = ltrim($endpoint, '/');
        if (!str_starts_with($endpoint, 'v1/') && !str_contains($this->baseUrl, 'v1')) {
            $url = "{$this->baseUrl}/v1/{$endpoint}";
        } else {
            $url = "{$this->baseUrl}/{$endpoint}";
        }

        if (!empty($queryParams)) {
            $url .= '?' . http_build_query($queryParams);
        }

        $ch = curl_init();
        curl_setopt($ch, CURLOPT_URL, $url);
        curl_setopt($ch, CURLOPT_RETURNTRANSFER, true);
        curl_setopt($ch, CURLOPT_TIMEOUT, $this->timeout);
        curl_setopt($ch, CURLOPT_CUSTOMREQUEST, strtoupper($method));

        $headers = [
            'Content-Type: application/json',
            'Accept: application/json',
            'X-API-Key: ' . $this->apiKey,
            'User-Agent: rsflowhub-php-examples/1.0',
        ];

        if ($body !== null && in_array(strtoupper($method), ['POST', 'PUT', 'PATCH'], true)) {
            $payload = json_encode($body, JSON_THROW_ON_ERROR);
            curl_setopt($ch, CURLOPT_POSTFIELDS, $payload);
            $headers[] = 'Content-Length: ' . strlen($payload);
        }

        curl_setopt($ch, CURLOPT_HTTPHEADER, $headers);

        $responseBody = curl_exec($ch);
        $httpCode = curl_getinfo($ch, CURLINFO_HTTP_CODE);
        $curlError = curl_error($ch);
        curl_close($ch);

        if ($curlError) {
            throw new RSFlowHubException("Network error: {$curlError}", 0, 'CURL_ERROR');
        }

        $json = json_decode((string) $responseBody, true);
        if (!is_array($json)) {
            throw new RSFlowHubException(
                "Invalid non-JSON response from server: {$responseBody}",
                $httpCode,
                'INVALID_RESPONSE'
            );
        }

        if ($httpCode >= 400 || empty($json['success'])) {
            $errorObj = $json['error'] ?? [];
            $errorCode = $errorObj['code'] ?? ($json['error_code'] ?? "HTTP_{$httpCode}");
            $message = $errorObj['message'] ?? ($json['message'] ?? "Request failed with HTTP {$httpCode}");
            $details = $errorObj['details'] ?? ($json['details'] ?? []);
            throw new RSFlowHubException($message, $httpCode, $errorCode, $details);
        }

        return $json;
    }

    public function chat(string $message, ?string $systemPrompt = null, ?array $conversation = null): array
    {
        $payload = ['message' => $message];
        if ($systemPrompt) {
            $payload['system_prompt'] = $systemPrompt;
        }
        if ($conversation) {
            $payload['conversation'] = $conversation;
        }
        return $this->request('POST', 'ai/chat', $payload);
    }

    public function translate(string $text, ?string $targetLanguage = null, ?array $targetLanguages = null, string $tone = 'professional'): array
    {
        $payload = ['text' => $text, 'tone' => $tone];
        if ($targetLanguages) {
            $payload['target_languages'] = $targetLanguages;
        } elseif ($targetLanguage) {
            $payload['target_language'] = $targetLanguage;
            $payload['translate'] = true;
        }
        return $this->request('POST', 'ai/translation', $payload);
    }

    public function sentiment(string $text, ?array $aspects = null): array
    {
        $payload = ['text' => $text];
        if ($aspects) {
            $payload['aspects'] = $aspects;
        }
        return $this->request('POST', 'ai/sentiment-analysis', $payload);
    }

    public function summarize(string $text, string $length = 'short', string $format = 'bullet_points'): array
    {
        return $this->request('POST', 'ai/text-summarize', [
            'text' => $text,
            'length' => $length,
            'format' => $format,
        ]);
    }

    public function extractJson(string $text, array $schema, ?string $customInstructions = null): array
    {
        $payload = ['text' => $text, 'schema' => $schema];
        if ($customInstructions) {
            $payload['custom_instructions'] = $customInstructions;
        }
        return $this->request('POST', 'ai/json-extractor', $payload);
    }

    public function spamDetection(string $text, string $contentType = 'general', string $strictness = 'medium'): array
    {
        return $this->request('POST', 'ai/spam-detection', [
            'text' => $text,
            'content_type' => $contentType,
            'strictness' => $strictness,
        ]);
    }

    public function parseSearch(string $query, ?array $schema = null, ?array $context = null): array
    {
        $payload = ['query' => $query];
        if ($schema) {
            $payload['schema'] = $schema;
        }
        if ($context) {
            $payload['context'] = $context;
        }
        return $this->request('POST', 'ai/search-query-parse', $payload);
    }

    public function intentDetection(string $text, ?array $intentTypes = null, ?array $intentEntities = null): array
    {
        $payload = ['text' => $text];
        if ($intentTypes) {
            $payload['intent_types'] = $intentTypes;
        }
        if ($intentEntities) {
            $payload['intent_entities'] = $intentEntities;
        }
        return $this->request('POST', 'ai/intent-detection', $payload);
    }

    public function grammarFix(string $text, string $tone = 'professional', string $dialect = 'US', bool $returnExplanations = true): array
    {
        return $this->request('POST', 'ai/grammar-fix', [
            'text' => $text,
            'tone' => $tone,
            'dialect' => $dialect,
            'return_explanations' => $returnExplanations,
        ]);
    }

    public function redactPii(string $text, array $redactTypes = ['names', 'emails', 'phones', 'ssn']): array
    {
        return $this->request('POST', 'ai/pii-redaction', [
            'text' => $text,
            'redact_types' => $redactTypes,
            'redaction_style' => 'placeholder',
            'return_entities' => true,
        ]);
    }

    public function commentAnalyze(string $comment, string $platform = 'general', ?string $businessContext = null): array
    {
        $payload = ['comment' => $comment, 'platform' => $platform];
        if ($businessContext) {
            $payload['business_context'] = $businessContext;
        }
        return $this->request('POST', 'ai/comment-analyze', $payload);
    }

    public function commentReply(string $comment, ?string $businessName = null, string $tone = 'friendly'): array
    {
        $payload = ['comment' => $comment, 'tone' => $tone];
        if ($businessName) {
            $payload['business_name'] = $businessName;
        }
        return $this->request('POST', 'ai/comment-reply', $payload);
    }

    public function moderateComment(string $comment, string $platform = 'general'): array
    {
        return $this->request('POST', 'ai/comment-moderate', [
            'comment' => $comment,
            'platform' => $platform,
        ]);
    }

    public function emailAnalyze(string $emailContent, ?string $subject = null, ?array $allowedCategories = null): array
    {
        $payload = ['email_content' => $emailContent];
        if ($subject) {
            $payload['subject'] = $subject;
        }
        if ($allowedCategories) {
            $payload['allowed_categories'] = $allowedCategories;
        }
        return $this->request('POST', 'ai/email-analyze', $payload);
    }

    public function emailReply(string $emailText, ?string $senderName = null, ?array $rules = null, string $tone = 'professional'): array
    {
        $payload = ['email_text' => $emailText, 'tone' => $tone];
        if ($senderName) {
            $payload['sender_name'] = $senderName;
        }
        if ($rules) {
            $payload['rules'] = $rules;
        }
        return $this->request('POST', 'ai/email-reply', $payload);
    }

    public function emailWorkflow(string $emailContent, ?string $subject = null, ?array $allowedActions = null, ?array $allowedDepartments = null): array
    {
        $payload = ['email_content' => $emailContent];
        if ($subject) {
            $payload['subject'] = $subject;
        }
        if ($allowedActions) {
            $payload['allowed_actions'] = $allowedActions;
        }
        if ($allowedDepartments) {
            $payload['allowed_departments'] = $allowedDepartments;
        }
        return $this->request('POST', 'ai/email-workflow', $payload);
    }

    public function reviewAnalyze(string $review, ?int $rating = null, ?string $context = null): array
    {
        $payload = ['review' => $review];
        if ($rating !== null) {
            $payload['rating'] = $rating;
        }
        if ($context !== null) {
            $payload['context'] = $context;
        }
        return $this->request('POST', 'ai/review-analyze', $payload);
    }

    public function reviewSummary(array $reviews): array
    {
        return $this->request('POST', 'ai/review-summary', [
            'reviews' => $reviews,
        ]);
    }

    public function reviewReply(string $review, ?int $rating = null, ?string $businessName = null, string $tone = 'friendly'): array
    {
        $payload = ['review' => $review, 'tone' => $tone];
        if ($rating !== null) {
            $payload['rating'] = $rating;
        }
        if ($businessName) {
            $payload['business_name'] = $businessName;
        }
        return $this->request('POST', 'ai/review-reply', $payload);
    }

    public function reviewInsights(array $reviews, ?string $context = null): array
    {
        $payload = ['reviews' => $reviews];
        if ($context) {
            $payload['context'] = $context;
        }
        return $this->request('POST', 'ai/review-insights', $payload);
    }

    public function ticketAnalyze(string $ticket, ?string $subject = null, ?string $customerContext = null): array
    {
        $payload = ['ticket' => $ticket];
        if ($subject) {
            $payload['subject'] = $subject;
        }
        if ($customerContext) {
            $payload['customer_context'] = $customerContext;
        }
        return $this->request('POST', 'ai/ticket-analyze', $payload);
    }

    public function ticketReply(string $ticket, ?string $subject = null, ?string $customerName = null, string $tone = 'professional'): array
    {
        $payload = ['ticket' => $ticket, 'tone' => $tone];
        if ($subject) {
            $payload['subject'] = $subject;
        }
        if ($customerName) {
            $payload['customer_name'] = $customerName;
        }
        return $this->request('POST', 'ai/ticket-reply', $payload);
    }

    public function ticketWorkflow(string $ticket, ?string $subject = null, array $availableDepartments = []): array
    {
        $payload = ['ticket' => $ticket];
        if ($subject) {
            $payload['subject'] = $subject;
        }
        if (!empty($availableDepartments)) {
            $payload['available_departments'] = $availableDepartments;
        }
        return $this->request('POST', 'ai/ticket-workflow', $payload);
    }

    public function contentGeneration(string $prompt, string $tone = 'professional', string $format = 'paragraph', string $audience = 'general'): array
    {
        return $this->request('POST', 'ai/content-generation', [
            'prompt' => $prompt,
            'tone' => $tone,
            'format' => $format,
            'audience' => $audience,
        ]);
    }

    public function imageGeneration(string $prompt, string $size = '1024x1024'): array
    {
        return $this->request('POST', 'ai/image-generation', [
            'prompt' => $prompt,
            'size' => $size,
        ]);
    }

    public function faqMatch(int $collectionId, string $query, float $minConfidence = 0.4, int $topN = 1): array
    {
        return $this->request('POST', 'ai/faq-match', [
            'collection_id' => $collectionId,
            'query' => $query,
            'min_confidence' => $minConfidence,
            'top_n' => $topN,
        ]);
    }

    public function askKnowledgeBase(int|string $kbId, string $query, int $maxContextItems = 3): array
    {
        return $this->request('POST', "knowledge-bases/{$kbId}/ask", [
            'query' => $query,
            'max_context_items' => $maxContextItems,
        ]);
    }
}
