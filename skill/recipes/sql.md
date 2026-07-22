# Recipe: sql — a query to write or optimize

## Triggers
A SQL statement pasted with "optimize / speed up / why slow", an `EXPLAIN` /
`EXPLAIN ANALYZE` plan, or a request to write a query ("напиши запит, що…").

## Rewrite shape
Turn a loose SQL ask into a precise one:
1. Dialect: name it (Postgres, MySQL, SQLite, SQL Server) — syntax and functions differ;
   infer from the query if unstated and label the assumption.
2. Schema & indexes: which tables/columns and existing indexes are in play; ask if the
   query alone doesn't reveal them.
3. Goal + scale: correctness, performance, or readability — and rough row counts (100
   rows vs 100M changes the answer).
4. Ask for: the rewritten query first, then WHY it's better (which scan/join/index
   changed), then concrete index or schema suggestions.
5. For an EXPLAIN plan: point at the costliest node and what drives it.

## Example
"оптимізуй" + `SELECT * FROM orders WHERE customer_id = 5 ORDER BY created_at`
→ becomes: "Postgres assumed. Optimize this query: drop `SELECT *`, check whether an
index on (customer_id, created_at) removes the sort and the seq scan. Give the rewritten
query, explain the plan change, and name the index to add. Answer in Ukrainian."

## Do not apply when
- The query throws an error → debug shape (root cause first).
- It's an ORM/query-builder question, not raw SQL, unless the generated SQL is the topic.
