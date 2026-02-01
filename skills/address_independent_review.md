# Address Independent Code Review

## Your Role

You are the **implementing agent** returning to address feedback from the independent code reviewer. A separate agent reviewed your work and requested changes.

## Goal

Address the review feedback and document your changes in `{{ issue_dir_rel }}/independent_review_response.md`

**Success criteria:**
- All reviewer concerns addressed in code
- Tests still pass
- Response document explains what you changed

## Context

**Issue:** #{{ issue_id }} - {{ issue_title }}
**Output file:** `{{ issue_dir_rel }}/independent_review_response.md`

## Review Feedback

{% if latest_independent_review %}
The reviewer's feedback is below:

---
{{ latest_independent_review }}
---
{% else %}
Read the latest `independent_review_v*.md` file in your issue directory to see the reviewer's feedback.
{% endif %}

## Task

1. **Understand the feedback**
   - Read the review carefully
   - Identify specific issues that need fixing
   - Note any misunderstandings (you may need to clarify, not change)

2. **Make the requested changes**
   - Fix bugs the reviewer identified
   - Address code quality concerns
   - Add missing tests if requested
   - Improve documentation if needed

3. **Verify your changes**
   - `uv run pytest tests/unit -q` - tests must pass
   - `uv run mypy agenttree` - check for type issues
   - Review your own changes: did you fully address each concern?

4. **Document your response** in `{{ issue_dir_rel }}/independent_review_response.md`:
   - Explain each change you made
   - If you disagreed with feedback, explain why
   - Confirm verification passes

## Constraints

- Address ALL issues flagged in the review
- Don't introduce new bugs while fixing
- Keep changes focused - fix what was requested
- If you disagree with feedback, still respond with reasoning

## Next

Run `agenttree next` when you've addressed all feedback.
- Your changes will be re-reviewed by the independent reviewer
- This loop can repeat up to 3 times before escalating to human review
