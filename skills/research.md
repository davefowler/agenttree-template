# Research Stage

## Goal

Explore the codebase and document findings in `{{ issue_dir_rel }}/research.md`

**Success criteria:**
- All relevant files are identified with `file:line` references
- Existing patterns and conventions are documented
- Dependencies and constraints are understood

## Context

**Issue:** #{{ issue_id }} - {{ issue_title }}
**Output file:** `{{ issue_dir_rel }}/research.md`

**The Approved Problem:**
{% if problem_md %}
{{ problem_md }}
{% else %}
See `{{ issue_dir_rel }}/problem.md`
{% endif %}

## Task

First, review the **Research Questions** from `problem.md`. Your job is to answer them.

**Before diving into code:** Check `_agenttree/docs/architecture.md` for system patterns and `_agenttree/docs/modules/` for module-specific documentation. This can save time and help you understand existing patterns.

1. **Review Questions** - Read the research questions listed in problem.md
2. **Check Documentation** - Review `_agenttree/docs/` for relevant patterns and context
3. **Explore** - Read relevant files, understand the codebase structure
4. **Identify** - Find all files that relate to this issue
5. **Analyze** - Look for existing patterns, similar implementations, prior art
6. **Document** - Write findings in `research.md`:

   **Answers to Research Questions** (required)
   - Copy each question from problem.md
   - Provide a clear answer based on your investigation
   - Include file references where you found the answer

   **Relevant Files** (required)
   - List all files with `file:line` format
   - Note which files will likely need changes
   - Include test files that cover this area

   **Existing Patterns** (required)
   - How does the codebase handle similar functionality?
   - What conventions should you follow?
   - Are there utility functions or helpers to reuse?

   **Dependencies & Constraints** (required)
   - What systems does this interact with?
   - Are there performance requirements?
   - Backward compatibility concerns?

   **Notes & Observations** (optional)
   - Anything else important
   - Open questions that need answers

## Constraints

- Do NOT write implementation code
- Do NOT modify source files
- Do NOT create the spec yet—that's the next stage
- Do NOT skip reading files—use Glob and Read tools to explore

## Verification

Before running `agenttree next`, verify:
- [ ] All research questions from problem.md are answered
- [ ] At least 3 relevant files are listed with paths
- [ ] Existing patterns section has concrete examples
- [ ] You've actually read the key files (not just listed them)

---

## When You're Done

As always, run:

```
agenttree next
```

This validates your work and moves you to the **plan** stage.
