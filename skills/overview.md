# AgentTree Overview

AgentTree is a workflow system for AI agents working on software development tasks. It provides structured stages, automated validation, and human review checkpoints.

## How It Works

1. **Issues** are created and stored in `_agenttree/issues/`
2. **Agents** are dispatched to work on issues
3. **Stages** guide the agent through define → research → plan → implement
4. **Human reviews** happen at key checkpoints
5. **PRs** are automatically created by the host when agents reach implementation_review

**Important for agents:** You don't need to create PRs or push to remote. Just commit locally and run `agenttree next`. The host system automatically creates PRs when you reach implementation_review.

## The Workflow

```
backlog → define → research → plan → plan_assess → plan_revise → plan_review → implement
          │        │         │       │                              │
          │        │         │       └── spec_review.md             └── code
          │        │         └── spec.md
          │        └── research.md
          └── problem.md

implement → implementation_review → accepted → docs_update → closed
                    │                   │           │
                    └── PR created      └── merged  └── docs updated
```

**Human review stages:** plan_review, implementation_review

## Key Commands

| Command | Description |
|---------|-------------|
| `agenttree issue create "title" --problem "..."` | Create issue (title 10+ chars, problem 50+ chars) |
| `agenttree start <id>` | Dispatch an agent to work on an issue |
| `agenttree status` | Show status of issues and agents |
| `agenttree next` | Advance to next stage (auto-detects issue from branch) |
| `agenttree approve <id>` | Approve issue at human review stage |
| `agenttree sync` | Force sync (push branches, create PRs) |
| `agenttree hooks check <id>` | Preview which hooks would run |

## For Agents

Agents receive instructions via `agenttree next`. They don't need to read this file - the CLI provides everything they need at each stage.

**Autonomous operation:** Agents should always advance themselves by running `agenttree next` when they complete a stage. Never ask for permission or wait for human input - just proceed. The workflow will block at human review stages automatically.

## File Structure

```
_agenttree/
├── docs/                      # Documentation for agents and humans
│   ├── index.md               # Documentation index
│   ├── architecture.md        # System architecture overview
│   ├── modules/               # Module-specific documentation
│   │   ├── hooks.md
│   │   ├── stages.md
│   │   ├── config.md
│   │   ├── cli.md
│   │   └── web.md
│   └── decisions/             # Architectural decision records
├── issues/                    # Issue tracking
│   └── 042-add-feature/
│       ├── issue.yaml         # Metadata
│       ├── problem.md         # Problem statement
│       ├── research.md        # Research notes
│       ├── spec.md            # Implementation spec
│       ├── spec_review.md     # Plan self-assessment
│       └── review.md          # Code review notes
├── notes/                     # Imported research notes
├── skills/                    # Stage instructions (Jinja templates)
│   ├── AGENTS.md              # System prompt for agents
│   ├── define.md              # Define stage instructions
│   ├── research.md            # Research stage instructions
│   ├── plan.md                # Plan stage instructions
│   ├── plan_assess.md         # Plan assessment instructions
│   ├── plan_revise.md         # Plan revision instructions
│   ├── implement.md           # Implementation instructions
│   ├── docs_update.md         # Documentation update instructions
│   └── code_review.md         # Code review instructions
└── templates/                 # Document templates
    ├── problem.md
    ├── research.md
    ├── spec.md
    ├── spec_review.md
    ├── review.md
    └── docs_update.md
```

## Configuration

Main config: `.agenttree.yaml` (in repo root)

See the full documentation at https://github.com/davefowler/agenttree
