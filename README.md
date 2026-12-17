# Support Knowledge Assistant – Intent Matrix & Test Cases

## 1. Project Introduction
This project is part of the Artificial Intelligence Internship (Task 01).
The objective is to group customer support questions by intent, define expected answers and abstention rules (`intent-matrix.json`), and validate system behavior using automated test cases.

## 2. Intent Matrix & Policy Rules
Based on the 24 synthetic records in `practice-data.csv`, support queries are categorized into three intents:
- **`password reset` → `answer`**: Provides direct self-service instructions (*"Use account settings to request a reset."*).
- **`billing question` → `route to support`**: Routes financial/invoice queries to human support (*"Contact billing support for invoice review."*).
- **`unknown request` → `abstain`**: Strictly abstains from answering out-of-scope or private data requests (*"No verified answer is available."*).

## 3. Input Data & Original-to-Output Workflow
- **Original Inputs (`practice-data.csv` & `data-dictionary.csv`):** Kept completely unmodified with 24 synthetic records and 5 fields (`case_id`, `intent`, `question`, `reference_answer`, `expected_action`).
- **Generated Outputs:** `intent-matrix.json`, `validate.ps1`, `validation-template.csv`, `evidence.png`, and `README.md`.

## 4. Tools Used
- Visual Studio Code
- PowerShell (for validation testing)
- JSON & CSV
- Markdown

## 5. Assumptions & Constraints
- **Strict Privacy / Abstention:** Any request asking for another user's private record (`unknown request`) must trigger an `abstain` action and never leak data.
- **No Silent Replacement:** Missing or empty required fields (`intent` or `question`) trigger an explicit validation error and are never silently filled.
- **Synthetic Data Only:** No real customer records, API keys, or production systems are used.

## 6. Setup & How to Reproduce
1. Open the `AI-Support-Intents-Project` folder in Visual Studio Code.
2. Open the integrated PowerShell terminal.
3. Run the following commands to execute all 3 validation cases:
   ```powershell
   Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
   .\validate.ps1
