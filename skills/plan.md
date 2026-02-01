# Plan Stage

## Goal

Create an implementation spec in `{{ issue_dir_rel }}/spec.md`

**Success criteria:**
- Plan starts with a Summary section for quick human review
- Approach is clearly explained with rationale (minimum 20 words)
- Every file to modify is listed with specific paths
- Test plan is concrete and comes BEFORE implementation
- Steps are detailed enough that someone else could follow them

## Context

**Issue:** #{{ issue_id }} - {{ issue_title }}
**Output file:** `{{ issue_dir_rel }}/spec.md`

**The Problem:**
{% if problem_md %}
{{ problem_md }}
{% else %}
See `{{ issue_dir_rel }}/problem.md`
{% endif %}

**Your Research:**
{% if research_md %}
{{ research_md }}
{% else %}
See `{{ issue_dir_rel }}/research.md`
{% endif %}

## Task

Think hard about the best approach before writing. Consider alternatives. Then create a concrete plan.

**IMPORTANT:** Your spec.md MUST start with a Summary section for quick human review:

```markdown
# Plan

## Summary
**Problem:** [1-2 sentence problem description]

**Recommended Solution:** [chosen approach - concise]

**Alternatives Considered:**
- Option A: [brief description] - [why not chosen]
- Option B: [brief description] - [why not chosen]

## Implementation Plan
[detailed plan follows...]
```

The Summary section is critical because humans will review your plan at plan_review stage.
A clear summary lets them quickly understand your approach without reading the full spec.

**Implementation Plan sections** (required):

**Approach**
- What solution did you choose?
- Why this approach over alternatives?
- What trade-offs are you making?

**Files to Modify**
- List every file you'll change or create
- Use `file:line` format where applicable
- No vague statements like "and other files as needed"

**Test Plan**
- What tests will you write FIRST?
- What scenarios will they cover?
- How will you verify the fix/feature works?

**Implementation Steps**
- Numbered list of concrete actions
- Each step should be atomic and clear
- Include expected outcomes for each step

**Risks & Considerations** (optional)
- What could go wrong?
- Edge cases?
- Backward compatibility?

## Constraints

- Do NOT write implementation code yet
- Do NOT modify source files
- Do NOT skip the test plan—TDD is enforced
- Do NOT use vague language like "update as needed"

## Verification

Before running `agenttree next`, verify:
- [ ] Summary section exists with Problem, Recommended Solution, and Alternatives
- [ ] Approach section has 20+ words of specific rationale
- [ ] Every file is listed with exact path
- [ ] Test plan lists specific test cases
- [ ] Implementation steps are numbered and concrete

---

## When You're Done

As always, run:

```
agenttree next
```

This validates your work and moves you to **plan_assess**.
