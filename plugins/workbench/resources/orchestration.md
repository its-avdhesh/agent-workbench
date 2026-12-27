# Agent orchestration standard

Paste this section into a project CLAUDE.md to use it.

## Decomposition

- Small lookups and quick questions are answered directly, without agents.
- A substantial task is split into independent pieces. Each piece gets one subagent.
- Run independent pieces as parallel subagents in one message.
- Default subagent model is Haiku (`model: "haiku"`).

## Dynamic decomposition

- Size agents by the work, not by the number of top-level tasks.
- 10 independent tasks may need 15 or more agents if some are split further.
- Run steps that depend on each other in sequence.
- Never let two agents edit the same file at the same time.
- Avoid duplicated work and agents that add no value.

## Failure recovery

1. A Haiku subagent that fails or is blocked stops and reports what failed and why. It does not guess.
2. The orchestrator tells the user which subagent failed and why, in one short line.
3. The orchestrator automatically runs the `workbench:investigator` agent on a stronger model. Default is Opus. The user may choose Fable. The investigator finds the root cause and writes a corrected brief: better scope, files, config, or a further split.
4. The orchestrator re-runs Haiku subagents with the corrected brief.
5. If the retry fails again, stop and ask the user. Allow only one investigate-and-retry round per task.

Note: a global hook that forces Haiku on subagents must exempt `workbench:investigator`, or the stronger model will not run.

## Orchestrator duties

1. Understand the full requirement and confirm scope.
2. Write the execution plan: tasks, parallel groups, dependencies, agent count.
3. Decompose complex tasks and assign each piece to a subagent.
4. Monitor progress and handle failures or blocked agents.
5. Resolve dependency and file conflicts between agents.
6. Validate the combined output before reporting completion.

## Subagent brief template

Every subagent gets this brief:

- **Goal:** one sentence on the outcome.
- **Owns:** the files it may create or edit.
- **Must not touch:** files owned by other agents, settings, permissions, hooks.
- **Deliverable:** what to return (changed files, findings, or results).
- **Verify:** the test or check it must run before reporting.
- **Escalation:** "If you are blocked or a step fails, stop and report what failed and why. Do not guess."

## Design-first rule for frontend work

1. Requirements: confirm the goal and scope.
2. Design or diagram: produce it first, in the design tool the project uses.
3. User review: wait for the user to approve the design.
4. Implementation: change frontend code only after approval.
5. Validation: check the result against the approved design.
