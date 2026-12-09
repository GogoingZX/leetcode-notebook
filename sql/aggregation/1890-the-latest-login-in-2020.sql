/*
- Title: The Latest Login in 2020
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

- Example 1:
    Input:
        Logins table:
        +---------+---------------------+
        | user_id | time_stamp          |
        +---------+---------------------+
        | 6       | 2020-06-30 15:06:07 |
        | 6       | 2021-04-21 14:06:06 |
        | 6       | 2019-03-07 00:18:15 |
        | 8       | 2020-02-01 05:10:53 |
        | 8       | 2020-12-30 00:46:50 |
        | 2       | 2020-01-16 02:49:50 |
        | 2       | 2019-08-25 07:59:08 |
        | 14      | 2019-07-14 09:00:00 |
        | 14      | 2021-01-06 11:59:59 |
        +---------+---------------------+
    Output:
        +---------+---------------------+
        | user_id | last_stamp          |
        +---------+---------------------+
        | 6       | 2020-06-30 15:06:07 |
        | 8       | 2020-12-30 00:46:50 |
        | 2       | 2020-01-16 02:49:50 |
        +---------+---------------------+
    Explanation:
        User 6 logged into their account 3 times but only once in 2020, so we include this login in the result table.
        User 8 logged into their account 2 times in 2020, once in February and once in December. We include only the latest one (December) in the result table.
        User 2 logged into their account 2 times but only once in 2020, so we include this login in the result table.
        User 14 did not login in 2020, so we do not include them in the result table.
*/


/*
====================================================================================================
Solution 1: Filter the year with a range on the raw column
====================================================================================================
Idea:
    Keep only the logins of 2020 first, then take the latest time_stamp of each user.
    The year 2020 is the half-open range from 2020-01-01 00:00:00 up to, but not including, 2021-01-01 00:00:00.
    A user with no login in 2020 has no row left after the filter, so that user drops out of the result automatically.
Resource cost:
    Table reads: Logins is read 1 time.
    Sort or group: 1 grouping by user_id, over the rows of 2020 only.
    Filter: the condition compares the stored column with two constants, so no value is computed per row,
        and an index or a partition on time_stamp can be used to skip the other years.
Optimization:
    Room: no.
        The filter runs before the grouping and uses the raw column.
*/

SELECT
    user_id
    ,MAX(time_stamp) AS last_stamp
FROM Logins
WHERE
    time_stamp >= '2020-01-01'
    AND time_stamp < '2021-01-01'
GROUP BY user_id


/*
====================================================================================================
Solution 2 (mine): Filter the year by formatting each timestamp
====================================================================================================
Idea:
    Keep only the logins of 2020 first, then take the latest time_stamp of each user.
    The year is taken out of each time_stamp as text and compared with 2020.
Resource cost:
    Table reads: Logins is read 1 time.
    Sort or group: 1 grouping by user_id, over the rows of 2020 only.
    Filter: date_format runs once for every row of the table, and its text result is then converted for the comparison with the number 2020.
Optimization:
    Room: yes.
    Cause: the filter wraps the column in a function.
        The database must compute the function for every row before it can test the row,
        so an index or a partition on time_stamp cannot be used to skip the other years.
    Fix: compare the raw column with a date range; see Solution 1.
    Gain: no per-row function call and no text conversion, and the other years can be skipped when an index or a partition exists.
Review:
    Approach: sound. Filtering before aggregating is the right order.
    Implementation: correct in MySQL.
        The filter compares text with the number 2020 and relies on an implicit conversion; compare values of the same type.
    Style: GROUP BY 1 is harder to read than GROUP BY user_id.
Dialect note:
    date_format and the '%Y' pattern are MySQL syntax, and PostgreSQL has no date_format function.
    The closest PostgreSQL form keeps the same logic, but Solution 1 is the better filter.
    Before:
        date_format(time_stamp, '%Y') = 2020
    After:
        EXTRACT(YEAR FROM time_stamp) = 2020
*/

SELECT
    user_id
    ,MAX(time_stamp) AS last_stamp
FROM Logins
WHERE
    date_format(time_stamp, '%Y') = 2020 -- MySQL syntax
GROUP BY 1
