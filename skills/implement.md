# Implementation Stage

## Goal

Implement the approved spec with tests.

**Success criteria:**
- Tests written for new functionality
- All tests pass (automatically verified on stage exit)
- Implementation matches the approved spec

## Context

**Issue:** #{{ issue_id }} - {{ issue_title }}
**Current substage:** {{ substage }}

**Important:** Your branch was just rebased onto the latest `main` when entering this stage. The codebase may have changed since you wrote your plan - other PRs may have merged. If you notice conflicts with your spec, adapt your implementation accordingly and note any significant deviations in spec.md.

**Documentation:** Check `_agenttree/docs/modules/` for patterns and conventions before implementing. This helps ensure consistency with existing code.

**Your Approved Spec:**
{% if spec_md %}
{{ spec_md }}
{% else %}
See `{{ issue_dir_rel }}/spec.md`
{% endif %}

## Substages

| Substage | What to Do | Exit Criteria |
|----------|------------|---------------|
| `setup` | Create branch, prepare environment | Branch exists |
| `code` | Write tests and implementation | Code complete |
| `code_review` | Self-review, fill out review.md | Review complete |
| `address_review` | Fix any critical issues from review | No blockers |
| `wrapup` | Final cleanup | review.md complete |
| `feedback` | Final checks | Ready for PR |

Use `agenttree next` to move between substages.

**Note:** Lint and tests run automatically when leaving the implement stage. If they fail, you'll need to fix issues before the PR is created.

## Task

Write tests alongside your implementation:

```
1. Understand the change → 2. Write test → 3. Write code → 4. Run `agenttree next` → Tests auto-run
```

**During implementation:**
- Write tests for new functionality
- Run `agenttree test` to check your progress (optional)
- Update spec.md if implementation deviates from plan

## Constraints

- Do NOT proceed with failing tests
- Do NOT deviate significantly from the approved spec without noting it
- Do NOT manually run git push—the workflow handles commits and PRs

## Verification

Before running `agenttree next` to complete implementation:
- [ ] Tests written for new functionality
- [ ] All tests pass (`agenttree test`)
- [ ] Code follows project conventions
- [ ] No hardcoded secrets or credentials
- [ ] Changes match the approved spec (or deviations documented)

---

## When You're Done

As always, run:

```
agenttree next
```

This validates your work and moves you to the next substage.
