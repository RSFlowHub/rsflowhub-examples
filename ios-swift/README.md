# RSFlowHub AI APIs — iOS & Swift Examples 🍎

Native, zero-dependency Swift 5.9+ integration guides and reusable SDK classes for iOS, iPadOS, macOS, and watchOS.

## 🌟 Highlights

- **Pure Swift Concurrency**: Uses native `async` / `await` and `URLSession`.
- **Zero Third-Party Dependencies**: No CocoaPods, Carthage, or heavyweight dependencies required.
- **SwiftUI Ready**: Includes a production-grade `ChatViewModel` (`ObservableObject`) with `State` management, loading indicators, and telemetry tracking.
- **Strong Typing**: Implements `Codable` structs matching RSFlowHub's immutable JSON response envelopes.

---

## 🚀 Setup & Integration

### 1. Add `RSFlowHubClient.swift` to your Xcode Project
Simply drag [`RSFlowHubClient.swift`](RSFlowHubClient.swift) directly into your Xcode project tree.

### 2. Configure Your API Key
```swift
import Foundation

let client = RSFlowHubClient(apiKey: "rfh_live_your_actual_key_here")
```

---

## 📱 SwiftUI Chat Example

Here is how easily you can bind `ChatViewModel` to a SwiftUI View:

```swift
import SwiftUI

struct ChatView: View {
    @StateObject private var viewModel = ChatViewModel(apiKey: "rfh_live_...")

    var body: some View {
        VStack {
            // Message List
            ScrollView {
                ForEach(viewModel.messages) { msg in
                    HStack {
                        if msg.role == "user" { Spacer() }
                        Text(msg.content)
                            .padding()
                            .background(msg.role == "user" ? Color.blue : Color.gray.opacity(0.2))
                            .foregroundColor(msg.role == "user" ? .white : .primary)
                            .cornerRadius(12)
                        if msg.role == "assistant" { Spacer() }
                    }
                    .padding(.horizontal)
                }
            }

            // Input Bar
            HStack {
                TextField("Ask anything...", text: $viewModel.inputText)
                    .textFieldStyle(.roundedBorder)

                Button("Send") {
                    Task {
                        await viewModel.sendMessage()
                    }
                }
                .disabled(viewModel.isLoading)
            }
            .padding()
        }
    }
}
```

---

## 📜 Files in this Directory

| File | Type | Description |
| :--- | :--- | :--- |
| [`RSFlowHubClient.swift`](RSFlowHubClient.swift) | Core SDK | Native Swift client wrapper for RSFlowHub REST APIs |
| [`01_Quickstart.swift`](01_Quickstart.swift) | CLI / Playground | Minimal 30-second asynchronous API call |
| [`02_ChatViewModel.swift`](02_ChatViewModel.swift) | SwiftUI ViewModel | Full-featured chat coordinator handling loading states & history |
| [`03_TranslationAndSentiment.swift`](03_TranslationAndSentiment.swift) | Service | Mobile in-app translation and review sentiment analysis |
