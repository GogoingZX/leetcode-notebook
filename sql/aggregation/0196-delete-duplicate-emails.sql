/*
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

- Idea:
    Find the smallest id of each email with GROUP BY, then delete every row whose id is not in that list.
    MySQL does not allow a DELETE to read the same table directly in a subquery,
    so the GROUP BY result is wrapped in a derived table (t).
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
