/*
- Title: Consecutive Login
- Source: not from LeetCode

- Schema:
    Table Example: login_tab
    + ------- + --------- + ---------- +
    | user_id | user_name | login_date |
    + ------- + --------- + ---------- +
    |  10001  |    Tom    | 2022-01-01 |
    + ------- + --------- + ---------- +
    |  10001  |    Tom    | 2022-01-02 |
    + ------- + --------- + ---------- +
    |  10002  |   Jerry   | 2022-01-04 |
    + ------- + --------- + ---------- +
    |   ...   |    ...    |    ....    |
    + ------- + --------- + ---------- +

- Question:
    Find the users who have logged in for at least 3 consecutive days
*/


/*
====================================================================================================
Solution 1 (mine): Group consecutive days by "date minus row number"
====================================================================================================
Idea:
    Number each user's login dates with ROW_NUMBER.
    Inside a run of consecutive days the date and the row number both grow by 1, so "login_date - rn days" (refer_date) stays the same.
    A gap in the dates changes refer_date, so each run of consecutive days gets its own refer_date.
    Group by refer_date and count the rows: the count is the length of the run.
    Example: dates 01-01, 01-02, 01-04 with rn 1, 2, 3 give refer_date 12-31, 12-31, 01-01, which is one run of 2 days and one run of 1 day.
    This requires at most one row per user per day.
    The required length is one number in the WHERE clause, so the query works for any run length.
Resource cost:
    Table reads: login_tab is read 1 time.
    Sort or group: 1 sort by user_id and login_date for ROW_NUMBER, 1 grouping by user and refer_date,
        and 1 deduplication of the result for DISTINCT.
Optimization:
    Room: no.
        One read and one sort number the dates, and one grouping measures the runs.
        The DISTINCT is needed, because a user with two long runs would otherwise appear twice.
Review:
    Approach: optimal. "Date minus row number" is the general technique for runs of any length.
    Implementation: correct when a user has at most one row per day; with repeated days, deduplicate (user_id, login_date) first.
        consecutive_login_start_date is computed but never used.
    Style: clear.
Dialect note:
    PostgreSQL before version 16 rejects a subquery in FROM that has no alias. This query has two of them.
    Before:
            FROM login_tab
            )
    )
    After:
            FROM login_tab
            ) AS t
    )
    Before:
        GROUP BY 1, 2, 3
        )
    WHERE
    After:
        GROUP BY 1, 2, 3
        ) AS runs
    WHERE
*/

WITH login_info AS (
    SELECT
        user_id
        ,user_name
        ,login_date
        ,login_date - interval '1' day * rn AS refer_date -- NOTE: https://stackoverflow.com/questions/15160207/how-to-add-a-variable-number-of-hours-to-a-date-in-postgresql
    FROM (
        SELECT
            user_id
            ,user_name
            ,login_date
            ,row_number() OVER (partition by user_id order by login_date) AS rn
        FROM login_tab
        )
)

SELECT distinct
    user_id
    ,user_name
FROM (
    -- one row per run of consecutive days
    SELECT
        user_id
        ,user_name
        ,refer_date + interval '1' day AS consecutive_login_start_date
        ,COUNT(refer_date) AS consecutive_login_days
    FROM login_info
    GROUP BY 1, 2, 3
    )
WHERE
    consecutive_login_days >= 3


/*
====================================================================================================
Solution 2: Compare each login with the login two rows earlier
====================================================================================================
Idea:
    Sort each user's logins by date and read the date two rows earlier with LAG.
    If that date is exactly 2 days before the current date, the three rows are three consecutive days,
    because the row in between must be the day in between.
    This also requires at most one row per user per day.
    It is a different approach from Solution 1 and it has no grouping step, but the run length 3 is built into the query:
    a run length of N needs LAG(login_date, N - 1) and N - 1 days.
Resource cost:
    Table reads: login_tab is read 1 time.
    Sort or group: 1 sort by user_id and login_date for LAG, and 1 deduplication of the result for DISTINCT.
Optimization:
    Room: no.
        One read and one sort give every row the date two rows earlier.
        The DISTINCT is needed, because a run of four days has two rows that pass the test.
*/

SELECT distinct
    user_id
    ,user_name
FROM (
    SELECT
        user_id
        ,user_name
        ,login_date
        ,LAG(login_date, 2) OVER (PARTITION BY user_id ORDER BY login_date) AS login_date_2_rows_back
    FROM login_tab
    ) AS t
WHERE
    login_date = login_date_2_rows_back + interval '2' day
