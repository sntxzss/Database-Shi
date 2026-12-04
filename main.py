import os
import psycopg

URL = os.environ.get(
    "DATABASE_URL", "postgresql://postgres:secret@localhost:5432/learn"
)


