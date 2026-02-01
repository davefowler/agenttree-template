# Documentation Update Stage

## Goal

Review the merged changes and update documentation in `_agenttree/docs/`.

**Success criteria:**
- Reviewed which files were changed
- Updated relevant documentation (or confirmed no updates needed)
- Recorded any architectural decisions made

## Context

**Issue:** #{{ issue_id }} - {{ issue_title }}
**Output file:** `{{ issue_dir_rel }}/docs_update.md`

The PR for this issue has been merged. Your job is to ensure documentation stays in sync with the code changes.

## Files Changed in This Issue

Review what was changed:
- Files changed: {{ files_changed }}
- Lines added: {{ lines_added }}
- Lines removed: {{ lines_removed }}

Run `git diff main~1..main --name-only` to see the specific files.

## File-to-Documentation Mapping

Use this table to identify which docs may need updates:

| Source Files | Documentation |
|--------------|---------------|
| `agenttree/hooks.py` | `_agenttree/docs/modules/hooks.md` |
| `agenttree/config.py`, `.agenttree.yaml` | `_agenttree/docs/modules/config.md` |
| `agenttree/issues.py` | `_agenttree/docs/modules/stages.md` |
| `agenttree/cli.py` | `_agenttree/docs/modules/cli.md` |
| `agenttree/web/` | `_agenttree/docs/modules/web.md` |
| `_agenttree/skills/` | `_agenttree/docs/architecture.md` (if patterns change) |
| Major architectural changes | `_agenttree/docs/architecture.md` |

## Task

1. **Review changes** - Look at the files modified in this issue
2. **Check documentation** - Does any existing documentation need updating?
3. **Update docs** - Make necessary updates to keep docs accurate
4. **Record decisions** - If architectural decisions were made, add to `decisions/`
5. **Update index** - If you added new docs, update `_agenttree/docs/index.md`
6. **Document your work** - Fill out `docs_update.md`

## Checklist

- [ ] Reviewed files changed in this issue
- [ ] Checked if module documentation needs updates
- [ ] Checked if architecture documentation needs updates
- [ ] Added decision record (if applicable)
- [ ] Updated index.md (if new docs added)
- [ ] Filled out docs_update.md

## Quick Skip

If the changes are trivial and don't affect documentation (e.g., bug fixes, minor refactors, test-only changes), you can mark this stage complete with a brief note in `docs_update.md` explaining why no updates were needed.

## Constraints

- Do NOT skip reviewing the changes
- Do NOT update docs speculatively—only update what's relevant to this issue
- Do NOT forget to update index.md if you add new documents

## Verification

Before running `agenttree next`, verify:
- [ ] docs_update.md has content explaining what was reviewed/updated
- [ ] Any documentation changes are committed
- [ ] index.md is updated if new docs were added

---

## When You're Done

As always, run:

```
agenttree next
```

This validates your work and moves you to the **closed** stage.
