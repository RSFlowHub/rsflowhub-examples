# Contributing to RSFlowHub Examples

Thank you for your interest in contributing to the **RSFlowHub Examples** repository! We welcome contributions from developers worldwide to help build the best developer community and cookbook for Ready-to-Use AI APIs.

---

## 🌟 Ways to Contribute

1. **Add Code Snippets**: Add examples in new programming languages (e.g. Go, Ruby, Rust, C#, Java, Swift, Kotlin).
2. **Build Real-World Use Cases**: Contribute end-to-end applications demonstrating practical RSFlowHub integrations (e.g., Slack bots, Shopify apps, CRM webhooks, Chrome extensions).
3. **Report Issues & Bugs**: Found a typo, outdated parameter, or broken script? Let us know via GitHub Issues.
4. **Improve Documentation**: Enhance explanation guides, add architecture diagrams, or refine setup steps.

---

## 🚀 Getting Started

1. **Fork the Repository**: Click the **Fork** button at the top right of this repository.
2. **Clone your fork**:
   ```bash
   git clone https://github.com/YOUR-USERNAME/rsflowhub-examples.git
   cd rsflowhub-examples
   ```
3. **Create a new branch**:
   ```bash
   git checkout -b feat/my-new-example
   ```

---

## 📜 Code Style & Standards

- **Zero Hardcoded Secrets**: Never commit real API keys or sensitive credentials. Always load keys via environment variables (`RSFLOWHUB_API_KEY`) or `.env`.
- **Accurate Error Handling**: Handle API error states (`401 UNAUTHORIZED_API_KEY`, `402 INSUFFICIENT_CREDITS`, `422 VALIDATION_ERROR`) gracefully.
- **Clear Documentation**: Every script or project must have clean comments and an accompanying `README.md` with prerequisites and run instructions.
- **Runnable**: Ensure the code runs without syntax errors and has minimal external dependencies.

---

## 📬 Submitting a Pull Request

1. Commit your changes with a descriptive message:
   ```bash
   git commit -m "feat(python): add multi-turn chatbot conversation example"
   ```
2. Push your branch to GitHub:
   ```bash
   git push origin feat/my-new-example
   ```
3. Open a Pull Request against the `main` branch of `RSFlowHub/rsflowhub-examples`.
4. Fill out the PR template describing your changes.

---

## 💬 Community & Support

- **Platform**: [https://rsflowhub.com](https://rsflowhub.com)
- **API Documentation**: [https://rsflowhub.com/docs](https://rsflowhub.com/docs)
- **Developer Discord / Community**: Join our community discussions on GitHub Discussions.
