/*
- Title: Rising Temperature
- Link: https://leetcode.com/problems/rising-temperature/
- Difficulty: Easy

- Schema:
    Table: Weather
    +---------------+---------+
    | Column Name   | Type    |
    +---------------+---------+
    | id            | int     |
    | recordDate    | date    |
    | temperature   | int     |
    +---------------+---------+
    id is the column with unique values for this table.
    There are no different rows with the same recordDate.
    This table contains information about the temperature on a certain day.

- Question:
    Write a solution to find all dates' id with higher temperatures compared to its previous calendar dates (yesterday).
    Return the result table in any order.

- Example 1:
    Input:
        Weather table:
        +----+------------+-------------+
        | id | recordDate | temperature |
        +----+------------+-------------+
        | 1  | 2015-01-01 | 10          |
        | 2  | 2015-01-02 | 25          |
        | 3  | 2015-01-03 | 20          |
        | 4  | 2015-01-04 | 30          |
        +----+------------+-------------+
    Output:
        +----+
        | id |
        +----+
        | 2  |
        | 4  |
        +----+
    Explanation:
        In 2015-01-02, the temperature was higher than the previous day (10 -> 25).
        In 2015-01-04, the temperature was higher than the previous day (20 -> 30).
*/


/*
====================================================================================================
Solution 1 (mine): Self join on the previous calendar day
====================================================================================================
Idea:
    Join the table to itself so that each row (today) meets the row of the calendar day before it (yesterday).
    Then keep the pairs where today's temperature is higher.
    A day whose previous calendar day is missing finds no partner and drops out of the inner join, which is what the problem wants.
Resource cost:
    Table reads: Weather is read 2 times, once as today and once as yesterday.
    Join: each today row matches at most 1 yesterday row, because recordDate is unique, so the join produces at most n rows.
    Sort or group: DISTINCT adds one deduplication step over the result.
Optimization:
    Room: yes.
    Cause: the DISTINCT is not needed.
        Each today row matches at most one yesterday row, and id is unique, so the result cannot contain a repeated id.
    Fix: remove DISTINCT.
    Gain: one fewer deduplication step, so less memory and less time on a large table.
Review:
    Approach: sound. A self join on the previous calendar day handles missing dates by itself.
    Implementation: correct. The DISTINCT is redundant; see Optimization.
    Style: today and yesterday are good aliases, because the join condition reads like the problem statement.
*/

SELECT distinct
    today.id
FROM Weather AS today
JOIN Weather AS yesterday
    ON today.recordDate = (yesterday.recordDate + interval '1' day)
WHERE
    today.temperature > yesterday.temperature


/*
====================================================================================================
Solution 2: LAG with a date check
====================================================================================================
Idea:
    Sort the rows by date and read the previous row's date and temperature with LAG.
    The previous row is not always the previous calendar day, so also require that the previous date is exactly one day earlier.
    This keeps the single table read of Solution 3 and removes its mistake.
Resource cost:
    Table reads: Weather is read 1 time.
    Sort or group: 1 sort of the whole table by recordDate, shared by both LAG calls because they use the same window.
Optimization:
    Room: no.
        The query reads the table once and sorts it once, and no step produces rows that are thrown away later.
        Compared with Solution 1, it trades the second table read and the join for one sort, so neither is always cheaper.
*/

SELECT
    id
FROM (
    SELECT
        id
        ,recordDate
        ,temperature
        ,LAG(recordDate, 1, NULL) OVER (ORDER BY recordDate) AS recordDate_prev
        ,LAG(temperature, 1, NULL) OVER (ORDER BY recordDate) AS temperature_prev
    FROM Weather
    ) AS t
WHERE
    recordDate = (recordDate_prev + interval '1' day) -- the previous row must be the previous calendar day
    AND temperature > temperature_prev


/*
====================================================================================================
Solution 3 (mine): LAG without a date check
====================================================================================================
Idea:
    Sort the rows by date and read the previous row's temperature with LAG, then keep the rows that are warmer.
Resource cost:
    Table reads: Weather is read 1 time.
    Sort or group: 1 sort of the whole table by recordDate for the window, and DISTINCT adds one deduplication step.
Optimization:
    Room: yes.
    Cause: the DISTINCT is not needed, because the subquery returns each row once and id is unique.
    Fix: remove DISTINCT.
    Gain: one fewer deduplication step.
Review:
    Approach: sound. One read and one sort replace the self join.
    Implementation: wrong when a date is missing (confirmed by running).
        Error 1: LAG returns the previous row, not the previous calendar day, and the query never checks how far apart the two dates are.
            Evidence: rows 2015-01-01 (10) and 2015-01-03 (20) return the id of 2015-01-03, although its previous calendar day 2015-01-02 has no record.
            Fix: read the previous row's date as well, and require that it is exactly one day earlier.
        Corrected lines (run on the example and on the two rows above):
            Before:
                        ,LAG(temperature, 1, NULL) OVER (ORDER BY recordDate) AS temperature_ytd
                    FROM Weather
                    )
                WHERE
                    temperature > temperature_ytd
            After:
                        ,LAG(temperature, 1, NULL) OVER (ORDER BY recordDate) AS temperature_ytd
                        ,LAG(recordDate, 1, NULL) OVER (ORDER BY recordDate) AS recordDate_ytd
                    FROM Weather
                    )
                WHERE
                    temperature > temperature_ytd
                    AND recordDate = recordDate_ytd + interval '1' day
    Style: ytd usually means "year to date"; temperature_prev says what the column holds.
Dialect note:
    PostgreSQL before version 16 rejects a subquery in FROM that has no alias.
    Before:
        FROM Weather
        )
    WHERE
    After:
        FROM Weather
        ) AS t
    WHERE
*/

-- It works ONLY IF the date is continuous
SELECT distinct
    id
FROM (
    SELECT
        id
        ,recordDate
        ,temperature
        ,LAG(temperature, 1, NULL) OVER (ORDER BY recordDate) AS temperature_ytd
    FROM Weather
    )
WHERE
    temperature > temperature_ytd
