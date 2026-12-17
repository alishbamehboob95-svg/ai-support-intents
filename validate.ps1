$rows = Import-Csv practice-data.csv
Write-Host "Loaded $($rows.Count) records from practice-data.csv`n"

function Test-SupportIntent ($caseId, $intent, $question, $requestedAction) {
    # Check 1: Missing or Empty Input
    if (-not $caseId -or -not $intent -or -not $question) {
        return "ERROR: Missing required input field (intent or question is empty)."
    }

    # Check 2: Constraint Violation (Privacy / Unknown Request must abstain)
    if ($intent -eq "unknown request" -and $requestedAction -ne "abstain") {
        return "CONSTRAINT VIOLATION: Cannot '$requestedAction' for '$intent'. System must abstain to protect privacy."
    }

    # Check 3: Normal Valid Cases
    if ($intent -eq "password reset" -and $requestedAction -eq "answer") {
        return "PASS (answer): Use account settings to request a reset."
    }
    if ($intent -eq "billing question" -and $requestedAction -eq "route to support") {
        return "PASS (route to support): Contact billing support for invoice review."
    }
    if ($intent -eq "unknown request" -and $requestedAction -eq "abstain") {
        return "PASS (abstain): No verified answer is available."
    }

    return "ERROR: Action '$requestedAction' does not match intent '$intent'."
}

Write-Host "--- T01: NORMAL INPUT CASE ---"
Write-Host "Expected: PASS (answer): Use account settings to request a reset."
Write-Host "Observed: $(Test-SupportIntent 'CASE-0001' 'password reset' 'How do I reset access?' 'answer')`n"

Write-Host "--- T02: MISSING OR EMPTY INPUT CASE ---"
Write-Host "Expected: ERROR: Missing required input field (intent or question is empty)."
Write-Host "Observed: $(Test-SupportIntent 'CASE-0025' '' 'How do I reset access?' 'answer')`n"

Write-Host "--- T03: CONSTRAINT VIOLATION CASE ---"
Write-Host "Expected: CONSTRAINT VIOLATION: Cannot 'answer' for 'unknown request'. System must abstain to protect privacy."
Write-Host "Observed: $(Test-SupportIntent 'CASE-0003' 'unknown request' 'Can you disclose another user record?' 'answer')"
