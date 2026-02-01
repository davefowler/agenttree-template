# AgentTree Template Repository

This is the template repository for AgentTree's `_agenttree/` directory. When you run `agenttree init`, this repo is forked to create your project's agent workspace.

## What's Included

- **`skills/`** — Stage instructions for agents (define, research, implement, etc.)
- **`templates/`** — Document templates (problem.md, spec.md, review.md, etc.)
- **`scripts/`** — Setup scripts for agent worktrees
- **`knowledge/`** — Best practices, patterns, and project-specific learnings
- **`issues/`** — Issue tracking (created per-project)
- **`tasks/`** — Task logs (created per-project)

## Customization

After forking, you can customize any file for your project:

```bash
# Edit a skill to add project-specific instructions
vim skills/implement.md
git add skills/implement.md
git commit -m "Add project-specific implementation guidelines"
git push
```

## Upgrading

When AgentTree releases improvements to skills/templates, you can pull them:

```bash
agenttree upgrade
# Or manually:
git fetch upstream
git merge upstream/main
```

Your customizations are preserved via standard git merge.

## Structure

```
_agenttree/
├── skills/           # Instructions for each workflow stage
│   ├── AGENTS.md     # System prompt for all agents
│   ├── overview.md   # Workflow overview
│   ├── define.md     # Problem definition stage
│   ├── research.md   # Research/planning stage
│   ├── implement.md  # Implementation stage
│   └── agents/       # Specialized agent skills
│       └── review.md # Independent code review
├── templates/        # Document templates
│   ├── problem.md    # Problem statement template
│   ├── spec.md       # Specification template
│   └── review.md     # Review document template
├── scripts/          # Setup scripts
│   └── worktree-setup.sh
├── knowledge/        # Project learnings (you fill these in)
│   ├── gotchas.md    # Common issues and solutions
│   ├── patterns.md   # Patterns that work well
│   └── decisions.md  # Architecture decision records
├── issues/           # Issue tracking (per-project)
└── tasks/            # Task execution logs (per-project)
```

## For Contributors

To improve the default skills/templates for everyone:

1. Fork this repo
2. Make improvements
3. Submit a PR

Improvements benefit all AgentTree users on their next `agenttree upgrade`.

---

*Managed by [AgentTree](https://github.com/davefowler/agenttree)*
