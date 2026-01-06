# Documentation Index

## 📚 Documentation Structure

This project uses a tiered documentation approach:

- **Tier 1**: CLAUDE.md (root) - Universal rules and quick navigation
- **Tier 2**: Language-specific indexes (this directory)
- **Tier 3**: Detailed technical documentation (linked from indexes)

## 🗂️ Available Documentation

### Getting Started
- [📖 README](README.md) - **START HERE** - Complete system overview
- [Quick Reference Guide](QUICK_REF.md) - Common commands and patterns

### Language-Specific Guides
- [.NET Development](DOTNET_INDEX.md) - C# 13, ASP.NET Core, EF Core 9
- [Python Development](PYTHON_INDEX.md) - FastAPI, SQLAlchemy, Pytest

### Optimization Guides
- [⚡ Optimized Mode](OPTIMIZED_MODE.md) - Token optimization strategies
- [🧠 KV-Cache Optimization](KV_CACHE.md) - Cache hit rate optimization
- [🎭 Playwright Patterns](PLAYWRIGHT_PATTERNS.md) - Web scraping best practices

### Detailed Technical Docs (.NET)
- DOTNET_API.md - Controllers, Minimal APIs, routing
- DOTNET_DATABASE.md - EF Core, migrations, database patterns
- DOTNET_TESTING.md - xUnit, test patterns, mocking
- DOTNET_DEPLOYMENT.md - Docker, Azure, IIS deployment

### Detailed Technical Docs (Python)
- PYTHON_API.md - FastAPI/Flask patterns, routing
- PYTHON_DATABASE.md - SQLAlchemy, Alembic migrations
- PYTHON_TESTING.md - Pytest patterns, fixtures
- PYTHON_DEPLOYMENT.md - Docker, cloud deployment

## 🎯 How to Use This Documentation

1. **Start with CLAUDE.md** in the project root for global rules
2. **Navigate to language-specific index** (DOTNET_INDEX.md or PYTHON_INDEX.md)
3. **Reference detailed docs** as needed for specific tasks

## 📝 Documentation Guidelines

When updating documentation:
- Keep Tier 1 (CLAUDE.md) under 800 tokens
- Keep Tier 2 (indexes) focused on navigation and common commands
- Use Tier 3 for detailed technical information
- Always update this index when adding new documentation files
