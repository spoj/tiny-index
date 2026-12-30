Tiny Index is a SQLite search index you can ship as a single file. Store optional passage tags as a JSON array.
`SELECT * FROM search WHERE q = json_quote('north pump');` For a tag boost, use `json_array('north pump', 'maintenance')` instead.
