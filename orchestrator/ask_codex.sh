#!/usr/bin/env bash
# Analysis Only mode: Ask Codex for analysis without file modifications.
# Usage: ask_codex.sh "<question_in_english>"

set -euo pipefail

QUESTION="${1:?Usage: ask_codex.sh \"<question_in_english>\"}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
TMP_DIR="${PROJECT_ROOT}/tmp"
AGENTS_MD="${PROJECT_ROOT}/.codex/AGENTS.md"

# Ensure tmp directory exists
mkdir -p "${TMP_DIR}"

TIMESTAMP=$(date +%s)
OUTPUT_FILE="${TMP_DIR}/codex_analysis_${TIMESTAMP}.json"

# Build the prompt with AGENTS.md instructions
AGENTS_INSTRUCTIONS=$(cat "${AGENTS_MD}")
FULL_PROMPT="${AGENTS_INSTRUCTIONS}

Analyze: ${QUESTION}"

# Execute Codex in read-only sandbox mode
if codex exec \
  -m gpt-5.2-codex \
  --sandbox read-only \
  --full-auto \
  -o "${OUTPUT_FILE}" \
  "${FULL_PROMPT}" >/dev/null 2>&1; then
  echo "${OUTPUT_FILE}"
else
  echo "ERROR: Codex analysis failed (exit code: $?)" >&2
  exit 1
fi
