<!-- Project-specific review checklist for agenttree -->

**Testing:**
- [ ] Tests use `host_environment` fixture if testing host-only code (controller hooks, PR creation, etc.)
- [ ] New hook tests check both container and host behavior where applicable
- [ ] Type check passes: `uv run mypy agenttree` (or only pre-existing errors)

**Hooks:**
- [ ] New hooks registered in `HOOK_TYPES` set in `hooks.py`
- [ ] New hooks have dispatcher case in `run_hook()` function
- [ ] Controller hooks added to `DEFAULT_POST_SYNC_HOOKS` if they should run by default

**Code patterns:**
- [ ] No `shell=True` in subprocess calls without justification
- [ ] Error messages use variables not hardcoded strings (e.g., `params['file']` not `"review.md"`)
- [ ] Functions that modify issue.yaml don't update agent session state unexpectedly
