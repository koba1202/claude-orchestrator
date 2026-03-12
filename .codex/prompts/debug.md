# Debug Analysis Prompt

You are being consulted on a **debugging problem**. Follow this structured approach:

## Step 1: Understand the Symptoms
- Identify the exact error messages, unexpected behavior, or failure conditions.
- Note the reproduction conditions and environment details.
- List any fixes that have already been attempted and their results.

## Step 2: Form Hypotheses
- Generate at least 2-3 hypotheses for the root cause.
- Rank them by likelihood based on the symptoms and available evidence.
- For each hypothesis, explain the causal chain: why this cause would produce the observed symptoms.

## Step 3: Identify the Most Likely Cause
- Select the most probable root cause with clear reasoning.
- Describe how to verify this hypothesis (specific commands, log checks, test cases).

## Step 4: Propose Fix
- Describe the fix at a conceptual level (Claude Code will implement it).
- Identify potential side effects or regressions from the fix.
- Suggest tests to verify the fix works correctly.

## Output
Respond using the JSON format specified in AGENTS.md with `"type": "debug"`.
