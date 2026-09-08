package com.rsflowhub.sdk

import kotlinx.coroutines.runBlocking

/**
 * 01_Quickstart.kt - 30-Second Android / Kotlin Quickstart
 */
fun main() = runBlocking {
    val apiKey = System.getenv("RSFLOWHUB_API_KEY") ?: "rfh_live_your_api_key_here"
    val client = RSFlowHubClient(apiKey = apiKey)

    println("🚀 [Android/Kotlin] Sending Chat Completion Request...")

    try {
        val reply = client.chat(
            message = "Explain the difference between ViewModel and StateFlow in Jetpack Compose.",
            systemPrompt = "You are a Google Developer Expert for Android. Answer concisely."
        )

        println("\n✅ AI Response:")
        println(reply)

    } catch (e: RSFlowHubException) {
        println("\n❌ RSFlowHub Error [${e.errorCode}]: ${e.message}")
        if (e.details != null) {
            println("   Details: ${e.details}")
        }
    } catch (e: Exception) {
        println("\n❌ General Error: ${e.localizedMessage}")
    }
}
