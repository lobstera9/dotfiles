# Python
- Follow PEP 8; format with the project formatter (black or ruff format).
- Type hints on all public functions; dataclasses or pydantic models for structured data.
- Context managers for resources.
- Raise specific exceptions; never use bare except.
- f-strings for formatting; pathlib for paths.
- Keep modules small; no logic at import time.
- Prefer the standard library before adding a dependency.
