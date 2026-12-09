/*
- Title: Peak Timestamp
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
*/


/*
====================================================================================================
Solution 1 (mine): Turn each livestream into a +1 event and a -1 event, then take a running sum
====================================================================================================
Idea:
    Turn each livestream into two events: +1 at its start and -1 at its end.
    Sort all events by time and take the running sum of the tags.
    The running sum at any event is the number of livestreams that are on at that moment, so the largest running sum is the peak.
    Events with the same timestamp are summed together, because the default window frame includes all rows with an equal sort value.
Resource cost:
    Table reads: livestream is read 2 times, once for the start events and once for the end events.
    Sort or group: 1 sort inside the CTE (ORDER BY 2), 1 sort by timestamp for the window,
        and 1 sort of the whole result for the final ORDER BY 2 DESC.
Optimization:
    Room: yes.
    Cause: two steps do more than the question needs.
        The ORDER BY inside the CTE sorts the events, but the window function sorts by timestamp itself, so that sort is repeated work.
        The final ORDER BY sorts and returns every event, although only the first row, the peak, is the answer.
    Fix: remove the ORDER BY 2 inside the CTE, and add LIMIT 1 after the final ORDER BY 2 DESC.
    Gain: one fewer sort, and with LIMIT 1 the database needs to keep only the largest row instead of ordering all of them.
Review:
    Approach: optimal. Turning intervals into +1 and -1 events is the standard technique for "how many at the same time".
    Implementation: correct.
        It returns every event instead of only the peak, and user_id is carried through but never used; see Optimization for the sorts.
    Style: timestamp is also a type name, so event_time is a safer column name; temp_tab says nothing, events does.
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
