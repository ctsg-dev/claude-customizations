#!/bin/bash
set -euo pipefail

echo "🧠 Claude Context Initializer"
echo "────────────────────────────"

# Check Claude operation mode
CLAUDE_MODE="regular"
if [ -f "$HOME/.claude/mode" ]; then
    CLAUDE_MODE=$(cat "$HOME/.claude/mode")
fi

echo "⚙️  Mode: $CLAUDE_MODE"
if [ "$CLAUDE_MODE" = "optimized" ]; then
    echo "   📊 KV-cache optimization: ON"
    echo "   📝 Spec-driven development: ON"
    echo "   🤖 Agentic task management: ON"
else
    echo "   ℹ️  To enable optimizations: echo 'optimized' > ~/.claude/mode"
fi

echo ""

# Detect project type
detect_project_type() {
    if ls *.sln >/dev/null 2>&1 || ls *.csproj >/dev/null 2>&1; then
        echo "DOTNET"
        return
    fi

    if [ -f "pyproject.toml" ] || [ -f "requirements.txt" ] || ls *.py >/dev/null 2>&1; then
        echo "PYTHON"
        return
    fi

    echo "OTHER"
}

PROJECT_TYPE=$(detect_project_type)

echo "📦 Project Type Detected: $PROJECT_TYPE"

case "$PROJECT_TYPE" in
    DOTNET)
        echo "💡 Defaulting Claude to .NET conventions"
        echo "   Docs: docs/DOTNET_INDEX.md"
        ;;
    PYTHON)
        echo "💡 Defaulting Claude to Python conventions"
        echo "   Docs: docs/PYTHON_INDEX.md"
        ;;
    OTHER)
        echo "💡 No language lock detected"
        echo "   Claude will ask clarifying questions"
        ;;
esac

echo ""
echo "📍 Git Status"
echo "Branch: $(git branch --show-current 2>/dev/null || echo 'N/A')"
git log -1 --oneline 2>/dev/null || true

# Smart Context Detection - Check recent changes
if git diff --name-only HEAD~1 2>/dev/null | grep -q "\.cs$"; then
    echo ""
    echo "💡 C# changes detected in recent commit"
    echo "   Relevant docs: docs/DOTNET_INDEX.md"
elif git diff --name-only HEAD~1 2>/dev/null | grep -q "\.py$"; then
    echo ""
    echo "💡 Python changes detected in recent commit"
    echo "   Relevant docs: docs/PYTHON_INDEX.md"
fi

echo ""
echo "🔐 Permission Reminders"
echo "   • File/folder edits: Answer Yes/No to stop future prompts"
echo "   • Other permissions: Choose Universal/Local/Temporary scope"

echo "────────────────────────────"
