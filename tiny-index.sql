CREATE VIRTUAL TABLE passages USING fts5(
  id UNINDEXED, content, tags UNINDEXED, source UNINDEXED, locator UNINDEXED,
  tokenize='porter unicode61'
);

CREATE VIEW search AS
SELECT q, pos, id, content, tags, source, locator
FROM (
  SELECT j.json AS q, p.id, p.content, p.tags, p.source, p.locator,
    row_number() OVER (
      PARTITION BY j.json ORDER BY p.rank * CASE WHEN j.key = 0 AND EXISTS (
        SELECT 1 FROM json_each(j.json) AS t JOIN json_each(p.tags) AS a ON a.value = t.value
        WHERE t.key > 0
      ) THEN 1.15 ELSE 1 END, p.rowid
    ) AS pos
  FROM json_each AS j CROSS JOIN passages(j.value) AS p
  WHERE (j.key IS NULL OR j.key = 0) AND j.type = 'text' AND trim(j.value) <> ''
)
WHERE pos <= 8 ORDER BY pos;
