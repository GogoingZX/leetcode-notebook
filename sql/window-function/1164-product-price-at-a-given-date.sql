/*
- Title: Product Price at a Given Date
- Link: https://leetcode.com/problems/product-price-at-a-given-date/
- Difficulty: Medium

- Schema:
    Table: Products
    +---------------+---------+
    | Column Name   | Type    |
    +---------------+---------+
    | product_id    | int     |
    | new_price     | int     |
    | change_date   | date    |
    +---------------+---------+
    (product_id, change_date) is the primary key (combination of columns with unique values) of this table.
    Each row of this table indicates that the price of some product was changed to a new price at some date.

- Question:
    Write a solution to find the prices of all products on 2019-08-16.
    Assume the price of all products before any change is 10.
    Return the result table in any order.

- Example 1:
    Input:
        Products table:
        +------------+-----------+-------------+
        | product_id | new_price | change_date |
        +------------+-----------+-------------+
        | 1          | 20        | 2019-08-14  |
        | 2          | 50        | 2019-08-14  |
        | 1          | 30        | 2019-08-15  |
        | 1          | 35        | 2019-08-16  |
        | 2          | 65        | 2019-08-17  |
        | 3          | 20        | 2019-08-18  |
        +------------+-----------+-------------+
    Output:
        +------------+-------+
        | product_id | price |
        +------------+-------+
        | 2          | 50    |
        | 1          | 35    |
        | 3          | 10    |
        +------------+-------+
*/


/*
====================================================================================================
Solution 1: One read, rank only the changes up to the date
====================================================================================================
Idea:
    The price on a date is the price of the latest change on or before that date.
    Keep every row, so that a product whose first change comes later still appears in the result.
    Split each product's rows into "on or before the date" and "after the date" by adding that test to PARTITION BY,
    and rank the rows of each part from newest to oldest.
    The CASE keeps the rank only for the rows on or before the date, so rn = 1 marks the latest valid change.
    Then group by product: MAX(...) FILTER (WHERE rn = 1) picks that one price, and it is NULL when the product has no valid change.
    COALESCE turns that NULL into the default price 10.
Resource cost:
    Table reads: Products is read 1 time.
    Sort or group: 1 sort by product, date test, and change_date for ROW_NUMBER, and 1 grouping by product_id.
Optimization:
    Room: no.
        One read gives both the list of all products and the latest valid price, so no join is needed.
*/

SELECT
    product_id
    ,COALESCE(MAX(new_price) FILTER (WHERE rn = 1), 10) AS price
FROM (
    SELECT
        product_id
        ,new_price
        ,(CASE
            WHEN change_date <= DATE '2019-08-16'
            THEN ROW_NUMBER() OVER (PARTITION BY product_id, (change_date <= DATE '2019-08-16') ORDER BY change_date DESC)
            ELSE NULL
            END) AS rn -- 1 for the latest change on or before the date, NULL for a change after the date
    FROM Products
    ) AS t
GROUP BY product_id


/*
====================================================================================================
Solution 2 (mine): List of all products, joined to the latest valid price
====================================================================================================
Idea:
    The price on a date is the price of the latest change on or before that date.
    Keep the changes up to the date, rank them per product from newest to oldest with ROW_NUMBER, and take rank 1.
    A product whose first change is after the date has no such row, so start from the full product list,
    LEFT JOIN the latest prices, and fill the missing ones with the default 10.
Resource cost:
    Table reads: Products is read 2 times, once for the list of all products and once for the latest prices.
    Sort or group: 1 deduplication of product_id for the product list, and 1 sort by product_id and change_date for ROW_NUMBER.
    Join: each product matches at most 1 latest price, so the join produces one row per product.
Optimization:
    Room: yes.
    Cause: the list of all products and the latest prices come from the same table, but they are built by two separate reads and then joined.
    Fix: rank inside one read and collapse with GROUP BY; see Solution 1.
    Gain: one fewer table read and no join.
Review:
    Approach: sound. Splitting the task into "all products" and "latest valid price" is easy to follow; it costs a second read, see Solution 1.
    Implementation: correct. change_date is selected in the inner query but never used outside it.
    Style: clear; the CTE names dim and latest_price_info say what each part holds.
Dialect note:
    PostgreSQL before version 16 rejects a subquery in FROM that has no alias.
    Before:
            change_date <= date('2019-08-16')
        )
    WHERE
    After:
            change_date <= date('2019-08-16')
        ) AS t
    WHERE
*/

WITH dim AS (
    -- every product, including those not changed yet on the given date
    SELECT distinct
        product_id
    FROM Products
)

,latest_price_info AS (
    SELECT
        product_id
        ,new_price
    FROM (
        SELECT
            product_id
            ,new_price
            ,change_date
            ,row_number() OVER (PARTITION BY product_id ORDER BY change_date DESC) AS rn
        FROM Products
        WHERE
            change_date <= date('2019-08-16')
        )
    WHERE
        rn = 1 -- the latest change on or before the date
)

SELECT
    a.product_id
    ,COALESCE(b.new_price, 10) AS price
FROM dim AS a
LEFT JOIN latest_price_info AS b
    ON a.product_id = b.product_id
