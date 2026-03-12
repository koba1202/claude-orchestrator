#!/usr/bin/env bash
# Delegate Work mode: Send a task to Codex with a specific prompt template.
# Usage: delegate_codex.sh <prompt_type> "<task_description_in_english>"
# prompt_type: design | debug | review | refactor | plan

set -euo pipefail

TYPE="${1:?Usage: delegate_codex.sh <prompt_type> \"<task_description>\"}"
TASK="${2:?Usage: delegate_codex.sh <prompt_type> \"<task_description>\"}"

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"
TMP_DIR="${PROJECT_ROOT}/tmp"
AGENTS_MD="${PROJECT_ROOT}/.codex/AGENTS.md"
PROMPT_FILE="${PROJECT_ROOT}/.codex/prompts/${TYPE}.md"

# Validate prompt type
if [[ ! -f "${PROMPT_FILE}" ]]; then
  echo "ERROR: Unknown prompt type '${TYPE}'. Available: design, debug, review, refactor, plan" >&2
  exit 1
fi

# Ensure tmp directory exists
mkdir -p "${TMP_DIR}"

TIMESTAMP=$(date +%s)
OUTPUT_FILE="${TMP_DIR}/codex_delegate_${TIMESTAMP}.json"

# Build the full prompt
AGENTS_INSTRUCTIONS=$(cat "${AGENTS_MD}")
PROMPT_TEMPLATE=$(cat "${PROMPT_FILE}")
FULL_PROMPT="${AGENTS_INSTRUCTIONS}

${PROMPT_TEMPLATE}

Task: ${TASK}"

# Execute Codex in workspace-write sandbox mode
if codex exec \
  -m gpt-5.2-codex \
  --sandbox workspace-write \
  --full-auto \
  -o "${OUTPUT_FILE}" \
  "${FULL_PROMPT}" >/dev/null 2>&1; then
  echo "${OUTPUT_FILE}"
else
  echo "ERROR: Codex delegation failed (exit code: $?)" >&2
  exit 1
fi
