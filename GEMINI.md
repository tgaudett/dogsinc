# Project Mandates (Dogs Inc)

## Python Development
- Use `.venv` for all project dependencies.
- Ensure all new dependencies are documented in `README.md`.
- Use `python-dotenv` for managing environment variables.
- Follow PEP 8 style guidelines for all Python code.

## Database Management
- Database: PostgreSQL
- Use `psycopg` (v3) as the default database adapter.
- Never commit credentials to source control.
- All database schema changes should be documented.

## Architectural Standards
- Keep business logic separate from database access logic.
- Use meaningful names for all database tables and columns.
- Ensure all database connections are properly closed after use.
