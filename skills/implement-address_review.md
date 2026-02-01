# Address Review Stage

## Your Task

You are addressing issues identified in your self-review for **Issue #{{ issue_id }}: {{ issue_title }}**

Your issue directory: `{{ issue_dir_rel }}/`

**Goal:** Fix all Critical Issues and address High Priority issues documented in `{{ issue_dir_rel }}/review.md`

## Your Review Findings

{% if review_md %}
{{ review_md }}
{% else %}
See `{{ issue_dir_rel }}/review.md`
{% endif %}

## What to Do

### 1. Fix All Critical Issues (Required)

Critical Issues are **blockers** - you cannot create a PR until these are resolved.

For each Critical Issue:
1. Understand the problem and its impact
2. Implement the fix
3. Add or update tests to prevent regression
4. Verify the fix works
5. **Remove the item from the Critical Issues section** (don't just check it off - delete it)
6. Commit the fix with a clear message

### 2. Address High Priority Issues (Required)

High Priority issues should be fixed before PR.

For each High Priority issue:
- **Fix it now** - same process as Critical Issues
- Only defer if truly out of scope AND you document why

### 3. Complete "Should Fix" Items (Required)

The "Should Fix" section contains cleanup and completeness work. **Do these.**

**Boy Scout Rule:** Leave the code cleaner than you found it.

Common items:
- **Remove old code** - If you added a new system, remove the old one it replaces
- **Wire things up** - Ensure your new code is actually connected and used
- **Add missing tests** - Tests you skipped or forgot during implementation
- **Clean up** - Rename unclear variables, remove dead code, improve structure

**Do the nitpicky stuff too** if it adds:
- **Clarity** - Better names, clearer structure, easier to understand
- **Simplicity** - Remove unnecessary complexity, consolidate duplicate code
- **Correctness** - Fix edge cases, improve error handling, add validation

**Don't defer cleanup to follow-up issues.** If you created the mess, clean it up now. The goal is a complete, polished implementation - not a partial one with TODOs.

### 4. Update review.md

After fixing issues:
- **Remove fixed Critical Issues** from the list entirely
- **Remove or note fixed High Priority Issues**
- **Remove completed Should Fix items**
- Update the Self-Review Checklist
- Add any notes about your fixes in "Notes for Reviewer"

## Quality Check

Before running `agenttree next`, verify:

- [ ] Critical Issues section is **empty** (all items removed, not just checked)
- [ ] High Priority issues are **all fixed**
- [ ] Should Fix items are **completed** (cleanup done, old code removed)
- [ ] All tests pass (`agenttree ci` or equivalent)
- [ ] Fixes are committed with clear commit messages
- [ ] review.md is updated to reflect current state
- [ ] Self-Review Checklist is complete
- [ ] **No dead code left behind** - old systems removed if replaced

## Common Mistakes to Avoid

- **Don't just check off items** - Remove fixed Critical Issues from the list entirely
- **Don't ignore High Priority** - These are "must fix", not "maybe fix"
- **Don't skip cleanup** - Remove old code you replaced, don't leave it "for later"
- **Don't defer to follow-ups** - Finish what you started, don't push work elsewhere
- **Don't skip tests** - Every fix should have test coverage
- **Don't forget to commit** - Each fix should be a separate, clear commit
- **No backward compatibility excuse** - This project is pre-launch. "Keeping old code for compatibility" is not acceptable. Remove old code when you replace it
- **Do the work yourself** - Don't leave work for other agents. If you can do it now, do it now. The spec is your scope - implement all of it

## When You're Done

Run `agenttree next` to:
1. Validate that Critical Issues section is empty (pre-hook checks this)
2. Move to **implement.wrapup** to write your implementation summary

If the pre-hook blocks you, it means Critical Issues remain in review.md. Go back and fix them.

## Example Flow

```
# You identified in code_review:
Critical Issues:
- [ ] Security: SQL injection in user lookup (api/users.py:45)

High Priority:
- [ ] Performance: N+1 query in list endpoint (api/users.py:78)

# In address_review, you:
1. Fix the SQL injection, add parameterized query test
2. Fix the N+1 query, add performance test
3. Update review.md:

   Critical Issues:
   <!-- Empty - all issues resolved -->

   High Priority:
   <!-- Fixed N+1 query - see commit abc123 -->

4. Run `agenttree next` -> moves to wrapup!
```

---

## When You're Done

As always, run:

```
agenttree next
```

This validates your work and moves you to **implement.wrapup**.
