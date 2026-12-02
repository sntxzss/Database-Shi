DROP TABLE IF EXISTS pets;
DROP TABLE IF EXISTS owners;
CREATE TABLE owners (
    id integer PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    name text NOT NULL,
    city text NOT NULL DEFAULT 'Київ'
);
CREATE TABLE pets (
    id integer PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    name text NOT NULL,
    kind text NOT NULL CHECK (kind IN ('кіт', 'пес', 'папуга')),
    age integer CHECK (age >= 0),
    owner_id integer REFERENCES owners(id) ON DELETE CASCADE
);
