package com.rsflowhub.sdk

import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.json.JSONArray
import org.json.JSONObject
import java.io.BufferedReader
import java.io.InputStreamReader
import java.io.OutputStreamWriter
import java.net.HttpURLConnection
import java.net.URL

/**
 * RSFlowHub Android SDK Client
 * Lightweight Kotlin client built for Android (API 21+) and Kotlin Coroutines.
 * Uses standard Android platform libraries (zero mandatory third-party dependencies).
 */

data class ResponseMeta(
    val version: String,
    val timestamp: String
)

data class RSFlowHubResponse(
    val success: Boolean,
    val requestId: String,
    val data: JSONObject,
    val meta: ResponseMeta?
)

class RSFlowHubException(
    message: String,
    val statusCode: Int = 0,
    val errorCode: String? = null,
    val details: JSONObject? = null
) : Exception(message)

class RSFlowHubClient(
    private val apiKey: String,
    private val baseUrl: String = "https://rsflowhub.com/api/v1",
    private val timeoutMs: Int = 30000
) {

    /**
     * Executes HTTP POST request on IO dispatcher using Coroutines.
     */
    suspend fun post(endpoint: String, payload: JSONObject): RSFlowHubResponse = withContext(Dispatchers.IO) {
        val cleanEndpoint = endpoint.trimStart('/')
        val finalUrl = if (!cleanEndpoint.startsWith("v1/") && !baseUrl.contains("v1")) {
            "${baseUrl.trimEnd('/')}/v1/$cleanEndpoint"
        } else {
            "${baseUrl.trimEnd('/')}/$cleanEndpoint"
        }

        val url = URL(finalUrl)
        val conn = (url.openConnection() as HttpURLConnection).apply {
            requestMethod = "POST"
            connectTimeout = timeoutMs
            readTimeout = timeoutMs
            doInput = true
            doOutput = true
            setRequestProperty("Content-Type", "application/json")
            setRequestProperty("Accept", "application/json")
            setRequestProperty("X-API-Key", apiKey)
            setRequestProperty("User-Agent", "rsflowhub-android-sdk/1.0")
        }

        // Write Request Body
        OutputStreamWriter(conn.outputStream, "UTF-8").use { writer ->
            writer.write(payload.toString())
            writer.flush()
        }

        val statusCode = conn.responseCode
        val stream = if (statusCode in 200..299) conn.inputStream else conn.errorStream
        val responseBody = BufferedReader(InputStreamReader(stream, "UTF-8")).use { it.readText() }

        val json = try {
            JSONObject(responseBody)
        } catch (e: Exception) {
            throw RSFlowHubException("Invalid JSON server response: $responseBody", statusCode)
        }

        val isSuccess = json.optBoolean("success", false)
        if (!isSuccess || statusCode >= 400) {
            val errorObj = json.optJSONObject("error")
            val errorCode = errorObj?.optString("code") ?: json.optString("error_code", "HTTP_$statusCode")
            val errorMessage = errorObj?.optString("message") ?: json.optString("message", "Request failed with status $statusCode")
            val details = errorObj?.optJSONObject("details") ?: json.optJSONObject("details")
            throw RSFlowHubException(errorMessage, statusCode, errorCode, details)
        }

        val metaJson = json.optJSONObject("meta")
        val meta = if (metaJson != null) {
            ResponseMeta(
                version = metaJson.optString("version", "v1"),
                timestamp = metaJson.optString("timestamp", "")
            )
        } else null

        RSFlowHubResponse(
            success = true,
            requestId = json.optString("request_id", ""),
            data = json.optJSONObject("data") ?: JSONObject(),
            meta = meta
        )
    }

    /**
     * Chat Completion API
     */
    suspend fun chat(
        message: String,
        systemPrompt: String? = null,
        conversation: JSONArray? = null
    ): String {
        val payload = JSONObject().apply {
            put("message", message)
            systemPrompt?.let { put("system_prompt", it) }
            conversation?.let { put("conversation", it) }
        }
        val response = post("ai/chat", payload)
        val resultObj = response.data.optJSONObject("result")
        return resultObj?.optString("message") ?: response.data.optString("result", "")
    }

    /**
     * Multilingual Translation API
     */
    suspend fun translate(
        text: String,
        targetLanguages: List<String>,
        tone: String = "professional"
    ): JSONObject {
        val payload = JSONObject().apply {
            put("text", text)
            put("target_languages", JSONArray(targetLanguages))
            put("tone", tone)
        }
        return post("ai/translation", payload).data
    }

    /**
     * Aspect-Based Sentiment Analysis
     */
    suspend fun sentiment(text: String, aspects: List<String>? = null): JSONObject {
        val payload = JSONObject().apply {
            put("text", text)
            aspects?.let { put("aspects", JSONArray(it)) }
        }
        return post("ai/sentiment-analysis", payload).data
    }

    /**
     * Personally Identifiable Information (PII) Redaction
     */
    suspend fun redactPii(text: String, redactTypes: List<String> = listOf("names", "emails", "phones", "ssn")): String {
        val payload = JSONObject().apply {
            put("text", text)
            put("redact_types", JSONArray(redactTypes))
            put("redaction_style", "placeholder")
            put("return_entities", true)
        }
        val res = post("ai/pii-redaction", payload)
        return res.data.optString("redacted_text", text)
    }

    /**
     * Text Summarization
     */
    suspend fun summarize(text: String, length: String = "short", format: String = "bullet_points"): JSONObject {
        val payload = JSONObject().apply {
            put("text", text)
            put("length", length)
            put("format", format)
        }
        return post("ai/text-summarize", payload).data
    }

    /**
     * Comment Moderation
     */
    suspend fun moderateComment(comment: String, platform: String = "general"): JSONObject {
        val payload = JSONObject().apply {
            put("comment", comment)
            put("platform", platform)
        }
        return post("ai/comment-moderate", payload).data
    }

    /**
     * Customer Review Analysis
     */
    suspend fun reviewAnalyze(review: String, rating: Int? = null, context: String? = null): JSONObject {
        val payload = JSONObject().apply {
            put("review", review)
            rating?.let { put("rating", it) }
            context?.let { put("context", it) }
        }
        return post("ai/review-analyze", payload).data
    }

    /**
     * Support Ticket Workflow Routing
     */
    suspend fun ticketWorkflow(ticket: String, subject: String? = null, availableDepartments: List<String>? = null): JSONObject {
        val payload = JSONObject().apply {
            put("ticket", ticket)
            subject?.let { put("subject", it) }
            availableDepartments?.let { put("available_departments", JSONArray(it)) }
        }
        return post("ai/ticket-workflow", payload).data
    }
}
