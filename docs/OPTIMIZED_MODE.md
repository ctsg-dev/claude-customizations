# Optimized Mode - Claude Code

## 🎯 What is Optimized Mode?

Optimized Mode implements token-efficient workflows that reduce:
- **Time-to-first-token (TTFT)** via KV-cache optimization
- **Total token usage** via spec-driven development
- **Inference cost** through better context management

## 🔧 Enabling Optimized Mode

```bash
# Enable optimized mode
echo 'optimized' > ~/.claude/mode

# Disable optimized mode (back to regular)
echo 'regular' > ~/.claude/mode

# Check current mode
cat ~/.claude/mode
```

## 📋 Optimization Strategies

### 1. Spec-Driven Development (SDD)

**Workflow:**
```
1. User requests feature/change
2. Claude writes SPEC.md (no code yet)
3. User reviews and approves spec
4. Claude implements based on approved spec
5. Feedback loop for refinement
```

**Benefits:**
- Prevents wasted tokens on wrong implementations
- Clear requirements before coding
- Easier to validate approach

**Example SPEC.md Structure:**
```markdown
# Feature: User Authentication

## Problem
Need to add JWT-based authentication to API

## Proposed Solution
- Use ASP.NET Core Identity
- JWT tokens with 24h expiration
- Refresh token mechanism

## Files to Modify
- Startup.cs - Add authentication middleware
- appsettings.json - Add JWT config
- Controllers/AuthController.cs - NEW FILE

## API Endpoints
POST /api/auth/login
POST /api/auth/refresh
POST /api/auth/logout

## Testing Strategy
- Unit tests for token generation
- Integration tests for auth flow
```

### 2. Agentic Project Management

**Use Task Tool Effectively:**
```bash
# BAD: Doing everything in main conversation
Claude reads 50 files, searches, implements, tests...

# GOOD: Delegate to specialized agents
- Explore agent: Find relevant files
- Plan agent: Design implementation
- Background agents: Run tests while working
```

**Feedback Loop Pattern:**
```
1. User provides requirement
2. Claude uses Explore agent to understand codebase
3. Claude presents approach options
4. User selects approach
5. Claude uses Plan agent if complex
6. Implement with parallel background tasks
```

### 3. KV-Cache Optimization

**What is KV-Cache?**
Key-Value cache stores previously computed attention states. High cache hit rate = faster responses and lower cost.

**How to Maximize Cache Hits:**

#### ✅ DO:
- Reference files by path: `See src/api/users.ts:45`
- Use consistent file reading patterns
- Structure prompts similarly across sessions
- Reuse documentation references
- Keep session context focused

#### ❌ DON'T:
- Copy entire file contents into responses
- Vary prompt structure unnecessarily
- Mix unrelated context
- Repeat information already in conversation

**Example - Good Cache Usage:**
```
User: Update the login endpoint
Claude: I'll check the current implementation at src/api/auth.ts:23
[Uses Read tool - caches file content]
Claude: The implementation at src/api/auth.ts:23 needs updating
[References cached content by path]
```

**Example - Poor Cache Usage:**
```
User: Update the login endpoint
Claude: Here's the entire file content: [pastes 200 lines]
Claude: Now I'll modify this: [pastes 200 lines again with changes]
[No cache reuse - repeated content]
```

### 4. Playwright/Web Scraping Patterns

**When to Scrape:**
- Documentation not available locally
- Need current production data
- API exploration/testing

**Preferred Tools:**
- Playwright (over Selenium)
- Exa for AI-powered search
- Firecrawl for structured scraping

**Pattern:**
```typescript
// docs/PLAYWRIGHT_PATTERNS.md reference
import { chromium } from 'playwright';

async function scrapeAndCache(url: string) {
  const browser = await chromium.launch();
  const page = await browser.newPage();

  await page.goto(url);
  const content = await page.content();

  // Cache locally to avoid re-scraping
  await fs.writeFile(`cache/${hash(url)}.html`, content);

  await browser.close();
  return content;
}
```

## 📊 Measuring Optimization Success

### Key Metrics:
1. **TTFT (Time to First Token)**: Should decrease with KV-cache hits
2. **Total Tokens**: Should decrease with spec-driven development
3. **Task Completion Time**: May increase initially (spec phase) but decreases overall
4. **Rework Rate**: Should decrease significantly

### Benchmarking:
```bash
# Track token usage per session
# Compare optimized vs regular mode over time
# Measure cache hit rate (if available in logs)
```

## 🔄 Optimized Mode Workflow

### Starting a New Feature (Optimized):
```
1. User: "Add user profile feature"
2. Claude: Checks mode (optimized) ✓
3. Claude: Uses Explore agent to understand codebase
4. Claude: Writes SPEC.md with proposed solution
5. User: Reviews and approves/requests changes
6. Claude: Implements based on spec
7. Claude: Uses background agents for tests
8. Feedback: Update spec for next iteration
```

### Starting a New Feature (Regular):
```
1. User: "Add user profile feature"
2. Claude: Starts coding immediately
3. Potential misunderstanding leads to rework
4. More tokens used for corrections
```

## 🎓 Best Practices in Optimized Mode

1. **Always Write Specs First** for non-trivial changes
2. **Use Task Tool Liberally** - don't do everything yourself
3. **Reference by Path** - avoid copying content
4. **Cache External Data** - scrape once, reuse many
5. **Structure Consistently** - helps KV-cache
6. **Parallel Processing** - use background agents
7. **Feedback Loops** - refine approach based on results

## 🚫 When NOT to Use Optimized Mode

- Quick one-line fixes
- Experimental/exploratory sessions
- Learning/tutorial sessions
- When immediate action preferred over planning

## 📚 Related Documentation

- [KV-Cache Deep Dive](KV_CACHE.md)
- [Spec-Driven Development Templates](SDD_TEMPLATES.md)
- [Playwright Patterns](PLAYWRIGHT_PATTERNS.md)
- [Task Tool Best Practices](TASK_TOOL.md)
