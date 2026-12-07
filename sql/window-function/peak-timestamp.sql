/*
- Source: not from LeetCode

- Schema:
    table: livestream

    | user_id |   start_timestamp   |    end_timestamp    |
    | ------- | ------------------- | ------------------- |
    | 1000001 | 2023-01-01 11:22:31 | 2023-01-01 14:05:15 |
    | ------- | ------------------- | ------------------- |
    | 1000035 | 2023-01-01 14:05:13 | 2023-01-01 17:41:05 |
    |   ...   |          ...        |         ...         |

- Question:
    Find the peak timestamp and the number of livestreamings

- Idea:
    Turn each livestream into two events: +1 at its start and -1 at its end.
    Sort all events by time and take the running sum of the tags.
    The running sum at any event is the number of livestreams that are on at that moment, so the largest running sum is the peak.
*/

WITH temp_tab AS (
    -- a livestream starts: one more is on
    SELECT
        user_id
        ,start_timestamp AS timestamp
        ,1 AS tag
    FROM livestream

    UNION ALL
    -- a livestream ends: one fewer is on
    SELECT
        user_id
        ,end_timestamp AS timestamp
        ,-1 AS tag
    FROM livestream

    ORDER BY 2
)

SELECT
    timestamp
    ,SUM(tag) OVER (ORDER BY timestamp) AS total_cnt -- running sum = livestreams on at this timestamp
FROM temp_tab
ORDER BY 2 DESC -- the first row is the peak
