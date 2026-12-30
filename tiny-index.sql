CREATE TABLE evidence (evidence_id INTEGER PRIMARY KEY, body TEXT NOT NULL, source TEXT, locator TEXT);
CREATE VIRTUAL TABLE postings USING fts5(evidence_id UNINDEXED, terms, weight UNINDEXED, tokenize='porter unicode61');

CREATE VIEW search AS
SELECT q, pos, evidence_id, body, source, locator
FROM (
  SELECT j.json AS q, evidence_id, row_number() OVER (
    PARTITION BY j.json ORDER BY min(rank * coalesce(weight, 1)), evidence_id
  ) AS pos
  FROM json_each AS j CROSS JOIN postings(j.value)
  WHERE j.key IS NULL AND j.type = 'text' AND trim(j.value) <> ''
  GROUP BY j.json, evidence_id
) JOIN evidence USING (evidence_id)
WHERE pos <= 8 ORDER BY pos;
