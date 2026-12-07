/*
- Link: https://leetcode.com/problems/the-latest-login-in-2020/
- Difficulty: Easy

- Schema:
    Table: Logins
    +----------------+----------+
    | Column Name    | Type     |
    +----------------+----------+
    | user_id        | int      |
    | time_stamp     | datetime |
    +----------------+----------+
    (user_id, time_stamp) is the primary key for this table.
    Each row contains information about the login time for the user with ID user_id.

- Question:
    Write an SQL query to report the latest login for all users in the year 2020. Do not include the users who did not login in 2020.

- Idea:
    Keep only the logins of 2020 first, then take the latest time_stamp of each user.
    A user with no login in 2020 has no row left after the filter, so that user drops out of the result automatically.
*/

SELECT
    user_id
    ,MAX(time_stamp) AS last_stamp
FROM Logins
WHERE
    date_format(time_stamp, '%Y') = 2020 -- MySQL syntax
GROUP BY 1
