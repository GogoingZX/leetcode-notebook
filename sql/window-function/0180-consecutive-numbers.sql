/*
- Title: Consecutive Numbers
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

- Example 1:
    Input:
        Logs table:
        +----+-----+
        | id | num |
        +----+-----+
        | 1  | 1   |
        | 2  | 1   |
        | 3  | 1   |
        | 4  | 2   |
        | 5  | 1   |
        | 6  | 2   |
        | 7  | 2   |
        +----+-----+
    Output:
        +-----------------+
        | ConsecutiveNums |
        +-----------------+
        | 1               |
        +-----------------+
    Explanation: 1 is the only number that appears consecutively for at least three times.
*/


/*
====================================================================================================
Solution 1 (mine): Compare each row with its two neighbours
====================================================================================================
Idea:
    For each row, read the previous row's num with LAG and the next row's num with LEAD.
    If all three are equal, the row is the middle of a run of three.
    DISTINCT removes the repeats that a run longer than three produces.
    Neighbouring rows are taken as consecutive ids, which holds because id is an autoincrement column.
Resource cost:
    Table reads: Logs is read 1 time.
    Sort or group: 1 sort by id, shared by LEAD and LAG because they use the same window,
        and 1 deduplication of the result for DISTINCT.
Optimization:
    Room: no.
        One read and one sort give every row its neighbours.
        The DISTINCT is needed here: a run of four equal values has two middle rows and would return the number twice.
Review:
    Approach: optimal for a run of exactly three.
        For a run of N, the "id minus row number" grouping of consecutive-login.sql generalizes better.
    Implementation: correct. The arguments "1, NULL" of LEAD and LAG are the default values and can be omitted.
    Style: "over" and "distinct" are lowercase while the other keywords are uppercase.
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
