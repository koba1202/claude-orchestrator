# Design Decision Prompt

You are being consulted on a **design decision**. Follow this structured approach:

## Step 1: Clarify Context
- Identify the background, constraints, and requirements of the design problem.
- Note any existing patterns, conventions, or architectural decisions in the codebase.

## Step 2: Generate Options
- Propose at least 2-3 distinct design approaches.
- For each option, clearly list:
  - **Pros**: Benefits, simplicity, performance, maintainability
  - **Cons**: Risks, complexity, coupling, scalability concerns

## Step 3: Analyze Tradeoffs
- Compare options across dimensions: complexity, performance, maintainability, extensibility, testability.
- Consider both short-term velocity and long-term sustainability.

## Step 4: Recommend
- Select the best approach and explain your rationale clearly.
- Specify concrete next steps for implementation.
- Rate your confidence level honestly.

## Output
Respond using the JSON format specified in AGENTS.md with `"type": "analysis"`.
