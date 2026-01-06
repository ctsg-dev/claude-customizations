# .NET Development Index

## Stack
- .NET 9 / C# 13
- ASP.NET Core
- EF Core 9
- xUnit for testing

## Essential Commands
```bash
dotnet restore
dotnet build
dotnet test
dotnet run
```

## Version Check & Migration
```bash
# Check current version
dotnet --version

# Upgrade to .NET 9
# 1. Update global.json (if present)
# 2. Update TargetFramework in .csproj: <TargetFramework>net9.0</TargetFramework>
# 3. Update package references to version 9.x
# 4. Run: dotnet restore
```

## .NET 9 Optimization Guidelines

### Performance Optimizations
- ✅ Use `SearchValues<T>` for efficient substring/character searching
- ✅ Enable PGO (Profile Guided Optimization) in production
- ✅ Use `System.Text.Json` source generators for serialization
- ✅ Prefer `Span<T>` and `Memory<T>` for memory-intensive operations
- ✅ Use `ArrayPool<T>` for temporary buffers

### C# 13 Features
- ✅ Use `params` collections (not just arrays)
- ✅ Leverage improved `lock` statement with `Lock` type
- ✅ Use new escape sequence `\e` instead of `\u001b`

### ASP.NET Core 9 Best Practices
- ✅ Use Native AOT for minimal APIs when possible
- ✅ Enable HTTP/3 for better performance
- ✅ Use keyed DI services for better service resolution
- ✅ Leverage `IExceptionHandler` for centralized error handling

### EF Core 9 Improvements
- ✅ Use complex types for value objects
- ✅ Leverage LINQ improvements (better translation)
- ✅ Use `ExecuteUpdate` and `ExecuteDelete` for bulk operations
- ✅ Enable HierarchyId for hierarchical data

### Project File Optimizations
```xml
<PropertyGroup>
  <TargetFramework>net9.0</TargetFramework>
  <Nullable>enable</Nullable>
  <ImplicitUsings>enable</ImplicitUsings>
  <TieredCompilation>true</TieredCompilation>
  <TieredCompilationQuickJit>true</TieredCompilationQuickJit>
  <PublishAot>false</PublishAot> <!-- Set true for AOT when applicable -->
</PropertyGroup>
```

## Common Tasks
| Task | Doc |
|------|-----|
| API development | DOTNET_API.md |
| Database / EF Core | DOTNET_DATABASE.md |
| Testing | DOTNET_TESTING.md |
| Deployment | DOTNET_DEPLOYMENT.md |

## Rules (Specific)
- ❌ No `async void`
- ❌ No blocking `.Result` or `.Wait()`
- ❌ Don't ignore nullable warnings
- ✅ Prefer `CancellationToken` in all async methods
- ✅ Validate all DTOs with DataAnnotations or FluentValidation
- ✅ Use `ILogger<T>` for structured logging
- ✅ Always dispose `IDisposable` (prefer `using` statements)

## Unknown Context Mode
If context is unclear, Claude must:
1. Ask what language or system is being modified
2. Ask if changes are production-critical
3. Avoid assumptions
