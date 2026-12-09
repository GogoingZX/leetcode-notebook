/*
- Title: Game Play Analysis IV
- Link: https://leetcode.com/problems/game-play-analysis-iv/
- Difficulty: Medium

- Schema:
    Table: Activity
    +--------------+---------+
    | Column Name  | Type    |
    +--------------+---------+
    | player_id    | int     |
    | device_id    | int     |
    | event_date   | date    |
    | games_played | int     |
    +--------------+---------+
    (player_id, event_date) is the primary key (combination of columns with unique values) of this table.
    This table shows the activity of players of some games.
    Each row is a record of a player who logged in and played a number of games (possibly 0) before logging out on someday using some device.

- Question:
    Write a solution to report the fraction of players that logged in again on the day after the day they first logged in,
    rounded to 2 decimal places.
    In other words, you need to count the number of players that logged in for at least two consecutive days starting from their first login date,
    then divide that number by the total number of players.

- Example 1:
    Input:
        Activity table:
        +-----------+-----------+------------+--------------+
        | player_id | device_id | event_date | games_played |
        +-----------+-----------+------------+--------------+
        | 1         | 2         | 2016-03-01 | 5            |
        | 1         | 2         | 2016-03-02 | 6            |
        | 2         | 3         | 2017-06-25 | 1            |
        | 3         | 1         | 2016-03-02 | 0            |
        | 3         | 4         | 2018-07-03 | 5            |
        +-----------+-----------+------------+--------------+
    Output:
        +-----------+
        | fraction  |
        +-----------+
        | 0.33      |
        +-----------+
    Explanation:
        Only the player with id 1 logged back in after the first day he had logged in so the answer is 1/3 = 0.33
*/


/*
====================================================================================================
Solution 1: Attach each player's first date to every row
====================================================================================================
Idea:
    Only two dates matter for a player: the first login date and the day after it.
    MIN(event_date) OVER (PARTITION BY player_id) writes the first login date onto every row of the player.
    A player qualifies when one of the player's rows has event_date equal to the first date plus one day.
    At most one row per player can match, because (player_id, event_date) is unique, so counting the matching rows counts the players.
    The CAST to decimal prevents integer division, which would turn 1 / 3 into 0.
Resource cost:
    Table reads: Activity is read 1 time.
    Sort or group: 1 partitioning by player_id for the window, and 1 deduplication of player_id for the total number of players.
Optimization:
    Room: no.
        The table is read once, and each player's rows are brought together once.
*/

SELECT
    ROUND(CAST(SUM(CASE WHEN event_date = first_date + interval '1' day THEN 1 ELSE 0 END) AS decimal) / COUNT(distinct player_id), 2) AS fraction
FROM (
    SELECT
        player_id
        ,event_date
        ,MIN(event_date) OVER (PARTITION BY player_id) AS first_date
    FROM Activity
    ) AS t


/*
====================================================================================================
Solution 2 (mine): Find every run of consecutive days, then check the first login
====================================================================================================
Idea:
    This reuses the consecutive-login technique (see consecutive-login.sql).
    Number each player's dates with ROW_NUMBER.
    Inside a run of consecutive days the date and the row number both grow by 1, so "event_date - rn days" is the same for the whole run.
    Grouping by that value gives one row per run, with the run's start date and its length.
    A player counts when the first login date (rn = 1) is the start of a run of at least 2 days.
Resource cost:
    Table reads: Activity is read 2 times, once to build the runs and once for the main query.
    Sort or group: 2 sorts by player_id and event_date (one ROW_NUMBER in each read), 1 grouping by player and run start,
        and 2 deduplications of player_id for the two COUNT(distinct ...).
    Join: every Activity row is joined to the runs of its player, which produces n rows.
Optimization:
    Room: yes.
    Cause: the query finds every run of every length for every player, but the question only asks about the day after the first login.
        That extra generality costs a second table read, a second sort, a grouping, and a join.
    Fix: compare each row with the player's first date directly; see Solution 1.
    Gain: one fewer table read, one fewer sort, no grouping by run, and no join.
Review:
    Approach: not optimal. It solves the general problem "find all runs", where the question needs only "first date plus one day"; see Solution 1.
    Implementation: correct. The ROW_NUMBER subquery is written twice; one CTE used in both places would remove the repetition.
    Style: the long SELECT line is hard to read; break the CASE expression over several lines.
Dialect note:
    PostgreSQL before version 16 rejects a subquery in FROM that has no alias.
    Before:
        FROM Activity
        )
    GROUP BY 1, 2
    After:
        FROM Activity
        ) AS t
    GROUP BY 1, 2
*/

WITH consecutive_login_info AS (
    SELECT
        player_id
        ,event_date - interval '1' day * rn + interval '1' day AS start_date -- the first date of the run
        ,COUNT(player_id) AS consecutive_login_days
    FROM (
        SELECT
            player_id
            ,event_date
            ,row_number() OVER (partition by player_id order by event_date) AS rn
        FROM Activity
        )
    GROUP BY 1, 2
    HAVING COUNT(player_id) >= 2
)

SELECT
    -- numerator: players whose first login date starts a run; denominator: all players
    ROUND(CAST(COUNT(distinct CASE WHEN a.rn=1 and b.start_date is NOT NULL THEN a.player_id ELSE NULL END) as decimal) / COUNT(distinct a.player_id), 2) AS fraction
FROM (
    SELECT
        player_id
        ,event_date
        ,row_number() OVER (partition by player_id order by event_date) AS rn
    FROM Activity
    ) AS a
LEFT JOIN consecutive_login_info AS b
    ON a.player_id = b.player_id
    AND a.event_date = b.start_date
