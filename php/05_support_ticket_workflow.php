<?php

declare(strict_types=1);

/**
 * 05_support_ticket_workflow.php - Automated Customer Support Routing & AI Reply Generation
 * Run with: php 05_support_ticket_workflow.php
 */

require_once __DIR__ . '/RSFlowHubClient.php';

try {
    $client = new RSFlowHubClient();

    $ticket = "I am locked out of my developer console because my 2FA authenticator app was on a phone I lost yesterday. I have my recovery key but the portal won't accept it.";
    $subject = "Emergency: Locked out of 2FA Account";

    echo "🎫 Ingesting Helpdesk Ticket: '{$subject}'\n";

    // 1. Determine Workflow & Route
    $workflow = $client->ticketWorkflow(
        ticket: $ticket,
        subject: $subject,
        availableDepartments: ['security', 'billing', 'general_support', 'vip_enterprise']
    );

    echo "\n✅ Workflow Recommendation:\n";
    echo "   • Action:     " . ($workflow['data']['action'] ?? 'escalate') . "\n";
    echo "   • Department: " . ($workflow['data']['department'] ?? 'security') . "\n";
    echo "   • Priority:   " . ($workflow['data']['priority'] ?? 'high') . "\n";
    echo "   • Reasoning:  " . ($workflow['data']['reasoning'] ?? 'N/A') . "\n";

    // 2. Draft Empathetic Support Ticket Reply
    echo "\n📨 Generating Professional Support Response...\n";
    $reply = $client->request('POST', 'ai/ticket-reply', [
        'ticket' => $ticket,
        'subject' => $subject,
        'customer_name' => 'Michael Chen',
        'business_name' => 'RSFlowHub Customer Support',
        'tone' => 'professional',
        'instructions' => 'Guide them on manual ID verification steps for recovery key reset.',
    ]);

    echo "\nDraft Ticket Reply:\n" . ($reply['data']['reply'] ?? $reply['data']['result']) . "\n";

} catch (RSFlowHubException $e) {
    echo "❌ RSFlowHub Error: {$e->getMessage()}\n";
}
