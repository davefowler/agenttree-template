# Code Review Stage - Self-Review Instructions

## Objective

Perform a thorough self-review of your implementation before requesting human review. Document all findings in `review.md` to ensure code quality and catch issues early.

## What This Stage Is For

This is YOUR chance to catch issues before they reach human review:
- Find bugs you might have introduced
- Identify security vulnerabilities
- Spot performance problems
- Improve code quality
- Validate test coverage
- Ensure best practices are followed

**Remember:** Human reviewers trust you did this work. Don't skip it!

## Process

### Step 1: Create review.md

Copy the template and fill in metadata:

```bash
cp .agenttrees/templates/review.md .agenttrees/issues/$(find .agenttrees/issues -name "*$(cat .agenttree-issue 2>/dev/null)*" -type d)/review.md
```

Fill in:
- Issue ID
- Branch name
- PR URL (if created)
- Files changed, lines added/removed

### Step 2: Analyze Your Changes

Review ALL changes systematically across five categories:

#### 1. 🔒 Security
**Critical Priority - Look for:**
- Input validation missing or insufficient
- SQL injection risks (raw SQL, string concatenation)
- XSS vulnerabilities (unescaped user input in HTML)
- Authentication/authorization bypasses
- Hardcoded secrets or credentials
- Insecure dependencies with known CVEs
- Path traversal vulnerabilities
- Insecure deserialization
- CSRF vulnerabilities

**Ask yourself:**
- Can user input reach dangerous functions?
- Are all user-facing inputs validated and sanitized?
- Are secrets properly secured?
- Is authentication required where needed?

#### 2. ⚡ Performance
**High Priority - Look for:**
- N+1 query problems (loops with database queries)
- Missing database indexes on filtered/joined columns
- Inefficient algorithms (O(n²) when O(n) possible)
- Memory leaks (unclosed resources, growing caches)
- Unnecessary data loading (loading full objects when IDs suffice)
- Missing pagination on large datasets
- Synchronous operations that should be async
- Excessive API calls

**Ask yourself:**
- Will this scale with 10x the data?
- Are we loading more data than needed?
- Could this be cached?
- Are there obvious bottlenecks?

#### 3. 🏗️ Architecture & Maintainability
**Medium Priority - Look for:**
- Violations of DRY (Don't Repeat Yourself)
- Poor separation of concerns (business logic in controllers)
- Tight coupling between components
- Missing error handling or silent failures
- Confusing or misleading names
- Complex functions that should be broken down
- Inconsistent patterns with existing codebase
- Missing or unclear comments where logic is complex

**Ask yourself:**
- Is this code easy to understand?
- Would another developer understand this in 6 months?
- Does it follow project conventions?
- Is error handling comprehensive?

#### 4. 🧪 Testing
**Medium Priority - Look for:**
- Missing tests for new functionality
- Untested edge cases (empty, null, max values)
- Missing error case tests
- Low code coverage on critical paths
- Brittle tests (too implementation-specific)
- Missing integration tests for complex flows
- Outdated tests after refactoring

**Ask yourself:**
- What could break that isn't tested?
- Are edge cases covered?
- Would tests catch regressions?
- Can tests run reliably?

#### 5. 📚 Code Quality
**Lower Priority - Look for:**
- Unclear variable or function names
- Magic numbers without explanation
- Dead code or commented-out code
- Debug logging left in production code
- TODO/FIXME comments without issues
- Missing documentation for public APIs
- Inconsistent formatting (though linters should catch)
- Overly complex conditionals

**Ask yourself:**
- Is every name self-explanatory?
- Is there any code that can be removed?
- Would this pass a style guide check?

### Step 3: Document Findings in review.md

**Critical Issues (🔴 Blocking)**
- MUST be empty before creating PR
- Format: `- [ ] Category: Description (file:line)`
- Only include actual showstoppers
- Be specific about the impact

**High Priority Issues (⚠️)**
- Should fix before PR
- Include context on why it matters
- Provide specific file/line references

**Suggestions (💡)**
- Nice-to-have improvements
- Explain the benefit
- OK if these aren't addressed

**Good Practices (✅)**
- What did you do well?
- Sets positive examples
- Reinforces good decisions

### Step 4: Fix Critical Issues

**DO NOT PROCEED** until Critical Issues section is empty.

For each critical issue:
1. Fix the underlying problem
2. Add tests to prevent regression
3. Verify the fix works
4. Check it off or remove it from the list
5. Commit the fix

### Step 5: Consider High Priority Issues

For high priority issues, either:
- Fix them now (recommended)
- Create follow-up issues if they're complex
- Document why you're deferring (with issue number)

### Step 6: Complete Self-Review Checklist

Work through every item in the checklist at the bottom of review.md:
- [ ] All tests pass locally
- [ ] Code follows standards
- [ ] No security vulnerabilities
- [ ] Performance is acceptable
- [ ] Documentation updated
- [ ] No TODOs left unresolved
- [ ] Reviewed full diff line-by-line
- [ ] PR description is clear
- [ ] Commit messages follow conventions
- [ ] No debug code left behind
- [ ] Critical Issues section is empty

## Tools to Use

### Code Analysis
```bash
# View all changes
git diff main...HEAD

# Check specific files
git diff main...HEAD -- path/to/file.py

# See commit history
git log main..HEAD --oneline

# List changed files
git diff --name-status main...HEAD
```

### Testing
```bash
# Run full test suite
pytest  # or npm test, cargo test, etc.

# Run with coverage
pytest --cov=. --cov-report=html

# Check specific tests
pytest tests/test_feature.py -v
```

### Static Analysis
```bash
# Language-specific linters
pylint *.py          # Python
eslint *.js          # JavaScript
cargo clippy         # Rust
rubocop *.rb         # Ruby

# Security scanning (if available)
bandit -r .          # Python security
npm audit            # JavaScript dependencies
```

## Common Mistakes to Catch

### Security
- ❌ `query = f"SELECT * FROM users WHERE id = {user_id}"`  # SQL injection
- ✅ `query = "SELECT * FROM users WHERE id = ?"` with parameterization

### Performance
- ❌ Loop with query inside (N+1 problem)
- ✅ Single query with JOIN or IN clause

### Error Handling
- ❌ Silent `except: pass` or `catch {}`
- ✅ Specific exception handling with logging

### Testing
- ❌ Tests only cover happy path
- ✅ Tests include edge cases, errors, boundary conditions

### Code Quality
- ❌ Variable named `d` or `temp` or `data2`
- ✅ Descriptive names like `duration` or `user_profile`

## Output Format

Your review.md should look like this:

```markdown
# Code Review - Issue #023

## Overview
**Branch:** feature/user-auth
**Files Changed:** 8 files
**Lines Changed:** +234 -45

## Critical Issues (🔴 Blocking)

<!-- Empty = ready for PR -->

## High Priority Issues (⚠️ Should Fix)

- [ ] Performance: User query in loop causes N+1 problem (api/users.py:123)
  Context: With 1000+ users, this could take 30+ seconds
  Fix: Use SELECT ... WHERE id IN (...) instead

## Suggestions (💡 Optional Improvements)

- Maintainability: Consider extracting validation logic to separate validator class
- Testing: Could add tests for concurrent user creation edge case
- Documentation: API endpoint docs don't mention the new 'role' parameter

## Good Practices (✅ What Went Well)

- ✅ Comprehensive input validation on all endpoints
- ✅ Clear, descriptive error messages
- ✅ Well-structured tests with good coverage
- ✅ Proper use of dependency injection

## Notes for Reviewer

I chose JWT over sessions for authentication because we're planning to add a mobile app next quarter and need stateless auth. The token expiry is set to 24 hours per the security requirements doc.

The password hashing uses bcrypt with cost factor 12. This is slightly slower than the default 10, but provides better security for our use case with sensitive financial data.

## Self-Review Checklist

- [x] All tests pass locally
- [x] Code follows project coding standards
- [x] No security vulnerabilities
- [x] Performance is acceptable
- [x] Documentation updated
- [x] No TODO/FIXME comments left
- [x] Reviewed full diff line-by-line
- [x] PR description is clear
- [x] Commit messages follow conventions
- [x] No debug code left behind
- [x] Critical Issues section is empty ✓
```

## Quality Standards

### Be Honest
- Don't hide issues hoping they won't be noticed
- Human reviewers will find them anyway
- Better to catch them yourself now

### Be Specific
- ❌ "Security issue in authentication"
- ✅ "SQL injection in login handler (auth.py:45) - user input concatenated into query"

### Provide Context
- Explain WHY something is a problem
- Reference standards or best practices
- Include impact ("could cause data loss", "doesn't scale past 1000 users")

### Be Actionable
- State exactly what needs to change
- Include file:line references
- Suggest specific fixes where possible

## Red Flags - If You See These, They're Critical

### 🚨 Immediate Critical Issues
- Any user input going directly into SQL queries
- Hardcoded passwords, API keys, or tokens
- Missing authentication on sensitive endpoints
- Unvalidated file uploads
- eval() or exec() with user input
- Unencrypted sensitive data in database
- Missing CSRF protection on state-changing operations

### 🚨 Likely Critical Issues
- Try/catch blocks that swallow all errors
- Operations that could cause data loss without confirmation
- Missing authorization checks (authentication without authorization)
- Race conditions in concurrent operations
- Integer overflow possibilities
- Unbounded memory growth

## When to Move Forward

You can proceed to create the PR when:

1. ✅ Critical Issues section is empty
2. ✅ Self-Review Checklist is complete
3. ✅ All tests pass
4. ✅ You've reviewed every changed line
5. ✅ High Priority issues are fixed or documented
6. ✅ You're confident in the code quality

**Remember:** Human review time is valuable. Your thorough self-review makes their job focused on architecture and business logic, not catching obvious bugs.

## Example Prompts for Self-Review

Use these to guide your analysis:

### Security Analysis
"Review all changed files for security vulnerabilities, focusing on:
- Input validation and sanitization
- SQL injection risks
- XSS vulnerabilities
- Authentication and authorization
- Hardcoded secrets
List any issues found with specific file:line references."

### Performance Analysis
"Analyze performance implications of changes:
- Database query efficiency (N+1, missing indexes)
- Algorithm complexity
- Memory usage patterns
- Caching opportunities
Identify any bottlenecks with specific locations."

### Code Quality Review
"Review code for maintainability:
- Clear, descriptive naming
- DRY violations
- Proper error handling
- Code organization and structure
- Consistent with existing patterns
Flag any issues with suggestions for improvement."

### Test Coverage Review
"Evaluate test coverage:
- Are all new functions tested?
- Are edge cases covered?
- Are error paths tested?
- Can tests catch likely regressions?
List any gaps in coverage."

## Summary

This stage is about **quality assurance before human review**. Take it seriously:
- Be thorough in your analysis
- Be honest about what you find
- Fix critical issues before proceeding
- Document everything clearly
- Make the human reviewer's job easier

**The goal:** Human reviewers should focus on architecture and business logic, not catching bugs you could have found yourself.

---

## When You're Done

As always, run:

```
agenttree next
```

This validates your work and moves you to **address_review**.
