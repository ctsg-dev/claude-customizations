# Quick Reference Guide

## 🚀 Common Commands

### .NET
```bash
# Build & Run
dotnet restore
dotnet build
dotnet run
dotnet watch run

# Testing
dotnet test
dotnet test --filter "FullyQualifiedName~UnitTest"

# Database (EF Core)
dotnet ef migrations add MigrationName
dotnet ef database update
dotnet ef migrations remove

# Publishing
dotnet publish -c Release
```

### Python
```bash
# Environment Setup
python -m venv .venv
source .venv/bin/activate  # Windows: .venv\Scripts\activate
pip install -r requirements.txt

# Running
python main.py
uvicorn main:app --reload  # FastAPI
flask run  # Flask

# Testing
pytest
pytest -v
pytest -k "test_name"
pytest --cov

# Database (Alembic)
alembic revision --autogenerate -m "migration name"
alembic upgrade head
alembic downgrade -1
```

## ⚠️ Common Pitfalls

### .NET
- ❌ `async void` → ✅ `async Task`
- ❌ `.Result` or `.Wait()` → ✅ `await`
- ❌ Missing `CancellationToken` → ✅ Add to async methods
- ❌ Unvalidated DTOs → ✅ Use DataAnnotations or FluentValidation

### Python
- ❌ `def func(items=[]):` → ✅ `def func(items=None):`
- ❌ `except:` → ✅ `except Exception as e:`
- ❌ Missing type hints → ✅ `def func(x: int) -> str:`
- ❌ Unvalidated input → ✅ Use Pydantic models

## 🔍 Code Patterns

### .NET API Controller
```csharp
[ApiController]
[Route("api/[controller]")]
public class UsersController : ControllerBase
{
    [HttpGet("{id}")]
    public async Task<ActionResult<UserDto>> GetUser(
        int id,
        CancellationToken ct)
    {
        // Implementation
    }
}
```

### Python FastAPI Endpoint
```python
@app.get("/users/{user_id}")
async def get_user(user_id: int) -> UserResponse:
    # Implementation
    pass
```

## 📦 Dependency Management

### .NET
```bash
dotnet add package PackageName
dotnet remove package PackageName
dotnet list package
```

### Python
```bash
pip install package-name
pip uninstall package-name
pip list
pip freeze > requirements.txt
```

## 🐛 Debugging Tips

### .NET
- Use `ILogger<T>` for logging
- Set breakpoints in VS/VS Code
- Check `launchSettings.json` for environment variables

### Python
- Use `logging` module, not `print()`
- Use `breakpoint()` for debugging
- Check `.env` files for environment variables

## 📚 More Information
- Full documentation: [INDEX.md](INDEX.md)
- .NET specific: [DOTNET_INDEX.md](DOTNET_INDEX.md)
- Python specific: [PYTHON_INDEX.md](PYTHON_INDEX.md)
