/*
- Link: https://leetcode.com/problems/consecutive-numbers/
- Difficulty: Medium

- Schema:
    Table: Logs
    +-------------+---------+
    | Column Name | Type    |
    +-------------+---------+
    | id          | int     |
    | num         | varchar |
    +-------------+---------+
    In SQL, id is the primary key for this table.
    id is an autoincrement column starting from 1.

- Question:
    Write an SQL query to find all numbers that appear at least three times consecutively.

- Idea:
    For each row, read the previous row's num with LAG and the next row's num with LEAD.
    If all three are equal, the row is the middle of a run of three.
    DISTINCT removes the repeats that a run longer than three produces.
*/

SELECT distinct
    a.num AS ConsecutiveNums
FROM (
    SELECT
        num
        ,LEAD(num, 1, NULL) over (ORDER BY id) AS next_num
        ,LAG(num, 1, NULL) over (ORDER BY id) AS last_num
    FROM Logs
) AS a
WHERE
    num = next_num
    AND num = last_num
