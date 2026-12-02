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

INSERT INTO owners (name, city)
VALUES ('Оля', 'Львів'), ('Петро', 'Київ'), ('Ірина', 'Одеса')
RETURNING id, name;
INSERT INTO pets (name, kind, age, owner_id) VALUES
    ('Мурка', 'кіт', 3, 1), ('Рекс', 'пес', 5, 1),
    ('Кеша', 'папуга', NULL, 2);
UPDATE pets SET age = 4 WHERE name = 'Мурка' RETURNING name, age;

SELECT name, age FROM pets
WHERE age IS NOT NULL AND kind IN ('кіт', 'пес')
ORDER BY age DESC LIMIT 10 OFFSET 0;

SELECT o.name, COUNT(p.id) AS pets, MAX(p.age) AS oldest
FROM owners o LEFT JOIN pets p ON p.owner_id = o.id
GROUP BY o.id, o.name HAVING COUNT(p.id) < 2
ORDER BY pets DESC;

DELETE FROM owners WHERE name = 'Оля' RETURNING name;
SELECT name FROM pets;