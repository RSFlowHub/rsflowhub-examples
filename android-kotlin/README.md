# RSFlowHub AI APIs — Android & Kotlin Examples 🤖

Native Kotlin examples and lightweight client classes for Android applications (API 21+) using **Kotlin Coroutines** and **Jetpack Compose**.

## 🌟 Features

- **Kotlin Coroutines (`suspend`)**: Seamless async networking with `Dispatchers.IO`.
- **Zero Heavy Third-Party Overhead**: Uses built-in Android platform components (`HttpURLConnection`, `org.json`), making it compatible with any Android Gradle setup.
- **Jetpack Compose Ready**: Includes `ChatViewModel` using Kotlin `StateFlow` for reactive UI state rendering.
- **ProGuard / R8 Compatible**: Works without complex reflection rules.

---

## 🚀 Setup & Integration

### 1. Add Internet Permission
Ensure your Android app's `AndroidManifest.xml` has the internet permission:
```xml
<manifest ...>
    <uses-permission android:name="android.permission.INTERNET" />
    ...
</manifest>
```

### 2. Copy `RSFlowHubClient.kt`
Copy [`RSFlowHubClient.kt`](RSFlowHubClient.kt) into your Android Studio project under `com.yourapp.network` (or appropriate package).

### 3. Initialize the Client
```kotlin
val client = RSFlowHubClient(apiKey = "rfh_live_your_actual_key_here")
```

---

## 📱 Jetpack Compose UI Binding Example

```kotlin
@Composable
fun ChatScreen(viewModel: ChatViewModel) {
    val uiState by viewModel.uiState.collectAsState()
    var inputText by remember { mutableStateOf("") }
    val coroutineScope = rememberCoroutineScope()

    Column(modifier = Modifier.fillMaxSize().padding(16.dp)) {
        // Message list
        LazyColumn(modifier = Modifier.weight(1f)) {
            if (uiState is ChatUiState.Success) {
                val messages = (uiState as ChatUiState.Success).messages
                items(messages) { msg ->
                    Text(
                        text = "${msg.role.uppercase()}: ${msg.text}",
                        modifier = Modifier.padding(vertical = 4.dp)
                    )
                }
            }
        }

        // Input row
        Row(modifier = Modifier.fillMaxWidth()) {
            TextField(
                value = inputText,
                onValueChange = { inputText = it },
                modifier = Modifier.weight(1f),
                placeholder = { Text("Ask RSFlowHub...") }
            )
            Button(onClick = {
                coroutineScope.launch {
                    viewModel.sendMessage(inputText)
                    inputText = ""
                }
            }) {
                Text("Send")
            }
        }
    }
}
```

---

## 📜 Files in this Directory

| File | Purpose | Description |
| :--- | :--- | :--- |
| [`RSFlowHubClient.kt`](RSFlowHubClient.kt) | Core SDK | Native Kotlin client class using Coroutines (`suspend`) |
| [`01_Quickstart.kt`](01_Quickstart.kt) | CLI / Script | Minimal 30-second coroutine chat request |
| [`02_ChatViewModel.kt`](02_ChatViewModel.kt) | Jetpack Compose | Reactive `ViewModel` managing chat state with `StateFlow` |
| [`03_ReviewAndFeedbackAnalyzer.kt`](03_ReviewAndFeedbackAnalyzer.kt) | Service | In-app customer review & sentiment analysis |
