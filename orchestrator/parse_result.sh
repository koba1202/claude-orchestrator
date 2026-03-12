#!/usr/bin/env bash
# Parse Codex output JSON and display structured results.
# Usage: parse_result.sh <result_file_path>

set -euo pipefail

RESULT_FILE="${1:?Usage: parse_result.sh <result_file_path>}"

if [[ ! -f "${RESULT_FILE}" ]]; then
  echo "ERROR: Result file not found: ${RESULT_FILE}" >&2
  exit 1
fi

CONTENT=$(cat "${RESULT_FILE}")

# Try to extract JSON from markdown code blocks, or use raw content
JSON_CONTENT=$(echo "${CONTENT}" | sed -n '/^```json/,/^```$/p' | sed '1d;$d')
if [[ -z "${JSON_CONTENT}" ]]; then
  JSON_CONTENT="${CONTENT}"
fi

# Check if jq is available
if command -v jq &>/dev/null; then
  echo "=== Codex Analysis Result ==="
  echo ""

  SUMMARY=$(echo "${JSON_CONTENT}" | jq -r '.summary // "N/A"' 2>/dev/null || echo "N/A")
  echo "## Summary"
  echo "${SUMMARY}"
  echo ""

  RECOMMENDATION=$(echo "${JSON_CONTENT}" | jq -r '.recommendation // "N/A"' 2>/dev/null || echo "N/A")
  echo "## Recommendation"
  echo "${RECOMMENDATION}"
  echo ""

  TRADEOFFS=$(echo "${JSON_CONTENT}" | jq -r '.tradeoffs // "N/A"' 2>/dev/null || echo "N/A")
  echo "## Tradeoffs"
  echo "${TRADEOFFS}"
  echo ""

  CONFIDENCE=$(echo "${JSON_CONTENT}" | jq -r '.confidence // "N/A"' 2>/dev/null || echo "N/A")
  echo "## Confidence: ${CONFIDENCE}"
  echo ""

  # Warnings (only if non-empty)
  WARNINGS_COUNT=$(echo "${JSON_CONTENT}" | jq -r '.warnings | length' 2>/dev/null || echo "0")
  if [[ "${WARNINGS_COUNT}" -gt 0 ]] 2>/dev/null; then
    echo "## Warnings"
    echo "${JSON_CONTENT}" | jq -r '.warnings[]' 2>/dev/null | while IFS= read -r w; do
      echo "  - ${w}"
    done
    echo ""
  fi

  # Next steps
  echo "## Next Steps"
  echo "${JSON_CONTENT}" | jq -r '.next_steps[]' 2>/dev/null | while IFS= read -r step; do
    echo "  - ${step}"
  done
  echo ""

  # Options (if present)
  OPTIONS_COUNT=$(echo "${JSON_CONTENT}" | jq -r '.options | length' 2>/dev/null || echo "0")
  if [[ "${OPTIONS_COUNT}" -gt 0 ]] 2>/dev/null; then
    echo "## Options"
    echo "${JSON_CONTENT}" | jq -r '.options[] | "### \(.label)\n  Pros: \(.pros | join(", "))\n  Cons: \(.cons | join(", "))"' 2>/dev/null
    echo ""
  fi
else
  # Fallback: use sed for basic extraction (no grep -P dependency)
  echo "=== Codex Analysis Result ==="
  echo "(Note: Install jq for better JSON parsing)"
  echo ""

  extract_field() {
    local field="$1"
    local content="$2"
    echo "${content}" | sed -n "s/.*\"${field}\"[[:space:]]*:[[:space:]]*\"\([^\"]*\)\".*/\1/p" | head -1
  }

  echo "## Summary"
  extract_field "summary" "${JSON_CONTENT}"
  echo ""

  echo "## Recommendation"
  extract_field "recommendation" "${JSON_CONTENT}"
  echo ""

  echo "## Tradeoffs"
  extract_field "tradeoffs" "${JSON_CONTENT}"
  echo ""

  echo "## Confidence"
  extract_field "confidence" "${JSON_CONTENT}"
  echo ""

  echo "## Raw Output (install jq for structured parsing):"
  echo "${JSON_CONTENT}"
fi
