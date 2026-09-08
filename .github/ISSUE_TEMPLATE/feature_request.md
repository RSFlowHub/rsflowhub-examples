name: Feature Request / Example Suggestion
description: Suggest a new code example, language SDK wrapper, or real-world use-case blueprint.
title: "[FEATURE]: "
labels: ["enhancement"]
body:
  - type: markdown
    attributes:
      value: |
        Have an idea for a new language sample, integration recipe, or use case? Tell us about it!
  - type: dropdown
    id: category
    attributes:
      label: Target Category
      options:
        - New Programming Language (e.g. Go, Rust, Ruby, C#, Java)
        - New Real-World Use Case Blueprint
        - Client Wrapper / SDK Improvement
        - Postman / OpenAPI Enhancements
        - Other
    validations:
      required: true
  - type: textarea
    id: proposal
    attributes:
      label: Proposal Description
      description: What example or feature would you like to see added?
    validations:
      required: true
  - type: textarea
    id: motivation
    attributes:
      label: Motivation / Use Case
      description: Why would this be helpful to other developers using RSFlowHub?
