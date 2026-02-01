# Knowledge Update Stage

## Your Task

You just completed **Issue #{{ issue_id }}: {{ issue_title }}** and the PR has been merged.

Your final task is to incorporate learnings from your `feedback.md` into the shared knowledge base so future agents can benefit.

**Knowledge files:** `_agenttree/knowledge/`

## What to Do

1. **Read your feedback file**
   - Open `{{ issue_dir_rel }}/feedback.md`
   - Find the "Knowledge for Future Agents" section
   - Review each subsection: Gotchas Discovered, Codebase Patterns Found, Useful Commands/Shortcuts, Documentation Gaps

2. **Update the appropriate knowledge files**

   For each piece of knowledge in your feedback, add it to the right file:

   | Feedback Section | Knowledge File |
   |-----------------|----------------|
   | Gotchas Discovered | `_agenttree/knowledge/gotchas.md` |
   | Codebase Patterns Found | `_agenttree/knowledge/patterns.md` |
   | Useful Commands/Shortcuts | `_agenttree/knowledge/commands.md` |
   | Documentation Gaps | `_agenttree/knowledge/workflow-tips.md` |

3. **Quality check before adding**

   Only add knowledge that is:
   - **Genuinely useful** - Would this actually help a future agent?
   - **Not already documented** - Check the existing content first
   - **Specific to this codebase** - Generic Python tips don't belong here
   - **Accurate** - Don't add something you're not sure about

   Skip entries that are:
   - Empty or placeholder (just `-` or `<!-- ... -->`)
   - Too vague to be actionable
   - Already covered in existing knowledge files
   - Temporary or issue-specific (e.g., "I had to work around bug X")

4. **Follow the existing format**

   Each knowledge file has a consistent structure:
   - Sections with `## Headings`
   - Items under relevant sections
   - `<!-- Add new X above this line -->` marker at the bottom

   Add your content above the marker, in the appropriate section. Create a new section if needed.

## Example

If your feedback.md contains:

```markdown
### Gotchas Discovered
- The `rebase` hook silently succeeds even on conflicts - check git status after

### Useful Commands/Shortcuts
- `agenttree status --all` shows all issues including done ones
```

Then update:

**`_agenttree/knowledge/gotchas.md`:**
```markdown
## Git & Workflow

- **Rebase hook is silent on conflicts** - After a `rebase` hook runs, always check `git status` to verify there are no conflicts.
```

**`_agenttree/knowledge/commands.md`:**
```markdown
## AgentTree CLI

# See all issues including completed
agenttree status --all
```

## Constraints

- **Don't duplicate** - If it's already documented, skip it
- **Don't over-engineer** - A one-liner is fine if it's clear
- **Don't add noise** - Empty feedback sections mean nothing to add
- **Commit your changes** - The knowledge files are tracked in the `_agenttree` repo

## When You're Done

If you added any knowledge:
1. Commit the changes to the `_agenttree` repo:
   ```bash
   cd _agenttree && git add knowledge/ && git commit -m "Add learnings from issue #{{ issue_id }}"
   ```

If there was nothing worth adding (empty or duplicate feedback), that's fine - just note it.

Then run:
```
agenttree next
```

Output a completion message like:
```
════════════════════════════════════════════════════════════
  KNOWLEDGE UPDATE COMPLETE
════════════════════════════════════════════════════════════

[X items added to knowledge base / No new knowledge to add]

Issue #{{ issue_id }} is now complete.
```
