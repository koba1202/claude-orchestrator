# Refactoring Proposal Prompt

You are being consulted on a **refactoring task**. Follow this structured approach:

## Step 1: Diagnose Current Issues
- Identify specific problems with the current design (duplication, tight coupling, complexity, etc.).
- Quantify the impact: how do these issues affect development velocity, bug rate, or maintainability?

## Step 2: Define Target State
- Describe the desired design after refactoring.
- Explain the principles guiding the refactoring (DRY, SRP, dependency inversion, etc.).
- Clarify what should NOT change (preserved behavior, interfaces, contracts).

## Step 3: Plan Migration Steps
- Break the refactoring into small, safe, incremental steps.
- Each step should be independently testable and deployable.
- Order steps to minimize risk: start with the safest changes.

## Step 4: Assess Risks
- Identify what could go wrong at each step.
- Propose mitigation strategies (feature flags, parallel implementations, rollback plans).
- Estimate the confidence level for each step.

## Output
Respond using the JSON format specified in AGENTS.md with `"type": "plan"`.
