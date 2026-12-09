/*
- Title: Duplicate Emails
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

- Example 1:
    Input:
        Person table:
        +----+---------+
        | id | email   |
        +----+---------+
        | 1  | a@b.com |
        | 2  | c@d.com |
        | 3  | a@b.com |
        +----+---------+
    Output:
        +---------+
        | Email   |
        +---------+
        | a@b.com |
        +---------+
    Explanation: a@b.com is repeated two times.
*/


/*
====================================================================================================
Solution 1: GROUP BY with HAVING
====================================================================================================
Idea:
    Group the rows by email and keep the groups that have more than one row.
    HAVING filters groups after the aggregation, so no outer query is needed.
Resource cost:
    Table reads: Person is read 1 time.
    Sort or group: 1 grouping by email.
Optimization:
    Room: no.
        One read and one grouping is the least this problem needs, because every row must be seen and counted once.
*/

SELECT
    email AS Email
FROM Person
GROUP BY email
HAVING COUNT(*) > 1


/*
====================================================================================================
Solution 2 (mine): Count per email in a subquery, then filter outside
====================================================================================================
Idea:
    Count the ids of each email in a subquery, then keep the emails whose count is at least 2.
Resource cost:
    Table reads: Person is read 1 time.
    Sort or group: 1 grouping by email, 1 deduplication of ids inside each group for COUNT(distinct id),
        and 1 deduplication of the result for SELECT distinct.
Optimization:
    Room: yes.
    Cause: two deduplication steps do nothing.
        id is the primary key, so the ids inside a group are already different and COUNT(distinct id) equals COUNT(*).
        The subquery returns one row per email, so the outer DISTINCT has nothing to remove.
    Fix: use COUNT(*), remove the outer DISTINCT, and move the filter into HAVING; see Solution 1.
    Gain: two fewer deduplication steps and one fewer query level.
Review:
    Approach: sound. Counting per email is the right idea; HAVING expresses the filter without a second query level, see Solution 1.
    Implementation: correct. The two redundant steps are listed under Optimization.
    Style: keyword case is mixed (SELECT distinct, COUNT(distinct id)); use one case for all keywords.
        GROUP BY 1 is harder to read than GROUP BY email.
Dialect note:
    PostgreSQL does not accept a string in single quotes as a column alias.
    Before:
        email AS 'Email'
    After:
        email AS Email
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
