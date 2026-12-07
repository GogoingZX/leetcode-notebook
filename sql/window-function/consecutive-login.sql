/*
- Source: not from LeetCode

- Question:
    Find the users who have logged in for at least 3 consecutive days

- Table Example: login_tab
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

- Idea:
    Number each user's login dates with ROW_NUMBER.
    Inside a run of consecutive days the date and the row number both grow by 1, so "login_date - rn days" (refer_date) stays the same.
    A gap in the dates changes refer_date, so each run of consecutive days gets its own refer_date.
    Group by refer_date and count the rows: the count is the length of the run.
    Example: dates 01-01, 01-02, 01-04 with rn 1, 2, 3 give refer_date 12-31, 12-31, 01-01, which is one run of 2 days and one run of 1 day.
    This requires at most one row per user per day.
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
