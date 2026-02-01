# Code Review Stage

## Goal

Critically review your own implementation and document it in `{{ issue_dir_rel }}/review.md`

**Success criteria:**
- All critical issues identified and flagged
- Implementation matches the spec (or deviations documented)
- Test coverage is adequate
- No blocking issues remain

## Context

**Issue:** #{{ issue_id }} - {{ issue_title }}
**Output file:** `{{ issue_dir_rel }}/review.md`

**Your Spec (What You Planned):**
{% if spec_md %}
{{ spec_md }}
{% else %}
See `{{ issue_dir_rel }}/spec.md`
{% endif %}

## Task

Review your implementation critically. Fill out `review.md` with:

**Summary** (required)
- Brief description of changes made
- Files modified (with line counts if significant)

**Spec Compliance** (required)
- Does the implementation match the spec?
- Any deviations? Document why

**Critical Issues** (required - must be empty to proceed)
Issues that MUST be fixed before PR:
- Security vulnerabilities
- Broken functionality
- Missing tests
- Breaking changes without migration

**Improvements** (optional)
Non-blocking suggestions:
- Code quality improvements
- Performance optimizations
- Documentation additions

**Test Coverage** (required)
- What tests were added?
- What scenarios are covered?
- Any gaps in coverage?

**Edge Cases** (required)
- What edge cases did you handle?
- Any that need more attention?

## Constraints

- Do NOT skip any required section
- Do NOT proceed if Critical Issues section has items
- Do NOT be lenient—catch problems before human review
- Do NOT approve code with failing tests

## Verification

Before running `agenttree next`, verify:
- [ ] All tests pass (`agenttree ci` green)
- [ ] No hardcoded secrets or credentials
- [ ] Error handling is appropriate
- [ ] Code follows project conventions
- [ ] Changes are focused (no scope creep)
- [ ] Critical Issues section is empty
- [ ] review.md has all required sections filled out
{% if project_review_md %}

## Project-Specific Checks

{{ project_review_md }}
{% endif %}

## Next

Run `agenttree next` to:
- If Critical Issues exist → move to **address_review** to fix them
- If no Critical Issues → create PR and submit for **implementation_review**
