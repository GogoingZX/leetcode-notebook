/*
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
    Write a solution to find all dates' id with higher temperatures compared to its previous dates (yesterday).
    Return the result table in any order.

- Idea:
    Solution 1: join the table to itself so that each row meets the row of the previous calendar day, then compare the two temperatures.
    Solution 2: read the previous row's temperature with LAG.
    LAG returns the previous row, not the previous calendar day, so solution 2 is correct only when no date is missing.
*/

-- Solution 1: self join on "yesterday + 1 day = today"
SELECT distinct
    today.id
FROM Weather AS today
JOIN Weather AS yesterday
    ON today.recordDate = (yesterday.recordDate + interval '1' day)
WHERE
    today.temperature > yesterday.temperature


-- Solution 2: LAG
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
