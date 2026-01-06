# Python Development Index

## Stack
- Python 3.11+
- FastAPI / Flask
- SQLAlchemy / Pydantic
- Pytest

## Essential Commands
```bash
python -m venv .venv
source .venv/bin/activate  # On Windows: .venv\Scripts\activate
pip install -r requirements.txt
pytest
```

## Common Tasks
| Task | Doc |
|------|-----|
| API work | PYTHON_API.md |
| Database | PYTHON_DATABASE.md |
| Testing | PYTHON_TESTING.md |
| Deployment | PYTHON_DEPLOYMENT.md |

## Rules (Specific)
- ❌ No mutable default arguments
- ❌ No bare `except`
- ✅ Type hints required
- ✅ Pydantic validation mandatory

## Unknown Context Mode
If context is unclear, Claude must:
1. Ask what language or system is being modified
2. Ask if changes are production-critical
3. Avoid assumptions
