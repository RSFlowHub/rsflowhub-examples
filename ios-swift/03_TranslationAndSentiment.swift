//
//  03_TranslationAndSentiment.swift
//  RSFlowHub AI APIs - In-App Multilingual Translation & Feedback Sentiment
//

import Foundation

public final class MobileContentService {
    private let client: RSFlowHubClient

    public init(apiKey: String) {
        self.client = RSFlowHubClient(apiKey: apiKey)
    }

    /// Automatically translate user-generated app reviews or comments
    public func translateUserComment(
        _ text: String,
        into targetLanguages: [String] = ["Spanish", "French", "German"]
    ) async -> [String: String]? {
        print("🌍 Translating comment: \"\(text)\"...")
        do {
            let response = try await client.translate(
                text: text,
                targetLanguages: targetLanguages,
                tone: "friendly"
            )
            return response.data.translations
        } catch {
            print("❌ Translation failed: \(error.localizedDescription)")
            return nil
        }
    }

    /// Analyze user sentiment from App Store reviews or in-app feedback forms
    public func analyzeInAppFeedback(_ feedback: String) async -> SentimentResult? {
        print("🧠 Analyzing feedback sentiment: \"\(feedback)\"...")
        do {
            let response = try await client.sentiment(
                text: feedback,
                aspects: ["ui_design", "performance", "battery_usage"]
            )
            return response.data
        } catch {
            print("❌ Sentiment analysis failed: \(error.localizedDescription)")
            return nil
        }
    }
}
