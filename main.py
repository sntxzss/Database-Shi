import os
import psycopg

URL = os.environ.get(
    "DATABASE_URL", "postgresql://postgres:secret@localhost:5432/learn"
)

with psycopg.connect(URL) as conn:
    with conn.cursor() as cur:
        cur.execute(
            "CREATE TABLE IF NOT EXISTS quotes ("
            " id integer PRIMARY KEY GENERATED ALWAYS AS IDENTITY,"
            " author text NOT NULL, body text NOT NULL)"
        )
        author = "Сковорода"
        # Параметри %s — ніколи не f-рядки!
        cur.execute(
            "INSERT INTO quotes (author, body) VALUES (%s, %s) "
            "RETURNING id",
            (author, "Світ ловив мене, та не спіймав."),
        )
        print("Додано цитату з id", cur.fetchone()[0])

        cur.execute(
            "SELECT id, body FROM quotes WHERE author = %s", (author,)
        )
        for quote_id, body in cur.fetchall():
            print(f"{quote_id}. {author}: {body}")
