#!/bin/bash
# AgentTree Worktree Setup Script
#
# 🤖 AI AGENT: This script runs when setting up your worktree.
# If you encounter errors on your first task, this script likely needs customization.
# Feel free to modify it based on errors you see - future agents will benefit!
#
# This script receives three arguments:
#   $1 = WORKTREE_PATH (e.g., ~/Projects/worktrees/myapp/agent-1)
#   $2 = AGENT_NUM (e.g., 1, 2, 3)  ← YOUR AGENT IDENTITY
#   $3 = AGENT_PORT (e.g., 9001, 9002, 9003)
#
# After setup, you can access your identity via:
#   - Environment variable: $AGENT_NUM
#   - .env file: AGENT_NUM=1

set -e  # Exit on error

WORKTREE_PATH="$1"
AGENT_NUM="$2"
AGENT_PORT="$3"

echo "🔧 Setting up agent-$AGENT_NUM at $WORKTREE_PATH"
cd "$WORKTREE_PATH"

# ============================================================================
# ENVIRONMENT FILES - Customize based on your project's needs
# ============================================================================

# Basic .env copy (works for most projects)
if [ -f "../.env" ]; then
    cp ../.env .env
    echo "✓ Copied .env"
fi

# 🤖 AI: If you need multiple env files, add them here:
# cp ../.env.local .env.local
# cp ../.env.test .env.test

# Set agent-specific PORT and AGENT_NUM to avoid conflicts
if [ -f ".env" ]; then
    # Remove existing lines and add new ones
    sed -i.bak '/^PORT=/d' .env
    sed -i.bak '/^AGENT_NUM=/d' .env
    echo "PORT=$AGENT_PORT" >> .env
    echo "AGENT_NUM=$AGENT_NUM" >> .env
    rm .env.bak 2>/dev/null || true
    echo "✓ Set PORT=$AGENT_PORT and AGENT_NUM=$AGENT_NUM in .env"
else
    echo "PORT=$AGENT_PORT" > .env
    echo "AGENT_NUM=$AGENT_NUM" >> .env
    echo "✓ Created .env with PORT=$AGENT_PORT and AGENT_NUM=$AGENT_NUM"
fi

# ============================================================================
# AGENTTREE CONTEXT - Clone the issues/skills repo
# ============================================================================

# Initialize agent context (clones .agenttrees repo, verifies agent identity)
if command -v agenttree &> /dev/null; then
    agenttree context-init --agent "$AGENT_NUM" --port "$AGENT_PORT"
else
    echo "⚠️  agenttree CLI not found, skipping context-init"
    echo "   Install with: pip install agenttree"
fi

# ============================================================================
# DEPENDENCIES - Uncomment what your project uses
# ============================================================================

# 🤖 AI: If you see "command not found" or import errors, uncomment these:

# Node.js projects:
# npm install

# Python projects:
# pip install -r requirements.txt
# poetry install
# pipenv install

# Ruby projects:
# bundle install

# ============================================================================
# DATABASE - Only if your project needs it
# ============================================================================

# 🤖 AI: If you see database connection errors, uncomment these:

# Django:
# python manage.py migrate

# Rails:
# rails db:migrate

# Node.js:
# npm run db:migrate
# npx prisma migrate deploy

# ============================================================================
# BUILD STEPS - Only if your project needs compilation
# ============================================================================

# 🤖 AI: If you see "module not found" or build errors, uncomment these:

# npm run build
# make build
# cargo build

# ============================================================================
# AGENT-SPECIFIC CONFIG - For multi-agent isolation
# ============================================================================

# 🤖 AI: If agents interfere with each other, set unique values:

# Unique Redis instance per agent:
# echo "REDIS_URL=redis://localhost:600$AGENT_NUM" >> .env

# Unique database per agent:
# echo "DATABASE_NAME=myapp_agent_$AGENT_NUM" >> .env

# Unique directories:
# mkdir -p logs tmp uploads

# ============================================================================
# AGENT IDENTITY - Know yourself!
# ============================================================================

echo ""
echo "✅ Agent-$AGENT_NUM setup complete!"
echo ""
echo "📝 Your identity:"
echo "   AGENT_NUM: $AGENT_NUM"
echo "   PORT: $AGENT_PORT"
echo "   Your notes: .agenttrees/tasks/agent-$AGENT_NUM/"
echo ""
echo "📖 IMPORTANT: Read CLAUDE.md in your worktree for workflow instructions."
echo "   Then run: agenttree begin <stage> --issue <ID>"
echo ""
echo "🤖 To check your agent number at any time:"
echo "   echo \$AGENT_NUM"
echo "   cat .env | grep AGENT_NUM"
echo ""
echo "🤖 AI NOTE: If this setup didn't work for you, please improve this script"
echo "and push the changes so future agents can benefit!"
