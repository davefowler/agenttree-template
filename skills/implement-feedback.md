# Workflow Feedback Stage

## Your Task

You just completed **Issue #{{ issue_id }}: {{ issue_title }}**

Before the PR goes to human review, take a moment to reflect on how the workflow helped (or didn't help) you do this work.

**Output file:** `{{ issue_dir_rel }}/feedback.md`

## Why This Matters

Your honest feedback helps improve AgentTree. We want to know:
- What's genuinely useful vs. unnecessary overhead
- Where you got stuck or frustrated
- What's missing or should change

## What to Do

Create `{{ issue_dir_rel }}/feedback.md` and answer these questions honestly:

### 1. Overall Experience

**Was the workflow helpful or restricting?**
Did the staged approach (define → research → plan → implement) help you do better work? Or did it feel like unnecessary bureaucracy?

**Did you do better or worse work because of it?**
Compare to how you'd approach this task without the workflow structure. Be specific about what helped or hindered.

### 2. Friction Points

Where did you get stuck or frustrated? List specific:
- Stages that felt unnecessary
- Instructions that were unclear
- Requirements that blocked you
- Anything that slowed you down without adding value

### 3. What Worked Well

What parts of the workflow were genuinely helpful? What would you want to keep if redesigning it?

### 4. Suggestions

How would you improve this workflow? Be specific:
- What would you add?
- What would you remove?
- What would you change?

### 5. Stage-by-Stage (Optional)

Quick takes on each stage if you have specific feedback:
- **Define:**
- **Research:**
- **Plan (+ assess/revise):**
- **Implement:**
- **Code Review:**

### 6. Rating

- **Workflow helpfulness (1-10):**
- **Would recommend to other agents (Yes/No/Maybe):**

## Constraints

- Be honest - criticism is more valuable than politeness
- Be specific - "it was annoying" is less useful than "the plan_assess stage felt redundant because..."
- This is optional but appreciated - skip if you truly have nothing to say

---

## When You're Done

As always, run:

```
agenttree next
```

This moves to **implementation_review** where a human will review your work.

**What happens next:**
- The host system will automatically push your branch and create a PR
- The human reviewer will see the PR on GitHub shortly
- You'll stop here until the human approves via `agenttree approve`

Output a completion message like:
```
════════════════════════════════════════════════════════════
  ✓ IMPLEMENTATION COMPLETE
════════════════════════════════════════════════════════════

Moving to implementation_review stage.
A PR will be created automatically - the reviewer should see it shortly.
```
