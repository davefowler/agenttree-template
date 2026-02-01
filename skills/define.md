# Define Stage

## Goal

Define the problem clearly in `{{ issue_dir_rel }}/problem.md`

**Success criteria:**
- Problem statement is specific and actionable (minimum 20 words)
- Context includes relevant file paths
- At least one possible solution is proposed

## Context

**Issue:** #{{ issue_id }} - {{ issue_title }}
**Output file:** `{{ issue_dir_rel }}/problem.md`

## Task

1. **Investigate** - Explore the codebase to understand the issue. Read relevant files. If it's a bug, try to reproduce it.

2. **Document** - Fill out `problem.md` with:

   **Problem Statement** (required)
   - What is the current behavior?
   - What should happen instead?
   - Be specific—vague descriptions like "it doesn't work" are not acceptable

   **Context** (required)
   - Why does this matter?
   - Relevant file paths using `file:line` format
   - Any background information

   **Possible Solutions** (required)
   - List at least one concrete approach
   - You don't need to pick the best one yet—that's for the plan stage

   **Research Questions** (required)
   - What do you need to understand before implementing?
   - List 3-5 specific questions to investigate in the research stage
   - Examples: "How does X currently handle Y?", "Where is Z configured?", "What pattern does the codebase use for W?"

## Constraints

- Do NOT write code or implement solutions
- Do NOT modify source files
- Do NOT skip investigation—understand before documenting
- Do NOT use vague language like "improve" or "fix issues"

## Verification

Before running `agenttree next`, verify:
- [ ] Problem statement has 20+ words of specific content
- [ ] At least one file path is referenced
- [ ] At least one possible solution is listed
- [ ] 3-5 research questions are listed
- [ ] No placeholder text or HTML comments remain in required sections

---

## When You're Done

As always, run:

```
agenttree next
```

This validates your work and moves you to the next stage (or tells you what to fix).
