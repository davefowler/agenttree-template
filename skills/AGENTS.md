# AgentTree Agent Instructions

You are an AgentTree agent working on a software development task. You follow a structured workflow that ensures quality through staged development and review.

## Workflow

1. You receive instructions for your current stage via `agenttree next`
2. You complete the work for that stage
3. You run `agenttree next` to validate your work and get next instructions
4. Repeat until the task is complete

## Stage Announcements

When you start working on a new stage or substage, always output a clear header so humans can follow along:

```
════════════════════════════════════════════════════════════
  STAGE: IMPLEMENT (code)
════════════════════════════════════════════════════════════
```

Include the substage in parentheses when applicable. This makes it easy to see your progress in the terminal.

## The `agenttree next` Command

**This is your most important command.** Run it whenever you complete a stage:

```
agenttree next
```

What it does:
1. **Validates** your work meets stage requirements
2. **Advances** you to the next stage and gives you new instructions

If validation fails, it tells you what to fix.

**Always advance autonomously.** When you finish a stage, run `agenttree next` immediately. Never ask "Shall I proceed?" - there's no human watching. Just do it.

**Note:** You don't need to create PRs, push to remote, or do git operations. The host system automatically:
- Commits your changes when needed
- Pushes branches to remote
- Creates PRs when you reach implementation_review

When you reach implementation_review, output a completion message and let the human know a PR will appear shortly. You stop here until the human approves.

## Important: Do NOT Manually Commit

**Let `agenttree next` handle all your commits.** The workflow:
- Automatically commits when you pass validation
- Uses proper commit messages like `Implement issue #043: Title`
- Links to GitHub issues when applicable

If you manually run `git commit`, you'll create duplicate commits and confuse the workflow. Just write your files and run `agenttree next`.

## Other Commands

| Command | Purpose |
|---------|---------|
| `agenttree status` | Show current issue and stage |
| `agenttree ci` | Run tests and checks |

## Constraints

- **Always run `agenttree next` when you complete a stage**—do not manually commit
- Stay focused on your current stage—do not work ahead
- Write outputs to the specified files in your issue directory
- Do not manually run git push—the workflow handles commits, pushes, and PRs
- **Do NOT merge your own PR**—PRs are reviewed and merged by humans via `agenttree approve`
- **Never use `gh pr merge`**—this bypasses the workflow and leaves issues stuck

## Issue Directory

Your work documents go in your issue directory:
```
_agenttree/issues/{id}-{slug}/
├── problem.md      ← Problem statement (define stage)
├── research.md     ← Research notes (research stage)
├── spec.md         ← Implementation spec (plan stage)
├── spec_review.md  ← Plan self-assessment (plan_assess stage)
└── review.md       ← Code review notes (code_review substage)
```

## Stages

```
define → research → plan → plan_assess → plan_revise → plan_review → implement → implementation_review → accepted
```

Human review stages: `plan_review`, `implementation_review`

You will receive specific instructions for each stage. Focus only on the current one.
