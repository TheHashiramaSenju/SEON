# SEON database migrations

Create real Alembic revisions only after the SQLAlchemy models and relationships
are implemented and reviewed. Do not use an empty placeholder migration. Generate
and inspect migrations with the repository's migration workflow, then test both
fresh database creation and upgrade from the previous schema.
