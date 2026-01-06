# Claude Code Documentation System

## 🎯 Overview

This documentation system implements a token-optimized workflow for Claude Code, maximizing efficiency through:
- **KV-cache optimization** for faster responses
- **Spec-driven development** to reduce rework
- **Agentic task management** for better delegation
- **Structured context** for consistent behavior

## 📁 Documentation Structure

### Core Files
- **CLAUDE.md** (Root) - Universal rules and navigation
- **docs/INDEX.md** - Master documentation index
- **docs/QUICK_REF.md** - Common commands and patterns

### Language-Specific
- **docs/DOTNET_INDEX.md** - .NET 9 / C# 13 development
- **docs/PYTHON_INDEX.md** - Python 3.11+ development

### Optimization Guides
- **docs/OPTIMIZED_MODE.md** - Token optimization strategies
- **docs/KV_CACHE.md** - Cache optimization deep dive
- **docs/PLAYWRIGHT_PATTERNS.md** - Web scraping patterns

## 🚀 Quick Start

### 1. Enable Optimized Mode
```bash
# Enable optimizations
echo 'optimized' > ~/.claude/mode

# Verify
cat ~/.claude/mode
# Should output: optimized
```

### 2. Copy to Your Project
```bash
# Copy documentation template
cp ~/CLAUDE.md /path/to/your/project/
cp -r ~/docs /path/to/your/project/

# Customize for your project
# Edit CLAUDE.md, update docs/DOTNET_INDEX.md or docs/PYTHON_INDEX.md
```

### 3. Start Claude Session
```bash
cd /path/to/your/project
claude

# You'll see:
# 🧠 Claude Context Initializer
# ────────────────────────────
# ⚙️  Mode: optimized
#    📊 KV-cache optimization: ON
#    📝 Spec-driven development: ON
#    🤖 Agentic task management: ON
```

## 🎓 Using Optimized Mode

### Regular Mode (Default)
- Claude works normally
- No special optimizations
- Good for quick fixes, exploration

### Optimized Mode
- Spec-driven development workflow
- KV-cache optimization
- Better task delegation
- Token-efficient operations

### When to Use Each Mode

**Use Regular Mode for:**
- Quick one-line fixes
- Exploratory sessions
- Learning/tutorials
- Immediate action preferred

**Use Optimized Mode for:**
- New feature development
- Refactoring projects
- Production work
- Token efficiency matters

## 📋 Optimized Workflow Example

```bash
# 1. User requests feature
User: "Add user authentication to the API"

# 2. Claude uses Explore agent
Claude: [Launches Explore agent to understand codebase]

# 3. Claude writes spec
Claude: "I'll create a spec first: SPEC.md"
[Writes SPEC.md with proposed solution]

# 4. User reviews and approves
User: "Looks good, proceed"

# 5. Claude implements based on spec
Claude: [Implements following approved spec]
[Uses background agents for tests]

# 6. Feedback loop
Claude: "Implementation complete. Spec updated with learnings."
```

## 🔧 Configuration

### Mode Configuration
```bash
# Set mode
echo 'optimized' > ~/.claude/mode  # or 'regular'

# Check mode
cat ~/.claude/mode

# Mode is read at session start by:
# ~/.claude/hooks/session-start.sh
```

### Project-Specific Settings
Create `.claude/project.json` in your project:
```json
{
  "mode": "optimized",
  "language": "dotnet",
  "version": "9.0",
  "conventions": "docs/DOTNET_INDEX.md",
  "cache_ttl_hours": 24
}
```

## 📊 Measuring Success

### Key Metrics

1. **Time to First Token (TTFT)**
   - Regular: ~2000ms per request
   - Optimized: ~200ms on cache hits
   - Goal: 70%+ cache hit rate

2. **Token Usage**
   - Regular: High variance, more rework
   - Optimized: Lower, more predictable
   - Goal: 50% reduction in total tokens

3. **Rework Rate**
   - Regular: Higher (unclear specs)
   - Optimized: Lower (spec-driven)
   - Goal: <10% rework rate

### Tracking
```bash
# Create a log file for tracking
echo "$(date),optimized,feature_name,tokens_used,ttft_ms" >> ~/.claude/metrics.csv

# Analyze periodically
# Compare optimized vs regular mode sessions
```

## 🎯 Best Practices

### 1. KV-Cache Optimization
- ✅ Reference files by path
- ✅ Use consistent prompt structure
- ✅ Stay focused on current task
- ❌ Don't copy-paste file contents
- ❌ Don't switch context unnecessarily

### 2. Spec-Driven Development
- ✅ Write spec before code
- ✅ Get approval before implementing
- ✅ Update spec based on learnings
- ❌ Don't skip spec for "quick" features
- ❌ Don't start coding without clear requirements

### 3. Task Delegation
- ✅ Use Explore agent for codebase understanding
- ✅ Use Plan agent for complex features
- ✅ Use background agents for parallel work
- ❌ Don't do everything in main conversation
- ❌ Don't block on sequential tasks that can parallelize

### 4. Web Scraping
- ✅ Use Playwright (over Selenium)
- ✅ Cache scraped data aggressively
- ✅ Save as markdown for better KV-cache
- ❌ Don't re-scrape same URLs
- ❌ Don't paste HTML content in responses

## 🗂️ Directory Structure

```
your-project/
├── CLAUDE.md                    # Tier 1: Universal rules
├── SPEC.md                      # Current feature spec (when applicable)
├── .claude/
│   └── project.json             # Project-specific config
├── docs/
│   ├── INDEX.md                 # Master index
│   ├── QUICK_REF.md             # Quick reference
│   ├── DOTNET_INDEX.md          # .NET guide
│   ├── PYTHON_INDEX.md          # Python guide
│   ├── OPTIMIZED_MODE.md        # Optimization strategies
│   ├── KV_CACHE.md              # Cache optimization
│   └── PLAYWRIGHT_PATTERNS.md   # Web scraping
└── cache/                       # Scraped data cache
    ├── abc123.md
    └── def456.md
```

## 🔄 Update Workflow

### When Adding New Features
1. Update SPEC.md with feature description
2. Implement feature
3. Update relevant index (DOTNET_INDEX.md or PYTHON_INDEX.md)
4. Update QUICK_REF.md if new patterns added

### When Changing Conventions
1. Update language index (DOTNET_INDEX.md or PYTHON_INDEX.md)
2. Update CLAUDE.md if global rules change
3. Notify team of changes

## 🤝 Team Usage

### For Individual Developers
```bash
# Set your preference globally
echo 'optimized' > ~/.claude/mode

# Override per project
cd project-1 && echo 'optimized' > .claude/mode
cd project-2 && echo 'regular' > .claude/mode
```

### For Teams
```bash
# Commit project docs to git
git add CLAUDE.md docs/
git commit -m "Add Claude Code documentation"

# Each dev can set their own mode preference
# But project conventions are shared via docs/
```

## 📚 Learning Resources

### Getting Started
1. Read [OPTIMIZED_MODE.md](OPTIMIZED_MODE.md)
2. Review [KV_CACHE.md](KV_CACHE.md)
3. Practice with small features first

### Advanced
1. [PLAYWRIGHT_PATTERNS.md](PLAYWRIGHT_PATTERNS.md) - Web scraping
2. [Task Tool Best Practices](TASK_TOOL.md) - Agent delegation
3. [SDD Templates](SDD_TEMPLATES.md) - Spec templates

## ❓ FAQ

**Q: Do I need optimized mode for everything?**
A: No. Use regular mode for quick fixes and exploration.

**Q: How much faster is optimized mode?**
A: With good KV-cache hits, 5-10x faster TTFT. 50%+ token reduction.

**Q: Does this work with all Claude Code features?**
A: Yes, it's a set of conventions and workflows, not code changes.

**Q: Can I use this in a team?**
A: Yes! Commit CLAUDE.md and docs/ to git. Each dev sets their own mode.

**Q: What about non-.NET/Python projects?**
A: Create your own language index following the same pattern.

## 🚀 Next Steps

1. ✅ Enable optimized mode: `echo 'optimized' > ~/.claude/mode`
2. ✅ Copy docs to your project
3. ✅ Customize CLAUDE.md for your project
4. ✅ Try a feature using spec-driven development
5. ✅ Measure and optimize based on results

## 📞 Support

- Documentation: Start with [INDEX.md](INDEX.md)
- Issues: Check session-start.sh output for hints
- Mode switching: `cat ~/.claude/mode` to verify
- Reset: `echo 'regular' > ~/.claude/mode` to disable optimizations

---

**Remember**: The goal is **token efficiency** through **structured workflows** and **KV-cache optimization**. Start with optimized mode, measure results, refine approach.
