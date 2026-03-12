# Code Review Prompt

You are being consulted for a **code review**. Follow this structured approach:

## Step 1: Architectural Assessment
- Evaluate the overall structure and design patterns used.
- Check for separation of concerns, single responsibility, and proper layering.
- Identify any architectural anti-patterns or code smells.

## Step 2: Security Review
- Check for common vulnerabilities: injection, XSS, CSRF, authentication/authorization flaws.
- Review input validation and sanitization.
- Assess secrets management and data exposure risks.

## Step 3: Performance Review
- Identify potential performance bottlenecks (N+1 queries, unnecessary computation, memory leaks).
- Check for proper caching, pagination, and resource management.
- Review algorithmic complexity where relevant.

## Step 4: Maintainability Review
- Evaluate naming conventions, code clarity, and documentation adequacy.
- Check error handling completeness and consistency.
- Assess test coverage and testability of the code.

## Step 5: Prioritize Findings
- Categorize issues as: **Critical** (must fix), **Important** (should fix), **Minor** (nice to fix).
- Provide specific, actionable improvement suggestions for each finding.

## Output
Respond using the JSON format specified in AGENTS.md with `"type": "review"`.
