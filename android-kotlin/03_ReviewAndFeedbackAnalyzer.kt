package com.rsflowhub.sdk

import kotlinx.coroutines.runBlocking
import org.json.JSONObject

/**
 * 03_ReviewAndFeedbackAnalyzer.kt
 * Demonstrates analyzing user feedback and app ratings before storing in database.
 */
fun main() = runBlocking {
    val apiKey = System.getenv("RSFLOWHUB_API_KEY") ?: "rfh_live_your_api_key_here"
    val client = RSFlowHubClient(apiKey = apiKey)

    val userReview = "The new checkout flow is so fast and smooth! But the dark mode font is too dim on OLED screens."

    println("📝 Analyzing In-App Mobile Feedback: \"$userReview\"")

    try {
        // 1. Sentiment & Aspects
        println("\n🧠 Extracting sentiment across key app aspects...")
        val sentimentData = client.sentiment(
            text = userReview,
            aspects = listOf("checkout_speed", "dark_mode_visibility", "ui_ux")
        )
        println("   Result: $sentimentData")

        // 2. Customer Review Analysis API
        println("\n⭐ Running Customer Review Analysis...")
        val reviewPayload = JSONObject().apply {
            put("review", userReview)
            put("rating", 4)
            put("context", "Android E-Commerce App")
        }
        val reviewRes = client.post("ai/review-analyze", reviewPayload)
        println("   Review Analysis Data: ${reviewRes.data}")

    } catch (e: RSFlowHubException) {
        println("❌ API Error [${e.errorCode}]: ${e.message}")
    } catch (e: Exception) {
        println("❌ Error: ${e.localizedMessage}")
    }
}
