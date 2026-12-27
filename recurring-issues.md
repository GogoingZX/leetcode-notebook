# Recurring issues

This file lists the issues that the reviews of my own solutions raise in two or more files. Its purpose is to show which habits to change first: an issue whose last occurrence is old is a habit that has been fixed.

The `leetcode-notes` skill maintains this file. Each row holds one issue:

| Column | Content |
| --- | --- |
| Issue | The habit, in one phrase. |
| Do instead | The check to make or the form to write. |
| Seen in | Every file whose review raises the issue, in the order the files were processed. |
| Last seen | The date on which the most recent of those files was processed. |

## SQL

| Issue | Do instead | Seen in | Last seen |
| --- | --- | --- | --- |
| A `DISTINCT` that removes nothing | Before writing `DISTINCT`, ask whether the result can contain a repeated row. A primary key or a `GROUP BY` in the same query already makes rows unique. | `0182`, `0196`, `0197`, `0601` | 2026-12-09 |
| A second read of the same table where a window function is enough | To read a neighbouring row, use `LAG` or `LEAD`. To read a value of the whole group (first date, largest id), use an aggregate with `OVER`. | `0550`, `0626`, `1164` | 2026-12-09 |
| Adjacent rows treated as consecutive values | `LAG` and `LEAD` return the neighbouring row, not the neighbouring day or id. Compare the neighbour's date or id as well, or group by "value minus row number". | `0197`, `0601` | 2026-12-09 |
| An `ORDER BY` inside a subquery or a CTE | Remove it. The outer window function or the outer `ORDER BY` sorts again, and the inner order is not kept. | `1321`, `peak-timestamp` | 2026-12-09 |
| A column that is selected but never used | Select only the columns that a later step reads. | `1164`, `consecutive-login`, `peak-timestamp` | 2026-12-09 |
| A subquery in `FROM` without an alias | Always write `) AS <name>`. PostgreSQL before version 16 rejects the query otherwise. | `0197`, `0550`, `0601`, `1164`, `1321`, `consecutive-login` | 2026-12-09 |
| MySQL-only syntax | Write PostgreSQL: `EXTRACT(YEAR FROM x)` instead of `date_format(x, '%Y')`, and an unquoted name instead of a quoted string as a column alias. | `0182`, `1890` | 2026-12-09 |
| A position number in `GROUP BY` or `ORDER BY` | Name the column: `GROUP BY email` states the intent, `GROUP BY 1` does not. | `0182`, `0601`, `1890` | 2026-12-09 |
| Mixed keyword case | Write every keyword in uppercase, including `DISTINCT`, `OVER`, `AND`, and `IS NULL`. | `0180`, `0181`, `0182`, `0183`, `0196` | 2026-12-09 |

## Python

| Issue | Do instead | Seen in | Last seen |
| --- | --- | --- | --- |
| Code that does nothing | Remove `else: pass`, a final `return None`, a `continue` that is the last statement of the loop body, and a `break` that guards a loop over an empty range. | `0088`, `0189`, `1249`, `0015` | 2026-12-09 |
| An extra pass or an extra copy of the input | Compute inside the main loop what a separate list or a separate `sum` call computes, and iterate over the input directly instead of over a copy. A slice is a copy: loop over an index range instead of slicing inside a loop. | `0134`, `1249`, `0015`, `0121`, `0128` | 2026-12-11 |
| An unclear or misspelled name | Name a variable after what it holds, and read each name once more before finishing. | `0189`, `0881`, `0128` | 2026-12-11 |
| No spaces around an operator | Write `k - 1` and `m + n - 1`. | `0088`, `0611`, `0015`, `0026`, `0121`, `0128` | 2026-12-11 |
