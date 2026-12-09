/*
- Title: Customers Who Never Order
- Link: https://leetcode.com/problems/customers-who-never-order/
- Difficulty: Easy

- Schema:
    Table I: Customers
    +-------------+---------+
    | Column Name | Type    |
    +-------------+---------+
    | id          | int     |
    | name        | varchar |
    +-------------+---------+
    id is the primary key column for this table.
    Each row of this table indicates the ID and name of a customer.

    Table II: Orders
    +-------------+------+
    | Column Name | Type |
    +-------------+------+
    | id          | int  |
    | customerId  | int  |
    +-------------+------+
    id is the primary key column for this table.
    customerId is a foreign key of the ID from the Customers table.
    Each row of this table indicates the ID of an order and the ID of the customer who ordered it.

- Question:
    Write an SQL query to report all customers who never order anything.

- Example 1:
    Input:
        Customers table:
        +----+-------+
        | id | name  |
        +----+-------+
        | 1  | Joe   |
        | 2  | Henry |
        | 3  | Sam   |
        | 4  | Max   |
        +----+-------+
        Orders table:
        +----+------------+
        | id | customerId |
        +----+------------+
        | 1  | 3          |
        | 2  | 1          |
        +----+------------+
    Output:
        +-----------+
        | Customers |
        +-----------+
        | Henry     |
        | Max       |
        +-----------+
*/


/*
====================================================================================================
Solution 1: NOT EXISTS
====================================================================================================
Idea:
    The question is a yes-or-no test per customer: does at least one order exist for this customer?
    NOT EXISTS states exactly that test, and keeps the customers for whom the answer is no.
Resource cost:
    Table reads: Customers is read 1 time, and Orders is read 1 time.
    Join: the test needs only to know whether a match exists, so a customer never becomes more than 1 row,
        however many orders that customer has.
Optimization:
    Room: no.
        Both tables must be read once, and no row is produced that is thrown away later.
*/

SELECT
    a.name AS Customers
FROM Customers AS a
WHERE
    NOT EXISTS (
        SELECT 1
        FROM Orders AS b
        WHERE b.customerId = a.id
    )


/*
====================================================================================================
Solution 2 (mine): LEFT JOIN and keep the rows without a match
====================================================================================================
Idea:
    A LEFT JOIN keeps every customer.
    A customer without any order gets NULL in the Orders columns, so filtering on NULL keeps only those customers.
Resource cost:
    Table reads: Customers is read 1 time, and Orders is read 1 time.
    Join: a customer with k orders becomes k rows, so the join produces one row per order plus one row per customer without orders.
Optimization:
    Room: yes.
    Cause: the join builds one row for every order, and the WHERE clause then throws all of those rows away.
        Only the rows without a match are wanted.
    Fix: test for existence instead of joining; see Solution 1.
    Gain: fewer rows are carried through the query, which saves the most when customers have many orders.
Review:
    Approach: sound. LEFT JOIN with IS NULL is a classic way to find rows without a match; NOT EXISTS states the same intent directly, see Solution 1.
    Implementation: correct.
    Style: "is NULL" mixes two cases; write IS NULL.
*/

SELECT
    a.name AS Customers
FROM Customers AS a
LEFT JOIN Orders AS b
    ON a.id = b.customerId
WHERE
    b.customerId is NULL -- no matching order
