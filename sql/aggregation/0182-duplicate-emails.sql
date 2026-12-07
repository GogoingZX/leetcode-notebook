/*
- Link: https://leetcode.com/problems/duplicate-emails/
- Difficulty: Easy

- Schema:
    Table: Person
    +-------------+---------+
    | Column Name | Type    |
    +-------------+---------+
    | id          | int     |
    | email       | varchar |
    +-------------+---------+
    id is the primary key column for this table.
    Each row of this table contains an email. The emails will not contain uppercase letters.

- Question:
    Write an SQL query to report all the duplicate emails.

- Idea:
    Count the rows of each email with GROUP BY, and keep the emails that have two or more rows.
    The same filter can be written without a subquery as HAVING COUNT(id) >= 2.
*/

SELECT distinct
    email AS 'Email'
FROM (
    SELECT
        email
        ,COUNT(distinct id) AS id_cnt
    FROM Person
    GROUP BY 1
) AS a
WHERE
    a.id_cnt >= 2
