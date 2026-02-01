# Plan Revision Stage

## Goal

Address issues from your self-assessment by updating both `spec.md` and `spec_review.md`

**Success criteria:**
- All concerns from spec_review.md are addressed (or flagged for human input)
- Both `spec.md` and `spec_review.md` are updated
- Test plan is complete and specific

## Context

**Issue:** #{{ issue_id }} - {{ issue_title }}
**Input file:** `{{ issue_dir_rel }}/spec_review.md`
**Output files:**
- `{{ issue_dir_rel }}/spec.md` (update with revisions)
- `{{ issue_dir_rel }}/spec_review.md` (update with "Revisions Made" section)

**Your Assessment:**
{% if spec_review_md %}
{{ spec_review_md }}
{% else %}
See `{{ issue_dir_rel }}/spec_review.md`
{% endif %}

## Task

Review your assessment and take action:

1. **Update `spec.md`** to address concerns from your assessment:
   - Fix gaps between problem and solution
   - Strengthen weak areas (test plan, file list, etc.)
   - Add any missing pieces you identified
   - Consider alternative approaches if your current one has issues

2. **Update `spec_review.md`** to reflect what you addressed:
   - Add a "Revisions Made" section at the end
   - Note which concerns were addressed and how
   - Update your confidence level if it changed
   - Update the verdict if the spec is now stronger

**If you're stuck or uncertain:**
Add a `## Needs Human Input` section to `spec_review.md` explaining:
- What you're unsure about
- What decisions you need help with
- Specific questions for the reviewer

This signals to the human reviewer that you need guidance, not just approval

**After Major Revisions:**
Run `agenttree next --reassess` to cycle back to plan_assess for another self-review. This verifies your revisions actually fixed the problems.

## Constraints

- Do NOT skip addressing identified issues
- Do NOT proceed if critical concerns are unresolved
- Do NOT cycle more than 2 times—if stuck, the problem needs re-scoping
- Do NOT implement code yet—that comes after human approval

## Verification

Before running `agenttree next`, verify:
- [ ] Each concern from spec_review.md is addressed (or flagged in "Needs Human Input")
- [ ] spec.md has clear approach with rationale
- [ ] spec_review.md has "Revisions Made" section documenting changes
- [ ] All files to modify are listed with exact paths
- [ ] Test plan lists specific test cases
- [ ] Implementation steps are numbered and concrete

---

## When You're Done

As always, run:

```
agenttree next
```

This validates your work and moves you to **plan_review** for human approval.

Use `agenttree next --reassess` if you made major revisions and want another self-review cycle.
