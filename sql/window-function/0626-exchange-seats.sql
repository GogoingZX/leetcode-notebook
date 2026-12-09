/*
- Title: Exchange Seats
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

- Example 1:
    Input:
        Seat table:
        +----+---------+
        | id | student |
        +----+---------+
        | 1  | Abbot   |
        | 2  | Doris   |
        | 3  | Emerson |
        | 4  | Green   |
        | 5  | Jeames  |
        +----+---------+
    Output:
        +----+---------+
        | id | student |
        +----+---------+
        | 1  | Doris   |
        | 2  | Abbot   |
        | 3  | Green   |
        | 4  | Emerson |
        | 5  | Jeames  |
        +----+---------+
    Explanation:
        Note that if the number of students is odd, there is no need to change the last one's seat.
*/


/*
====================================================================================================
Solution 1: Read the neighbour with LEAD and LAG
====================================================================================================
Idea:
    Keep the ids and swap the students.
    An odd seat takes the student of the next seat (LEAD), and an even seat takes the student of the previous seat (LAG).
    The last odd seat has no next seat, so LEAD returns NULL and COALESCE keeps the seat's own student.
Resource cost:
    Table reads: Seat is read 1 time.
    Sort or group: 1 sort by id, shared by LEAD, LAG, and the final ORDER BY, because all three use the same order.
Optimization:
    Room: no.
        One read and one sort is the least this problem needs, because the result itself must be ordered by id.
*/

SELECT
    id
    ,(CASE
        WHEN id % 2 = 1 THEN COALESCE(LEAD(student) OVER (ORDER BY id), student)
        ELSE LAG(student) OVER (ORDER BY id)
        END) AS student
FROM Seat
ORDER BY id


/*
====================================================================================================
Solution 2 (mine): Swap the ids with CASE
====================================================================================================
Idea:
    Keep the students and swap the ids, which needs no join.
    An even id becomes id - 1, and an odd id becomes id + 1.
    The exception is the last odd id: no seat id + 1 exists, so that id stays.
Resource cost:
    Table reads: Seat is read 2 times, once for the main query and once for the subquery that lists all ids.
    Sort or group: 1 sort for the final ORDER BY, and the list of ids must be searched once for every odd row.
Optimization:
    Room: yes.
    Cause: the NOT IN subquery reads the whole table only to learn whether a row is the last one.
    Fix: get the largest id in the same read with a window function, and compare with it: WHEN id = MAX(id) OVER () THEN id.
        Solution 1 avoids the question entirely.
    Gain: one fewer table read, and no search in a list of ids.
Review:
    Approach: sound. Swapping the ids instead of the students removes the join, which is a good observation.
    Implementation: correct. The test for the last odd seat reads the table again; see Optimization.
    Style: this query uses "id % 2" and Solution 3 uses "mod(id, 2)"; use one form.
*/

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


/*
====================================================================================================
Solution 3 (mine): Join each seat to its partner seat
====================================================================================================
Idea:
    Keep the ids and swap the students.
    For each row compute the id of its partner seat (odd id -> id + 1, even id -> id - 1), then join to fetch the partner's student.
    The last odd seat has no partner, so COALESCE falls back to the seat's own student.
Resource cost:
    Table reads: Seat is read 2 times, once as the seat and once as the partner.
    Join: each seat matches at most 1 partner, so the join produces n rows.
    Sort or group: 1 sort for the final ORDER BY.
Optimization:
    Room: yes.
    Cause: the second read and the join only fetch the student of the neighbouring row.
    Fix: read the neighbouring row with LEAD and LAG; see Solution 1.
    Gain: one fewer table read and no join.
Review:
    Approach: not optimal. A join whose only purpose is to read the neighbouring row is what LEAD and LAG are for, see Solution 1.
    Implementation: correct. The "ELSE NULL" branch can never run, because an id is always even or odd.
    Style: clear.
*/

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
