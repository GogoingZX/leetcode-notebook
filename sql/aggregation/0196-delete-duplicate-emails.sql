/*
- Title: Delete Duplicate Emails
- Link: https://leetcode.com/problems/delete-duplicate-emails/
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
    Write an SQL query to delete all the duplicate emails, keeping only one unique email with the smallest id.
    Note that you are supposed to write a DELETE statement and not a SELECT one.

- Example 1:
    Input:
        Person table:
        +----+------------------+
        | id | email            |
        +----+------------------+
        | 1  | john@example.com |
        | 2  | bob@example.com  |
        | 3  | john@example.com |
        +----+------------------+
    Output:
        +----+------------------+
        | id | email            |
        +----+------------------+
        | 1  | john@example.com |
        | 2  | bob@example.com  |
        +----+------------------+
    Explanation: john@example.com is repeated two times. We keep the row with the smallest Id = 1.
*/


/*
====================================================================================================
Solution 1: Delete every id that is not the smallest id of its email
====================================================================================================
Idea:
    The row to keep for each email is the one with the smallest id.
    Collect those ids with GROUP BY, and delete every row whose id is not among them.
Resource cost:
    Table reads: Person is read 2 times, once to build the list of ids to keep and once to find the rows to delete.
    Sort or group: 1 grouping by email.
Optimization:
    Room: no.
        The list of ids to keep needs one grouping, and the delete needs one pass over the table to test each row.
*/

DELETE FROM Person
WHERE
    id NOT IN (
        SELECT MIN(id) FROM Person GROUP BY email
    )


/*
====================================================================================================
Solution 2 (mine): The same idea with an extra derived table
====================================================================================================
Idea:
    Find the smallest id of each email with GROUP BY, then delete every row whose id is not in that list.
    The GROUP BY result is wrapped in a derived table (t).
    MySQL needs that wrapper, because it does not allow a DELETE to read the same table directly in a subquery.
    PostgreSQL has no such limit, so there the wrapper is only extra work.
Resource cost:
    Table reads: Person is read 2 times, once to build the list of ids to keep and once to find the rows to delete.
    Sort or group: 1 grouping by email, and 1 deduplication of the ids for select distinct.
Optimization:
    Room: yes.
    Cause: the DISTINCT and the derived table do nothing in PostgreSQL.
        The grouping returns one id per email and ids are unique, so the list cannot contain a repeated id.
    Fix: select MIN(id) directly in the NOT IN subquery; see Solution 1.
    Gain: one fewer deduplication step and one fewer query level.
Review:
    Approach: sound. Keeping the smallest id per email and deleting the rest is the standard idea.
    Implementation: correct. The redundant steps are listed under Optimization.
    Style: the inner query is lowercase on one line while the outer statement is uppercase over several lines; write both in one form.
*/

DELETE FROM Person
WHERE
    id NOT IN (
        select distinct t.id
        from (
            -- the one row to keep for each email
            select email, min(id) as id from Person group by email
        ) as t
    )
