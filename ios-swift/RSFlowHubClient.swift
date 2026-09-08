//
//  RSFlowHubClient.swift
//  RSFlowHub AI APIs - Official Swift Client SDK
//
//  Requires: iOS 15.0+, macOS 12.0+, watchOS 8.0+, tvOS 15.0+
//  Zero external dependencies (uses native URLSession and Codable)
//

import Foundation

// MARK: - Error Taxonomy

public struct RSFlowHubErrorDetails: Codable {
    public let requiredCredits: Int?
    public let currentBalance: Int?
    public let topupUrl: String?

    enum CodingKeys: String, CodingKey {
        case requiredCredits = "required_credits"
        case currentBalance = "current_balance"
        case topupUrl = "topup_url"
    }
}

public struct ErrorBody: Codable {
    public let code: String?
    public let message: String
    public let details: RSFlowHubErrorDetails?
}

public struct RSFlowHubAPIError: Error, LocalizedError, Codable {
    public let success: Bool
    public let requestId: String?
    public let error: ErrorBody
    public let meta: ResponseMeta?

    enum CodingKeys: String, CodingKey {
        case success
        case requestId = "request_id"
        case error
        case meta
    }

    public var errorDescription: String? {
        if let code = error.code {
            return "[\(code)] \(error.message)"
        }
        return error.message
    }
}

// MARK: - Response Envelope & Meta

public struct ResponseMeta: Codable {
    public let version: String?
    public let timestamp: String?
}

public struct RSFlowHubResponse<T: Codable>: Codable {
    public let success: Bool
    public let requestId: String
    public let data: T
    public let meta: ResponseMeta?

    enum CodingKeys: String, CodingKey {
        case success
        case requestId = "request_id"
        case data
        case meta
    }
}

// MARK: - Data Models

public struct ChatMessageResult: Codable {
    public let message: String?
}

public struct ChatData: Codable {
    public let result: ChatMessageResult
}

public struct TranslationResult: Codable {
    public let originalText: String?
    public let translatedText: String?
    public let translations: [String: String]?

    enum CodingKeys: String, CodingKey {
        case originalText = "original_text"
        case translatedText = "translated_text"
        case translations
    }
}

public struct SentimentResult: Codable {
    public let overallSentiment: String?
    public let confidence: Double?
    public let aspects: [String: String]?

    enum CodingKeys: String, CodingKey {
        case overallSentiment = "overall_sentiment"
        case confidence
        case aspects
    }
}

public struct PiiRedactionResult: Codable {
    public let originalText: String?
    public let redactedText: String?
    public let entitiesDetected: [String]?

    enum CodingKeys: String, CodingKey {
        case originalText = "original_text"
        case redactedText = "redacted_text"
        case entitiesDetected = "entities_detected"
    }
}

// MARK: - Client SDK

public final class RSFlowHubClient {
    public let apiKey: String
    public let baseURL: URL
    private let session: URLSession

    public init(apiKey: String, baseURL: String = "https://rsflowhub.com/api/v1") {
        self.apiKey = apiKey
        self.baseURL = URL(string: baseURL.trimmingCharacters(in: CharacterSet(charactersIn: "/"))) ?? URL(string: "https://rsflowhub.com/api/v1")!

        let config = URLSessionConfiguration.default
        config.timeoutIntervalForRequest = 30.0
        self.session = URLSession(configuration: config)
    }

    /// Generic asynchronous request executor
    public func execute<Req: Encodable, Res: Codable>(
        endpoint: String,
        body: Req
    ) async throws -> RSFlowHubResponse<Res> {
        let cleanEndpoint = endpoint.trimmingCharacters(in: CharacterSet(charactersIn: "/"))
        let fullURL = baseURL.appendingPathComponent(cleanEndpoint)

        var request = URLRequest(url: fullURL)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        request.setValue(apiKey, forHTTPHeaderField: "X-API-Key")
        request.setValue("rsflowhub-swift-sdk/1.0", forHTTPHeaderField: "User-Agent")

        let encoder = JSONEncoder()
        request.httpBody = try encoder.encode(body)

        let (data, response) = try await session.data(for: request)

        guard let httpResponse = response as? HTTPURLResponse else {
            throw URLError(.badServerResponse)
        }

        let decoder = JSONDecoder()

        if httpResponse.statusCode != 200 {
            if let apiError = try? decoder.decode(RSFlowHubAPIError.self, from: data) {
                throw apiError
            }
            throw NSError(
                domain: "RSFlowHubError",
                code: httpResponse.statusCode,
                userInfo: [NSLocalizedDescriptionKey: "HTTP \(httpResponse.statusCode): \(String(data: data, encoding: .utf8) ?? "Unknown server response")"]
            )
        }

        return try decoder.decode(RSFlowHubResponse<Res>.self, from: data)
    }

    // MARK: - Convenience Methods

    /// Send a chat completion request
    public func chat(
        message: String,
        systemPrompt: String? = nil,
        conversation: [[String: String]]? = nil
    ) async throws -> RSFlowHubResponse<ChatData> {
        var payload: [String: AnyEncodable] = ["message": AnyEncodable(message)]
        if let systemPrompt = systemPrompt {
            payload["system_prompt"] = AnyEncodable(systemPrompt)
        }
        if let conversation = conversation {
            payload["conversation"] = AnyEncodable(conversation)
        }
        return try await execute(endpoint: "ai/chat", body: payload)
    }

    /// Translate text into one or more languages
    public func translate(
        text: String,
        targetLanguages: [String],
        tone: String = "professional"
    ) async throws -> RSFlowHubResponse<TranslationResult> {
        let payload: [String: AnyEncodable] = [
            "text": AnyEncodable(text),
            "target_languages": AnyEncodable(targetLanguages),
            "tone": AnyEncodable(tone)
        ]
        return try await execute(endpoint: "ai/translation", body: payload)
    }

    /// Analyze sentiment of user text
    public func sentiment(
        text: String,
        aspects: [String]? = nil
    ) async throws -> RSFlowHubResponse<SentimentResult> {
        var payload: [String: AnyEncodable] = ["text": AnyEncodable(text)]
        if let aspects = aspects {
            payload["aspects"] = AnyEncodable(aspects)
        }
        return try await execute(endpoint: "ai/sentiment-analysis", body: payload)
    }

    /// Redact Personally Identifiable Information (PII)
    /// Redact Personally Identifiable Information (PII)
    public func redactPii(
        text: String,
        redactTypes: [String] = ["names", "emails", "phones", "ssn"]
    ) async throws -> RSFlowHubResponse<PiiRedactionResult> {
        let payload: [String: AnyEncodable] = [
            "text": AnyEncodable(text),
            "redact_types": AnyEncodable(redactTypes),
            "redaction_style": AnyEncodable("placeholder"),
            "return_entities": AnyEncodable(true)
        ]
        return try await execute(endpoint: "ai/pii-redaction", body: payload)
    }

    /// Text Summarization
    public func summarize(
        text: String,
        length: String = "short",
        format: String = "bullet_points"
    ) async throws -> RSFlowHubResponse<[String: AnyCodable]> {
        let payload: [String: AnyEncodable] = [
            "text": AnyEncodable(text),
            "length": AnyEncodable(length),
            "format": AnyEncodable(format)
        ]
        return try await execute(endpoint: "ai/text-summarize", body: payload)
    }

    /// Comment Moderation
    public func moderateComment(
        comment: String,
        platform: String = "general"
    ) async throws -> RSFlowHubResponse<[String: AnyCodable]> {
        let payload: [String: AnyEncodable] = [
            "comment": AnyEncodable(comment),
            "platform": AnyEncodable(platform)
        ]
        return try await execute(endpoint: "ai/comment-moderate", body: payload)
    }

    /// Review Analysis
    public func reviewAnalyze(
        review: String,
        rating: Int? = nil,
        context: String? = nil
    ) async throws -> RSFlowHubResponse<[String: AnyCodable]> {
        var payload: [String: AnyEncodable] = [
            "review": AnyEncodable(review)
        ]
        if let rating = rating {
            payload["rating"] = AnyEncodable(rating)
        }
        if let context = context {
            payload["context"] = AnyEncodable(context)
        }
        return try await execute(endpoint: "ai/review-analyze", body: payload)
    }

    /// Support Ticket Workflow Routing
    public func ticketWorkflow(
        ticket: String,
        subject: String? = nil,
        availableDepartments: [String]? = nil
    ) async throws -> RSFlowHubResponse<[String: AnyCodable]> {
        var payload: [String: AnyEncodable] = [
            "ticket": AnyEncodable(ticket)
        ]
        if let subject = subject {
            payload["subject"] = AnyEncodable(subject)
        }
        if let availableDepartments = availableDepartments {
            payload["available_departments"] = AnyEncodable(availableDepartments)
        }
        return try await execute(endpoint: "ai/ticket-workflow", body: payload)
    }
}

// MARK: - Helper Type for Dynamic JSON Encoding & Decoding

public struct AnyEncodable: Encodable {
    private let encodeFunc: (Encoder) throws -> Void

    public init<T: Encodable>(_ value: T) {
        self.encodeFunc = { encoder in
            try value.encode(to: encoder)
        }
    }

    public func encode(to encoder: Encoder) throws {
        try encodeFunc(encoder)
    }
}

public struct AnyCodable: Codable {
    public let value: Any

    public init(_ value: Any) {
        self.value = value
    }

    public init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        if let intVal = try? container.decode(Int.self) {
            self.value = intVal
        } else if let doubleVal = try? container.decode(Double.self) {
            self.value = doubleVal
        } else if let boolVal = try? container.decode(Bool.self) {
            self.value = boolVal
        } else if let strVal = try? container.decode(String.self) {
            self.value = strVal
        } else if let dictVal = try? container.decode([String: AnyCodable].self) {
            self.value = dictVal.mapValues { $0.value }
        } else if let arrayVal = try? container.decode([AnyCodable].self) {
            self.value = arrayVal.map { $0.value }
        } else {
            self.value = ()
        }
    }

    public func encode(to encoder: Encoder) throws {
        var container = encoder.singleValueContainer()
        switch value {
        case let num as Int:
            try container.encode(num)
        case let num as Double:
            try container.encode(num)
        case let bool as Bool:
            try container.encode(bool)
        case let str as String:
            try container.encode(str)
        case let dict as [String: AnyCodable]:
            try container.encode(dict)
        case let arr as [AnyCodable]:
            try container.encode(arr)
        default:
            break
        }
    }
}
