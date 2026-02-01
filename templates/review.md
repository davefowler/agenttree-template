# Code Review - Issue #{{issue_id}}

## Overview

**Branch:** {{branch}}
**PR:** {{pr_url}}
**Files Changed:** {{files_changed}}
**Lines Changed:** +{{lines_added}} -{{lines_removed}}

---

## Critical Issues (🔴 Blocking)

<!-- MUST be empty before creating PR -->
<!-- These are showstoppers that MUST be fixed before merge -->
<!-- Format: - [ ] Category: Clear description (file:line) -->
<!-- Categories: Security, Data Loss, Critical Bug, Breaking Change -->

<!-- Example: -->
<!-- - [ ] Security: SQL injection vulnerability in user input handler (api/users.py:45) -->

---

## High Priority Issues (⚠️ Should Fix)

<!-- Should be addressed before PR, but not absolute blockers -->
<!-- Format: - [ ] Category: Description with context (file:line) -->
<!-- Categories: Performance, Functionality, Error Handling, Test Coverage -->

<!-- Example: -->
<!-- - [ ] Performance: N+1 query in user loop could slow down with large datasets (services/users.py:123) -->

---

## Should Fix (🧹 Cleanup & Completeness)

<!-- These SHOULD be done before PR - they ensure a complete, clean implementation -->
<!-- Don't defer these to "follow-up issues" - finish what you started -->
<!-- Format: - Category: Description with reasoning -->

<!-- Examples:
- Cleanup: Remove old decorator-based code now replaced by new system
- Completeness: Wire up the new handler in routes.py (currently dead code)
- Code Quality: Variable name `d` could be more descriptive (perhaps `duration`)
- Testing: Add edge case tests for empty string inputs
-->

---

## Good Practices (✅ What Went Well)

<!-- Positive feedback - reinforces good decisions -->

<!-- Examples:
- ✅ Comprehensive error handling with clear error messages
- ✅ Well-structured tests with good coverage of edge cases
- ✅ Clear naming conventions throughout
- ✅ Proper input validation on all user-facing endpoints
-->

---

## Notes for Reviewer

<!-- Context, tradeoffs, and areas needing human judgment -->
<!-- Use this section to explain: -->
<!-- - Why you made certain architectural choices -->
<!-- - Known limitations or tradeoffs -->
<!-- - Areas where you'd like specific feedback -->
<!-- - Parts that need careful review -->

<!-- Example: -->
<!-- Focused on the authentication flow in this PR. The authorization logic will be handled in a follow-up issue. I chose to use JWT tokens over sessions because... -->

---

## Self-Review Checklist

**Before creating PR, verify:**

### Basics
- [ ] All tests pass locally (`uv run pytest tests/unit -q`)
- [ ] Type checking passes (`uv run mypy agenttree`)
- [ ] Reviewed the full diff line-by-line
- [ ] All Critical Issues section above is empty

### Security Checks
- [ ] **No hardcoded secrets** - No API keys, passwords, tokens in code (use env vars)
- [ ] **Input validation** - All user input is validated before use
- [ ] **No SQL injection** - Using parameterized queries, not string concatenation
- [ ] **No path traversal** - User-controlled paths are sanitized
- [ ] **No command injection** - Shell commands don't include unsanitized user input
- [ ] **Auth/authz correct** - Protected routes require proper authentication
- [ ] **No sensitive data in logs** - Passwords, tokens not logged

### Performance Checks
- [ ] **No obvious O(n²)** - Nested loops over same data could be O(n) or O(n log n)
- [ ] **No N+1 queries** - Database queries not in loops (batch instead)
- [ ] **Large data handled** - Pagination/streaming for potentially large results
- [ ] **No blocking in async** - Async code doesn't call sync blocking functions

### Anti-Slop (Instant Rejection If Failed)
- [ ] **No dead code** - All new modules/classes are actually used (grep for them!)
- [ ] **No half-finished refactors** - Old code deleted when replaced by new code
- [ ] **No slop** - No repetitive functions that differ only by a string parameter
- [ ] **No cowardly code** - No try/except around own imports, no defensive checks for guaranteed fields
- [ ] **No backwards compat cruft** - No aliases, no duplicate fields, no deprecated code kept "just in case"
- [ ] **No bare except** - No `except:` or `except Exception:` without re-raising
- [ ] **No type:ignore abuse** - Fix the error instead of silencing it
- [ ] **Modern Python syntax** - `list[str]` not `List[str]`, `X | None` not `Optional[X]`
- [ ] **No swallowed errors** - No `except: pass` or logging without surfacing

### Completeness
- [ ] **Issue fully implemented** - All requirements from problem.md are addressed
- [ ] **Code is wired up** - Not just staged; routes registered, handlers connected, feature accessible
- [ ] **Tests for new functionality** - Every new feature has tests
- [ ] **No deferred work** - Don't push cleanup to "follow-up issues". If you can do it now, do it now

### The Test
Ask yourself: Would a senior engineer ask "why didn't you just..."? If yes, you've written slop.

---

## Review Process

**For the Agent (Self-Review):**
1. Analyze all changes across the five key categories: Security, Performance, Maintainability, Testing, Architecture
2. Populate this document with honest, specific findings
3. Fix all Critical Issues before proceeding
4. Consider addressing High Priority Issues
5. Complete the Self-Review Checklist
6. Only create PR when Critical Issues section is empty

**For the Human Reviewer:**
- Focus on: architectural decisions, business logic, edge cases, user experience
- Agent has already checked: style, obvious bugs, test coverage, security basics
- Look for: missed edge cases, better approaches, integration concerns

---

## Category Guidelines

### 🔴 Critical Issues (Blocking)
Issues that MUST be fixed - they could cause:
- **Security vulnerabilities** (injection, XSS, authentication bypass, data exposure)
- **Data loss or corruption**
- **System crashes or unavailability**
- **Breaking changes** without proper migration

**CVSS Score:** 9.0-10.0
**Action:** Must fix immediately, blocks PR creation

### ⚠️ High Priority Issues
Significant problems that should be addressed:
- **Major functionality bugs** (feature doesn't work as intended)
- **Performance issues** (queries that don't scale, memory leaks)
- **Poor error handling** (unhandled exceptions, silent failures)
- **Missing critical tests**

**CVSS Score:** 7.0-8.9
**Action:** Should fix before merge, may proceed with clear plan

### 🧹 Should Fix (Cleanup & Completeness)
Work needed for a complete, clean implementation:
- **Remove dead code** - old code replaced by new implementation
- **Wire things up** - ensure new code is actually connected/used
- **Code cleanup** - improve readability, naming, structure
- **Missing tests** - add tests you skipped or forgot
- **Complete the feature** - don't leave partial implementations

**Action:** Do these before PR. Boy scout rule: leave code cleaner than you found it. Don't push cleanup to "follow-up issues" - finish what you started.

### ✅ Good Practices
Things done well - positive reinforcement:
- **Clean, readable code**
- **Comprehensive tests**
- **Good architectural decisions**
- **Proper security practices**

**Purpose:** Recognize good work, set examples for future changes
