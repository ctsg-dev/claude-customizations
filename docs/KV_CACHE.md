# KV-Cache Optimization Guide

## 🧠 What is KV-Cache?

**Key-Value Cache** stores the computed attention keys and values from the transformer model. When context is reused, the model doesn't need to recompute these values, resulting in:

- ⚡ **Faster TTFT** (Time to First Token) - Up to 10x faster
- 💰 **Lower Cost** - Reduced inference compute
- 🎯 **Better UX** - More responsive interactions

## 📊 How KV-Cache Works

```
Without Cache:
User prompt → Full attention computation → Response
[Slow, expensive]

With Cache:
User prompt → Check cache → Reuse cached keys/values → Response
[Fast, cheap]
```

### Cache Hit vs Miss

**Cache Hit**: New prompt shares prefix with cached context
- Example: "Update src/api/users.ts" after discussing "src/api/users.ts"
- Result: Fast response, low cost

**Cache Miss**: New prompt has no shared prefix
- Example: Jumping between unrelated files/topics
- Result: Slower response, higher cost

## ✅ Maximizing Cache Hit Rate

### 1. Consistent Prompt Structure

**BAD - Varying structure:**
```
Session 1: "Can you look at the file located at src/utils/helper.ts?"
Session 2: "Check out src/utils/helper.ts"
Session 3: "I need you to review src/utils/helper.ts"
```

**GOOD - Consistent structure:**
```
Session 1: "Review src/utils/helper.ts"
Session 2: "Update src/utils/helper.ts"
Session 3: "Test src/utils/helper.ts"
```

### 2. Reference by Path, Not Content

**BAD - Copying content:**
```markdown
User: Update the login function
Claude: Here's the current login function:
[Copies 50 lines of code]
Now here's the updated version:
[Copies 50 lines again with changes]
```

**GOOD - Reference by path:**
```markdown
User: Update the login function
Claude: I'll update the login function at src/auth/login.ts:23
[Uses Edit tool with file path]
Updated src/auth/login.ts:23-45
```

### 3. Keep Context Focused

**BAD - Context switching:**
```
User: Fix the API
Claude: [Reads 10 unrelated files]
Claude: [Discusses database, UI, and deployment]
User: Just fix the API endpoint
```

**GOOD - Focused context:**
```
User: Fix the API endpoint in src/api/users.ts
Claude: [Reads src/api/users.ts]
Claude: [Focuses on API endpoint fix]
Claude: Fixed src/api/users.ts:34
```

### 4. Reuse Documentation References

**BAD - Explaining every time:**
```
Session 1: [Claude explains .NET conventions from scratch]
Session 2: [Claude explains .NET conventions again]
Session 3: [Claude explains .NET conventions again]
```

**GOOD - Reference docs:**
```
Session 1: "Following docs/DOTNET_INDEX.md conventions"
Session 2: "Per docs/DOTNET_INDEX.md guidelines"
Session 3: "See docs/DOTNET_INDEX.md for patterns"
```

### 5. Structured File Reading

**BAD - Reading randomly:**
```
Claude reads: Z.cs, then A.cs, then M.cs, then B.cs
[No pattern, poor caching]
```

**GOOD - Ordered reading:**
```
Claude reads: src/api/*.cs alphabetically
[Predictable pattern, better caching]
```

## 🎯 Cache-Friendly Patterns

### Pattern 1: File Path Anchors
```markdown
# Instead of:
"The function in the users file needs updating"

# Use:
"Update function at src/api/users.ts:45"
```

### Pattern 2: Incremental Context Building
```markdown
# Session flow:
1. "Review src/api/users.ts" [Cache miss, but now cached]
2. "Update src/api/users.ts:45" [Cache hit!]
3. "Test src/api/users.ts" [Cache hit!]
4. "Document src/api/users.ts" [Cache hit!]
```

### Pattern 3: Batch Similar Operations
```markdown
# Instead of:
"Fix bug in users.ts"
[Later] "Fix bug in posts.ts"
[Later] "Fix bug in comments.ts"

# Batch:
"Fix bugs in src/api/*.ts - users, posts, comments"
[Single context, better caching]
```

### Pattern 4: Consistent Tool Usage
```markdown
# Use Read tool consistently:
Read src/api/users.ts
Read src/api/posts.ts
Read src/api/comments.ts

# Not:
Read src/api/users.ts
cat src/api/posts.ts
Get contents of comments.ts
```

## 📈 Measuring Cache Performance

### Indirect Indicators (User Observable):
1. **Response Time**: Faster = likely cache hit
2. **Cost**: Lower = better cache usage
3. **Session Flow**: Smooth = good caching

### What to Track:
```bash
# Time tracking
time1=$(date +%s%N)
# [Claude responds]
time2=$(date +%s%N)
ttft=$((($time2 - $time1) / 1000000)) # milliseconds

# Pattern:
# First mention of file: ~2000ms (cache miss)
# Subsequent mentions: ~200ms (cache hit)
```

## 🚫 Cache-Busting Anti-Patterns

### Anti-Pattern 1: Unnecessary Context Injection
```markdown
# DON'T:
User: "Update users.ts"
Claude: "Let me first explain the entire codebase architecture,
the history of the project, the team structure, and best practices
before updating users.ts..."

# DO:
User: "Update users.ts"
Claude: "Updating src/api/users.ts:45..."
```

### Anti-Pattern 2: Copy-Paste Responses
```markdown
# DON'T:
Claude: "Here's the entire file: [500 lines]
Now here's the updated file: [500 lines]"

# DO:
Claude: "Updated src/api/users.ts:45-52 [Uses Edit tool]"
```

### Anti-Pattern 3: Explaining the Obvious
```markdown
# DON'T:
User: "Add a comment to line 45"
Claude: "Comments in C# are created using // for single-line
and /* */ for multi-line. The purpose of comments is to..."

# DO:
User: "Add a comment to line 45"
Claude: "Added comment to src/api/users.ts:45"
```

## 🎓 Advanced Cache Optimization

### Technique 1: Session Priming
```markdown
# At session start, establish common context:
"Working in .NET 9 project, following docs/DOTNET_INDEX.md"
[This prefix now cached for entire session]
```

### Technique 2: Context Anchoring
```markdown
# Create reusable anchors:
"Project structure: src/api/, src/models/, src/services/"
[Reference these paths consistently throughout session]
```

### Technique 3: Hierarchical Context
```markdown
# Build context in layers:
1. Project level: "ASP.NET Core API"
2. Module level: "src/api/users/"
3. File level: "src/api/users/UserController.cs"
4. Function level: "GetUser method at line 45"

[Each layer caches and reuses previous layers]
```

## 📋 Cache Optimization Checklist

Before each Claude interaction, ask:
- [ ] Can I reference by path instead of copying content?
- [ ] Is my prompt structure consistent with previous prompts?
- [ ] Am I staying focused on current task?
- [ ] Am I reusing established context?
- [ ] Am I using tools consistently?
- [ ] Am I avoiding unnecessary explanations?

## 🔬 Benchmark Example

```markdown
### Scenario: Update 5 API endpoints

# Regular Mode (Poor Caching):
- Time: 5 × 2000ms = 10,000ms
- Each file read = cache miss
- Total tokens: 50,000

# Optimized Mode (Good Caching):
- Time: 2000ms + (4 × 200ms) = 2,800ms
- First file = cache miss, rest = cache hits
- Total tokens: 15,000

# Improvement:
- 72% faster TTFT
- 70% fewer tokens
```

## 🎯 Summary

**Golden Rules for KV-Cache Optimization:**
1. **Be consistent** in how you structure prompts
2. **Reference, don't copy** file contents
3. **Stay focused** on current task
4. **Reuse context** whenever possible
5. **Use patterns** that the model can predict

**Result**: Faster responses, lower costs, better UX.

## 📚 Related Documentation
- [Optimized Mode Overview](OPTIMIZED_MODE.md)
- [Spec-Driven Development](SDD_TEMPLATES.md)
- [Task Tool Best Practices](TASK_TOOL.md)
