name: Bug Report
description: Report a broken code example, inaccurate parameter, or bug in rsflowhub-examples.
title: "[BUG]: "
labels: ["bug"]
body:
  - type: markdown
    attributes:
      value: |
        Thanks for taking the time to report an issue! Please verify you are using the latest version before filing.
  - type: dropdown
    id: language
    attributes:
      label: Programming Language / Category
      description: Which language or section does this bug relate to?
      options:
        - cURL / Shell
        - Python
        - JavaScript / Node.js
        - PHP
        - Postman Collection
        - Real-World Use Cases
        - Documentation / README
    validations:
      required: true
  - type: textarea
    id: endpoint
    attributes:
      label: Target RSFlowHub API Endpoint
      description: E.g., `POST /api/v1/ai/translation` or `POST /api/v1/ai/chat`
      placeholder: POST /api/v1/ai/...
  - type: textarea
    id: description
    attributes:
      label: Problem Description
      description: Clear and concise description of what the problem is.
    validations:
      required: true
  - type: textarea
    id: reproduction
    attributes:
      label: Steps to Reproduce
      description: Detailed steps or minimal code to reproduce the issue.
      placeholder: |
        1. Set RSFLOWHUB_API_KEY
        2. Run python script: python 01_quickstart.py
        3. See error ...
    validations:
      required: true
  - type: textarea
    id: expected
    attributes:
      label: Expected Behavior
      description: What did you expect to happen?
    validations:
      required: true
