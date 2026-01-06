# Claude Code Customizations

A shareable collection of Claude Code customizations including project instructions, documentation templates, hooks, and settings for optimized development workflows.

## What's Included

### Core Files
- **CLAUDE.md** - Project-level instructions that Claude reads automatically
- **docs/** - Comprehensive documentation system with:
  - Index and navigation files
  - .NET 9 / C# 13 development guide
  - Python 3.11+ development guide
  - Optimization and best practices guides

### Hooks
- **session-start.sh** - Automatic session initialization that:
  - Detects project type (.NET, Python, or other)
  - Displays mode (optimized vs regular)
  - Shows git status and recent changes
  - Provides helpful reminders

### Settings
- **settings.example.json** - Example local settings with permissions configuration

## Quick Start

### Installation

1. **Clone or download this repository:**
   ```bash
   git clone <your-repo-url> ~/claude-customizations
   ```

2. **Copy files to your home directory:**
   ```bash
   # Copy CLAUDE.md to your home directory
   cp ~/claude-customizations/CLAUDE.md ~/CLAUDE.md

   # Copy docs folder
   cp -r ~/claude-customizations/docs ~/docs

   # Copy hooks
   mkdir -p ~/.claude/hooks
   cp ~/claude-customizations/.claude/hooks/session-start.sh ~/.claude/hooks/
   chmod +x ~/.claude/hooks/session-start.sh

   # Copy settings (optional)
   cp ~/claude-customizations/.claude/settings.example.json ~/.claude/settings.local.json
   ```

3. **Enable optimized mode (optional):**
   ```bash
   echo 'optimized' > ~/.claude/mode
   ```

### Project-Specific Setup

To use these customizations in a specific project:

```bash
cd /path/to/your/project

# Copy CLAUDE.md to project root
cp ~/claude-customizations/CLAUDE.md ./

# Copy docs folder to project
cp -r ~/claude-customizations/docs ./

# Customize for your project
# Edit CLAUDE.md and relevant docs files
```

## Features

### 1. Optimized Mode

Enable token-efficient workflows with:
- **KV-cache optimization** - Faster response times
- **Spec-driven development** - Write specs before code
- **Agentic task management** - Better delegation to subagents

```bash
# Enable
echo 'optimized' > ~/.claude/mode

# Disable
echo 'regular' > ~/.claude/mode

# Check current mode
cat ~/.claude/mode
```

### 2. Session Start Hook

Automatically displays at session start:
- Current mode (optimized/regular)
- Detected project type (.NET, Python, etc.)
- Git branch and recent commits
- Relevant documentation links
- Permission reminders

### 3. Documentation System

Three-tier documentation structure:
- **Tier 1**: CLAUDE.md (root) - Universal rules, kept under 800 tokens
- **Tier 2**: Language indexes - Quick navigation and common commands
- **Tier 3**: Detailed docs - In-depth technical information

### 4. Language-Specific Guides

**\.NET Guide** includes:
- .NET 9 / C# 13 best practices
- ASP.NET Core patterns
- EF Core 9 optimization
- Common pitfalls and solutions

**Python Guide** includes:
- FastAPI / Flask patterns
- SQLAlchemy best practices
- Pytest patterns
- Type hints and validation

## Usage

### Regular Mode (Default)
Good for:
- Quick fixes
- Exploratory sessions
- Learning/tutorials
- Immediate action

### Optimized Mode
Good for:
- New feature development
- Refactoring projects
- Production work
- Token efficiency matters

### Workflows

**Optimized Mode Workflow:**
1. Request feature
2. Claude explores codebase with Explore agent
3. Claude writes SPEC.md
4. User reviews and approves
5. Claude implements following spec
6. Spec updated with learnings

**Regular Mode Workflow:**
1. Request feature/fix
2. Claude implements directly
3. Iterate as needed

## Customization

### Modify CLAUDE.md

Edit the root CLAUDE.md to add project-specific rules:

```markdown
# Project Overview (Tier 1)

## 🎯 Purpose (≤50 words)
[Your project description]

## 🚨 Global Rules (Always Apply)
1. [Your rules]
```

### Add Language Support

Create a new index for your language:

```bash
cp ~/claude-customizations/docs/DOTNET_INDEX.md ~/docs/YOUR_LANGUAGE_INDEX.md
# Edit and customize
```

Update CLAUDE.md to reference it:

```markdown
## 🚀 Quick Start
- Read language-specific index:
  - Your Language → docs/YOUR_LANGUAGE_INDEX.md
```

### Customize Hook

Edit `.claude/hooks/session-start.sh` to add:
- Custom environment checks
- Project-specific reminders
- Tool version detection
- Additional git information

## File Structure

```
claude-customizations/
├── README.md                           # This file
├── CLAUDE.md                           # Project instructions template
├── .claude/
│   ├── hooks/
│   │   └── session-start.sh            # Session initialization hook
│   └── settings.example.json           # Example settings
└── docs/
    ├── README.md                       # Documentation overview
    ├── INDEX.md                        # Master documentation index
    ├── QUICK_REF.md                    # Quick reference guide
    ├── DOTNET_INDEX.md                 # .NET development guide
    ├── PYTHON_INDEX.md                 # Python development guide
    ├── OPTIMIZED_MODE.md               # Optimization strategies
    ├── KV_CACHE.md                     # Cache optimization guide
    └── PLAYWRIGHT_PATTERNS.md          # Web scraping patterns
```

## Best Practices

### KV-Cache Optimization
- ✅ Reference files by path instead of copying contents
- ✅ Use consistent prompt structure
- ✅ Stay focused on current task
- ❌ Don't copy-paste large file contents
- ❌ Don't switch context unnecessarily

### Spec-Driven Development
- ✅ Write specs before implementing features
- ✅ Get user approval before coding
- ✅ Update specs based on learnings
- ❌ Don't skip specs for "quick" features
- ❌ Don't start coding without clear requirements

### Task Delegation
- ✅ Use Explore agent for codebase understanding
- ✅ Use Plan agent for complex features
- ✅ Use background agents for parallel work
- ❌ Don't do everything in main conversation
- ❌ Don't block on tasks that can be parallelized

## Requirements

- Claude Code 2.0+
- Git (for session-start hook git features)
- Bash shell (for session-start hook)

## Troubleshooting

### Hook Not Running

```bash
# Ensure hook is executable
chmod +x ~/.claude/hooks/session-start.sh

# Test hook manually
~/.claude/hooks/session-start.sh
```

### Mode Not Detected

```bash
# Create mode file
mkdir -p ~/.claude
echo 'optimized' > ~/.claude/mode

# Verify
cat ~/.claude/mode
```

### Docs Not Loading

```bash
# Ensure CLAUDE.md exists in project root
ls -la CLAUDE.md

# Ensure docs folder exists
ls -la docs/
```

## Contributing

Feel free to customize these templates for your needs. Share improvements:
1. Fork this repository
2. Make your changes
3. Submit a pull request

## License

MIT License - Feel free to use and modify for your projects.

## Resources

- [Claude Code Documentation](https://code.claude.com/docs)
- [Claude Code GitHub](https://github.com/anthropics/claude-code)
- [Anthropic API Docs](https://docs.anthropic.com)

## Version History

- **v1.0.0** - Initial release
  - CLAUDE.md template
  - .NET 9 and Python guides
  - Session start hook
  - Optimized mode support
