-- Find originals by file ending
-- Run each statement separately in a fresh development database.

CREATE TABLE unishop.negatives (id TEXT PRIMARY KEY, body TEXT);

INSERT INTO unishop.negatives VALUES ('A', 'portrait.raw'), ('B', 'raw_notes.txt'), ('C', 'coast.raw');

SELECT id, body
FROM unishop.negatives
WHERE body LIKE '%raw%'
ORDER BY id;

SELECT body
FROM unishop.negatives
WHERE body LIKE '%.raw'
ORDER BY body;
