# Plan Assessment Stage

## Goal

Critically review your spec and document the assessment in `{{ issue_dir_rel }}/spec_review.md`

**Success criteria:**
- Honest evaluation of whether the spec solves the original problem
- Alternative approaches are considered
- Potential issues and assumptions are identified
- Clear verdict: ready for implementation or needs revision

## Context

**Issue:** #{{ issue_id }} - {{ issue_title }}
**Output file:** `{{ issue_dir_rel }}/spec_review.md`

**The Original Problem:**
{% if problem_md %}
{{ problem_md }}
{% else %}
See `{{ issue_dir_rel }}/problem.md`
{% endif %}

**Your Spec:**
{% if spec_md %}
{{ spec_md }}
{% else %}
See `{{ issue_dir_rel }}/spec.md`
{% endif %}

## Task

Be skeptical. Challenge your own plan. It's cheaper to fix problems now than during implementation.

**Does This Solve the Problem?** (required)
- Does the spec fully address the original problem?
- Are there gaps between problem and solution?
- Will this actually work?

**Alternative Approaches** (required)
- What other solutions could work?
- Why is your approach better?
- Is there a simpler way?

**Potential Issues** (required)
- What could go wrong?
- Edge cases you might have missed?
- Performance or security concerns?

**Assumptions** (required)
- What are you assuming to be true?
- Are these assumptions valid?
- What happens if they're wrong?

**Missing Pieces** (required)
- Anything unclear or underspecified?
- Dependencies not accounted for?
- Questions that need answers?

**Scope Check** (required - ALL boxes must be checked)
- [ ] **Proportional effort**: LOC matches problem severity (not 1000 lines for a 10-line problem)
- [ ] **Minimal dependencies**: No new packages unless absolutely necessary
- [ ] **Simplest solution**: This is the simplest approach, not over-engineered
- [ ] **Real problem**: Solves something actually broken, not theoretical/speculative
- [ ] **No gold-plating**: No unnecessary features, abstractions, or "nice to haves"

If any checkbox cannot be checked, the spec needs revision. Send yourself to plan_revise.

**Assessment Summary** (required)
- Confidence level: High / Medium / Low
- Recommended changes (if any)
- Verdict: Ready for implementation OR Needs revision

## Constraints

- Do NOT just say "looks good"—provide substantive critique
- Do NOT skip sections—each is required
- Do NOT be defensive—the goal is finding problems
- Do NOT approve if Scope Check fails—over-engineering wastes everyone's time

## Verification

Before running `agenttree next`, verify:
- [ ] Each section has substantive content (not just "N/A")
- [ ] At least one alternative approach is mentioned
- [ ] **ALL Scope Check boxes are checked** (if not, go to plan_revise)
- [ ] Assessment summary has a clear verdict
- [ ] You've honestly evaluated whether this will work

---

## When You're Done

As always, run:

```
agenttree next
```

This validates your work and moves you to **plan_revise**.
