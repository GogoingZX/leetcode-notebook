/*
- Link: https://leetcode.com/problems/exchange-seats/
- Difficulty: Medium

- Schema:
    Table: Seat
    +-------------+---------+
    | Column Name | Type    |
    +-------------+---------+
    | id          | int     |
    | student     | varchar |
    +-------------+---------+
    id is the primary key (unique value) column for this table.
    Each row of this table indicates the name and the ID of a student.
    The ID sequence always starts from 1 and increments continuously.

- Question:
    Write a solution to swap the seat id of every two consecutive students.
    If the number of students is odd, the id of the last student is not swapped.
    Return the result table ordered by id in ascending order.

- Idea:
    Solution 1: keep the ids and swap the students.
    For each row compute the id of its partner seat (odd id -> id + 1, even id -> id - 1), then join to fetch the partner's student.
    The last odd seat has no partner, so COALESCE falls back to the seat's own student.
    Solution 2: keep the students and swap the ids, which needs no join.
*/

-- Solution 1: swap the students
SELECT
    a.id
    ,COALESCE(b.student, a.student) AS student -- no partner means the last odd seat, which stays unchanged
FROM Seat AS a
LEFT JOIN (
    SELECT
        id
        ,student
        ,(CASE
            WHEN mod(id, 2) = 0 THEN id-1
            WHEN mod(id, 2) = 1 THEN id+1
            ELSE NULL
            END) AS new_id -- the seat this student moves to
    FROM Seat
    ) AS b
    ON a.id = b.new_id
ORDER BY a.id


-- Solution 2: swap the ids
-- a better solution
SELECT
    (CASE
        WHEN id % 2 = 0 THEN id-1
        WHEN id + 1 NOT IN (select id from Seat) THEN id -- the last odd seat has no next seat
        ELSE id + 1
        END) AS id
    ,student
FROM Seat
ORDER BY 1
