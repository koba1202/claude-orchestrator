# Complex Task Planning Prompt

You are being consulted to **plan a complex task**. Follow this structured approach:

## Step 1: Decompose the Task
- Break the task into discrete, well-defined subtasks.
- Identify dependencies between subtasks (what must happen before what).
- Estimate relative complexity of each subtask (low / medium / high).

## Step 2: Determine Execution Order
- Arrange subtasks in optimal execution order considering dependencies.
- Identify which subtasks can be parallelized.
- Define clear completion criteria for each subtask.

## Step 3: Identify Risks and Alternatives
- For each subtask, identify what could go wrong.
- Propose fallback approaches for high-risk steps.
- Note any external dependencies or blockers.

## Step 4: Define Milestones
- Group subtasks into logical milestones.
- Each milestone should produce a testable, demonstrable outcome.
- Suggest verification steps for each milestone.

## Output
Respond using the JSON format specified in AGENTS.md with `"type": "plan"`.
