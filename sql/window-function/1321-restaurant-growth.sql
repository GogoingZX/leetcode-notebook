/*
- Title: Restaurant Growth
- Link: https://leetcode.com/problems/restaurant-growth/
- Difficulty: Medium

- Schema:
    Table: Customer
    +---------------+---------+
    | Column Name   | Type    |
    +---------------+---------+
    | customer_id   | int     |
    | name          | varchar |
    | visited_on    | date    |
    | amount        | int     |
    +---------------+---------+
    In SQL,(customer_id, visited_on) is the primary key for this table.
    This table contains data about customer transactions in a restaurant.
    visited_on is the date on which the customer with ID (customer_id) has visited the restaurant.
    amount is the total paid by a customer.

- Question:
    You are the restaurant owner and you want to analyze a possible expansion (there will be at least one customer every day).
    Compute the moving average of how much the customer paid in a seven days window (i.e., current day + 6 days before).
    average_amount should be rounded to two decimal places.
    Return the result table ordered by visited_on in ascending order.

- Example 1:
    Input:
        Customer table:
        +-------------+--------------+--------------+-------------+
        | customer_id | name         | visited_on   | amount      |
        +-------------+--------------+--------------+-------------+
        | 1           | Jhon         | 2019-01-01   | 100         |
        | 2           | Daniel       | 2019-01-02   | 110         |
        | 3           | Jade         | 2019-01-03   | 120         |
        | 4           | Khaled       | 2019-01-04   | 130         |
        | 5           | Winston      | 2019-01-05   | 110         |
        | 6           | Elvis        | 2019-01-06   | 140         |
        | 7           | Anna         | 2019-01-07   | 150         |
        | 8           | Maria        | 2019-01-08   | 80          |
        | 9           | Jaze         | 2019-01-09   | 110         |
        | 1           | Jhon         | 2019-01-10   | 130         |
        | 3           | Jade         | 2019-01-10   | 150         |
        +-------------+--------------+--------------+-------------+
    Output:
        +--------------+--------------+----------------+
        | visited_on   | amount       | average_amount |
        +--------------+--------------+----------------+
        | 2019-01-07   | 860          | 122.86         |
        | 2019-01-08   | 840          | 120            |
        | 2019-01-09   | 840          | 120            |
        | 2019-01-10   | 1000         | 142.86         |
        +--------------+--------------+----------------+
    Explanation:
        1st moving average from 2019-01-01 to 2019-01-07 has an average_amount of (100 + 110 + 120 + 130 + 110 + 140 + 150)/7 = 122.86
        2nd moving average from 2019-01-02 to 2019-01-08 has an average_amount of (110 + 120 + 130 + 110 + 140 + 150 + 80)/7 = 120
        3rd moving average from 2019-01-03 to 2019-01-09 has an average_amount of (120 + 130 + 110 + 140 + 150 + 80 + 110)/7 = 120
        4th moving average from 2019-01-04 to 2019-01-10 has an average_amount of (130 + 110 + 140 + 150 + 80 + 110 + 130 + 150)/7 = 142.86
*/


/*
====================================================================================================
Solution 1 (mine): Sum per day, then a frame of 7 rows
====================================================================================================
Idea:
    First sum the amounts per day, so that one row is one day.
    Then a window frame of "6 preceding rows + current row" is exactly a seven-day window, because every day has a row.
    The first six days do not have a full window, so OFFSET 6 skips them.
Resource cost:
    Table reads: Customer is read 1 time.
    Sort or group: 1 grouping by visited_on, 1 sort inside the subquery (ORDER BY 1),
        1 sort by visited_on for the window, shared by SUM and AVG because they use the same window, and the final ORDER BY.
Optimization:
    Room: yes.
    Cause: the ORDER BY inside the subquery sorts the daily rows, but the outer query does not rely on that order.
        The window function sorts by visited_on itself, so the inner sort is repeated work.
    Fix: remove the ORDER BY 1 inside the subquery.
    Gain: one fewer sort.
Review:
    Approach: optimal. Aggregating to one row per day first is what makes a frame counted in rows valid.
    Implementation: correct.
        ROUND around SUM does nothing, because a sum of integers has no decimals.
        OFFSET 6 relies on the guarantee that every day has at least one customer.
    Style: the window definition is written twice; a named window (WINDOW w AS (...)) states it once.
Dialect note:
    PostgreSQL before version 16 rejects a subquery in FROM that has no alias.
    Before:
        ORDER BY 1
        )
    ORDER BY 1
    After:
        ORDER BY 1
        ) AS t
    ORDER BY 1
*/

-- https://learnsql.com/blog/sql-window-functions-rows-clause/
SELECT
    visited_on
    ,ROUND(SUM(amount) OVER (ORDER BY visited_on ROWS BETWEEN 6 PRECEDING AND CURRENT ROW), 2) AS amount
    ,ROUND(AVG(amount) OVER (ORDER BY visited_on ROWS BETWEEN 6 PRECEDING AND CURRENT ROW), 2) AS average_amount
FROM (
    -- one row per day
    SELECT
        visited_on
        ,SUM(amount) AS amount
    FROM Customer
    GROUP BY 1
    ORDER BY 1
    )
ORDER BY 1
OFFSET 6 -- skip the six days without a full seven-day window
