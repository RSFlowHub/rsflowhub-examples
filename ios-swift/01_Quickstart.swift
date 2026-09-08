//
//  01_Quickstart.swift
//  RSFlowHub AI APIs - 30-Second Swift Quickstart
//

import Foundation

@main
struct Quickstart {
    static func main() async {
        let apiKey = ProcessInfo.processInfo.environment["RSFLOWHUB_API_KEY"] ?? "rfh_live_your_api_key_here"
        let client = RSFlowHubClient(apiKey: apiKey)

        print("🚀 [iOS/Swift] Sending Chat Completion Request...")

        do {
            let response = try await client.chat(
                message: "Explain the Swift concurrency model (async/await and actors) in two crisp sentences.",
                systemPrompt: "You are an Apple Developer Academy lead mentor."
            )

            print("\n✅ AI Response:")
            print(response.data.result.message ?? "No content")

            if let meta = response.meta {
                print("\n📋 Meta:")
                print("   • Request ID: \(response.requestId)")
                print("   • Version: \(meta.version ?? "v1")")
                print("   • Timestamp: \(meta.timestamp ?? "N/A")")
            }
        } catch let error as RSFlowHubAPIError {
            print("\n❌ RSFlowHub API Error [\(error.error.code ?? "UNKNOWN")]: \(error.error.message)")
            if let details = error.error.details, let topup = details.topupUrl {
                print("   • Top up URL: \(topup)")
            }
        } catch {
            print("\n❌ Network / System Error: \(error.localizedDescription)")
        }
    }
}
