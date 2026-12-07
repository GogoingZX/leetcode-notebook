/*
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

- Idea:
    A LEFT JOIN keeps every customer.
    A customer without any order gets NULL in the Orders columns, so filtering on NULL keeps only those customers.
*/

SELECT
    a.name AS Customers
FROM Customers AS a
LEFT JOIN Orders AS b
    ON a.id = b.customerId
WHERE
    b.customerId is NULL -- no matching order
