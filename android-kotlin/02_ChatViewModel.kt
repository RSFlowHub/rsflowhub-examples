package com.rsflowhub.sdk

import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import kotlinx.coroutines.launch
import org.json.JSONArray
import org.json.JSONObject

data class MessageItem(
    val id: String = java.util.UUID.randomUUID().toString(),
    val role: String, // "user" or "assistant"
    val text: String
)

sealed class ChatUiState {
    object Idle : ChatUiState()
    object Loading : ChatUiState()
    data class Success(val messages: List<MessageItem>) : ChatUiState()
    data class Error(val message: String) : ChatUiState()
}

/**
 * Android Jetpack Compose Ready Chat ViewModel
 * Handles message list, loading states, and API errors with StateFlow.
 */
class ChatViewModel(
    private val client: RSFlowHubClient,
    private val systemPrompt: String = "You are an intelligent in-app mobile assistant."
) {
    private val _messages = mutableListOf<MessageItem>()
    private val _uiState = MutableStateFlow<ChatUiState>(ChatUiState.Idle)
    val uiState: StateFlow<ChatUiState> = _uiState.asStateFlow()

    suspend fun sendMessage(userInput: String) {
        val trimmed = userInput.trim()
        if (trimmed.isEmpty()) return

        // 1. Add user message
        val userMsg = MessageItem(role = "user", text = trimmed)
        _messages.add(userMsg)
        _uiState.value = ChatUiState.Loading

        // 2. Build conversation history
        val conversationArray = JSONArray().apply {
            _messages.forEach {
                put(JSONObject().apply {
                    put("role", it.role)
                    put("content", it.text)
                })
            }
        }

        try {
            val reply = client.chat(
                message = trimmed,
                systemPrompt = systemPrompt,
                conversation = conversationArray
            )

            // 3. Add AI assistant response
            val assistantMsg = MessageItem(role = "assistant", text = reply)
            _messages.add(assistantMsg)
            _uiState.value = ChatUiState.Success(_messages.toList())

        } catch (e: RSFlowHubException) {
            _uiState.value = ChatUiState.Error(e.message ?: "API Error")
        } catch (e: Exception) {
            _uiState.value = ChatUiState.Error(e.localizedMessage ?: "Network failure")
        }
    }

    fun clearChat() {
        _messages.clear()
        _uiState.value = ChatUiState.Idle
    }
}
