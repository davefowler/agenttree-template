# Implementation Wrapup Stage

## Your Task

You are completing the implementation for **Issue #{{ issue_id }}: {{ issue_title }}**

Your issue directory: `{{ issue_dir_rel }}/`

**Goal:** Write a comprehensive implementation summary with verification checklist, then submit for human review.

## What to Do

### 1. Verification Checklist

Before completing, verify these items and check them off:

- **Tests pass** - Run `uv run pytest` (or equivalent) and confirm all tests pass
- **Diff reviewed** - Review your changes with `git diff` to ensure no debug code, secrets, or unintended changes

### 2. Update review.md

Add the wrapup section to the **end** of `{{ issue_dir_rel }}/review.md`:

```markdown
---

## Implementation Wrapup

### Verification Checklist

- [ ] Tests pass
- [ ] Diff reviewed

### Summary

[2-4 sentences describing what you implemented and the approach taken]

### Changes Made

- `file1.py` - [what was changed]
- `file2.py` - [what was changed]
- `tests/test_*.py` - [test coverage added]

### Verification

- Tests: [PASS/FAIL] ([X] tests)
- Type checking: [PASS/FAIL]

### Proposed Next Steps

#### Code Improvements
- [Refactoring or optimization ideas for this code]

#### Next Issues Worth Starting
- Issue #XXX - [why it's a good next step]

#### New or Continuing Ideas
- [Extensions to this feature]
```

**Important:** Check the boxes `[x]` in the Verification Checklist after you have actually verified each item. The validation hook will check that all items are checked.

### 3. Output Summary to Terminal

After updating review.md, output the summary with a clear header:

```
════════════════════════════════════════════════════════════
  STAGE: IMPLEMENT (wrapup)
════════════════════════════════════════════════════════════

[Your full summary from review.md]
```

## Example

```markdown
## Implementation Wrapup

### Verification Checklist

- [x] Tests pass
- [x] Diff reviewed

### Summary

Implemented the user authentication feature with JWT tokens. Added login/logout endpoints,
token refresh logic, and middleware for protected routes. Followed the existing patterns
from the session module.

### Changes Made

- `auth/jwt.py` - JWT token generation and validation
- `auth/middleware.py` - Authentication middleware for protected routes
- `api/auth.py` - Login, logout, refresh endpoints
- `tests/test_auth.py` - 15 new tests covering auth flows

### Verification

- Tests: PASS (237 tests)
- Type checking: PASS

### Proposed Next Steps

#### Code Improvements
- Add rate limiting to login endpoint
- Consider caching validated tokens for performance

#### Next Issues Worth Starting
- Issue #018 - Password reset flow (builds on this auth work)
- Issue #022 - OAuth integration (extends authentication)

#### New or Continuing Ideas
- Multi-factor authentication could use same token infrastructure
- Session management dashboard could show active JWT sessions
```

---

## When You're Done

As always, run:

```
agenttree next
```

This validates your checklist is complete and moves to **implementation_review**.

**Note:** You don't need to create a PR or push to remote. The PR will be automatically created by the host system when it syncs. Just commit your changes locally and run `agenttree next`.
