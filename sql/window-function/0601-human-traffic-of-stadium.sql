/*
- Title: Human Traffic of Stadium
- Link: https://leetcode.com/problems/human-traffic-of-stadium/
- Difficulty: Hard

- Schema:
    Table: Stadium
    +---------------+---------+
    | Column Name   | Type    |
    +---------------+---------+
    | id            | int     |
    | visit_date    | date    |
    | people        | int     |
    +---------------+---------+
    visit_date is the column with unique values for this table.
    Each row of this table contains the visit date and visit id to the stadium with the number of people during the visit.
    As the id increases, the date increases as well.

- Question:
    Write a solution to display the records with three or more rows with consecutive id's,
    and the number of people is greater than or equal to 100 for each.
    Return the result table ordered by visit_date in ascending order.

- Example 1:
    Input:
        Stadium table:
        +------+------------+-----------+
        | id   | visit_date | people    |
        +------+------------+-----------+
        | 1    | 2017-01-01 | 10        |
        | 2    | 2017-01-02 | 109       |
        | 3    | 2017-01-03 | 150       |
        | 4    | 2017-01-04 | 99        |
        | 5    | 2017-01-05 | 145       |
        | 6    | 2017-01-06 | 1455      |
        | 7    | 2017-01-07 | 199       |
        | 8    | 2017-01-09 | 188       |
        +------+------------+-----------+
    Output:
        +------+------------+-----------+
        | id   | visit_date | people    |
        +------+------------+-----------+
        | 5    | 2017-01-05 | 145       |
        | 6    | 2017-01-06 | 1455      |
        | 7    | 2017-01-07 | 199       |
        | 8    | 2017-01-09 | 188       |
        +------+------------+-----------+
    Explanation:
        The four rows with ids 5, 6, 7, and 8 have consecutive ids and each of them has >= 100 people attended.
        Note that row 8 was included even though the visit_date was not the next day after row 7.
        The rows with ids 2 and 3 are not included because we need at least three consecutive ids.
*/


/*
====================================================================================================
Solution 1: Group the busy rows into runs of consecutive ids
====================================================================================================
Idea:
    Keep only the rows with people >= 100, and number them with ROW_NUMBER in id order.
    Inside a run of consecutive ids the id and the row number both grow by 1, so "id - row number" is the same for the whole run.
    A gap in the ids, caused by a quiet row or by a missing id, changes that value, so each run gets its own value (grp).
    Count the rows of each grp and keep the rows whose run has at least 3 rows.
    Example: ids 2, 3, 5, 6, 7, 8 get row numbers 1 to 6, so grp is 1, 1, 2, 2, 2, 2, which gives one run of 2 and one run of 4.
    This is the same technique as consecutive-login.sql, and it works for a run of any length.
Resource cost:
    Table reads: Stadium is read 1 time, and the filter people >= 100 removes the quiet rows before any other step.
    Sort or group: 1 sort by id for ROW_NUMBER, 1 partitioning by grp for the count, and 1 sort for the final ORDER BY.
Optimization:
    Room: no.
        The quiet rows are dropped first, so every later step works on the smallest possible set of rows.
*/

SELECT
    id
    ,visit_date
    ,people
FROM (
    SELECT
        id
        ,visit_date
        ,people
        ,COUNT(*) OVER (PARTITION BY grp) AS run_length
    FROM (
        SELECT
            id
            ,visit_date
            ,people
            ,id - ROW_NUMBER() OVER (ORDER BY id) AS grp -- the same value for every row of one run
        FROM Stadium
        WHERE
            people >= 100
        ) AS busy
    ) AS runs
WHERE
    run_length >= 3
ORDER BY visit_date


/*
====================================================================================================
Solution 2 (mine): Look two rows back and two rows ahead
====================================================================================================
Idea:
    A row belongs to the answer when it sits in some window of three adjacent rows that all have people >= 100.
    The row can be the first, the last, or the middle row of such a window.
    So read the two rows before and the two rows after with LAG and LEAD, and test the three positions.
    Adjacent rows are taken as consecutive ids.
Resource cost:
    Table reads: Stadium is read 1 time.
    Sort or group: 1 sort by visit_date, shared by the four LAG and LEAD calls because they use the same window,
        1 deduplication of the result for DISTINCT, and 1 sort for the final ORDER BY.
Optimization:
    Room: yes.
    Cause: the DISTINCT is not needed, because the subquery returns each row of the table once and id is unique.
    Fix: remove DISTINCT.
    Gain: one fewer deduplication step.
Review:
    Approach: sound for a run of 3 only.
        Every extra row of run length needs more LAG and LEAD columns and more conditions; Solution 1 works for any length.
    Implementation: wrong when the ids have gaps (confirmed by running).
        Error 1: neighbouring rows are treated as consecutive ids, but the query never compares the ids.
            Evidence: ids 1, 2, 4 that are all busy are returned, although the ids are not consecutive.
            Fix: read the neighbours' ids with LAG and LEAD as well, and require in each condition that the ids are exactly 1 or 2 apart.
        Corrected lines (run on the example, on ids 1, 2, 4, and on ids 1, 2, 4, 5, 6):
            Before:
                        ,LEAD(people, 2, NULL) OVER (ORDER BY visit_date) AS next_2
                    FROM Stadium
                    )
                WHERE
                    (people >= 100 and next_1 >= 100 and next_2 >= 100)
                    OR (people >= 100 and last_1 >= 100 and last_2 >= 100)
                    OR (people >= 100 and last_1 >= 100 and next_1 >= 100)
            After:
                        ,LEAD(people, 2, NULL) OVER (ORDER BY visit_date) AS next_2
                        ,LAG(id, 2, NULL) OVER (ORDER BY visit_date) AS last_id_2
                        ,LAG(id, 1, NULL) OVER (ORDER BY visit_date) AS last_id_1
                        ,LEAD(id, 1, NULL) OVER (ORDER BY visit_date) AS next_id_1
                        ,LEAD(id, 2, NULL) OVER (ORDER BY visit_date) AS next_id_2
                    FROM Stadium
                    )
                WHERE
                    (people >= 100 and next_1 >= 100 and next_2 >= 100 and next_id_2 = id + 2)
                    OR (people >= 100 and last_1 >= 100 and last_2 >= 100 and last_id_2 = id - 2)
                    OR (people >= 100 and last_1 >= 100 and next_1 >= 100 and last_id_1 = id - 1 and next_id_1 = id + 1)
        Two smaller points, neither of which changes the result:
            "people >= 100" is repeated in all three conditions and can be factored out: people >= 100 AND (... OR ... OR ...).
            The DISTINCT is redundant; see Optimization.
    Style: ORDER BY 1 sorts by id where the problem asks for visit_date; the order is the same, but naming the column states the intent.
Dialect note:
    PostgreSQL before version 16 rejects a subquery in FROM that has no alias.
    Before:
        FROM Stadium
        )
    WHERE
    After:
        FROM Stadium
        ) AS t
    WHERE
*/

SELECT distinct
    id
    ,visit_date
    ,people
FROM (
    SELECT
        id
        ,visit_date
        ,people
        ,LAG(people, 2, NULL) OVER (ORDER BY visit_date) AS last_2
        ,LAG(people, 1, NULL) OVER (ORDER BY visit_date) AS last_1
        ,LEAD(people, 1, NULL) OVER (ORDER BY visit_date) AS next_1
        ,LEAD(people, 2, NULL) OVER (ORDER BY visit_date) AS next_2
    FROM Stadium
    )
WHERE
    (people >= 100 and next_1 >= 100 and next_2 >= 100) -- first row of a window
    OR (people >= 100 and last_1 >= 100 and last_2 >= 100) -- last row of a window
    OR (people >= 100 and last_1 >= 100 and next_1 >= 100) -- middle row of a window
ORDER BY 1
