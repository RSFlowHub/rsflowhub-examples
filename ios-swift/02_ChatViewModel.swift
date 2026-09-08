//
//  02_ChatViewModel.swift
//  RSFlowHub AI APIs - Production SwiftUI Chat ViewModel
//

import Foundation
import Combine

public struct ChatMessage: Identifiable, Equatable {
    public let id = UUID()
    public let role: String // "user" or "assistant"
    public let content: String
    public let timestamp = Date()
}

@MainActor
public final class ChatViewModel: ObservableObject {
    @Published public var messages: [ChatMessage] = []
    @Published public var inputText: String = ""
    @Published public var isLoading: Bool = false
    @Published public var errorMessage: String? = nil
    @Published public var remainingCredits: Int? = nil

    private let client: RSFlowHubClient
    private let systemPrompt: String

    public init(
        apiKey: String,
        systemPrompt: String = "You are a helpful and polite in-app AI assistant."
    ) {
        self.client = RSFlowHubClient(apiKey: apiKey)
        self.systemPrompt = systemPrompt
    }

    /// Send a user message and await streaming / assistant response
    public func sendMessage() async {
        let trimmed = inputText.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return }

        // 1. Add User Message to UI
        let userMessage = ChatMessage(role: "user", content: trimmed)
        messages.append(userMessage)
        inputText = ""
        isLoading = true
        errorMessage = nil

        // 2. Build conversation history format for RSFlowHub
        let history = messages.map { ["role": $0.role, "content": $0.content] }

        do {
            let response = try await client.chat(
                message: trimmed,
                systemPrompt: systemPrompt,
                conversation: history
            )

            // 3. Append Assistant Message
            let replyText = response.data.result.message ?? "No response"
            let assistantMessage = ChatMessage(role: "assistant", content: replyText)
            messages.append(assistantMessage)
        } catch let apiError as RSFlowHubAPIError {
            self.errorMessage = apiError.error.message
        } catch {
            self.errorMessage = "Failed to connect to AI server: \(error.localizedDescription)"
        }

        isLoading = false
    }

    /// Reset conversation
    public func clearChat() {
        messages.removeAll()
        errorMessage = nil
    }
}
