Tiny Index is a SQLite search index you can ship as a single file.

`content` is the only text indexed and the full text returned for a match. Combine a passage, context, keywords and related topics in one block, or use any other layout. Keep identifiers, optional tags (a JSON array) and source references separate.

`SELECT * FROM search WHERE q = json_quote('north pump');` For a tag boost, use `json_array('north pump', 'maintenance')` instead.
