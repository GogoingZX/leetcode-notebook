/*
- Link: https://leetcode.com/problems/employees-earning-more-than-their-managers/
- Difficulty: Easy

- Schema:
    Table: Employee
    +-------------+---------+
    | Column Name | Type    |
    +-------------+---------+
    | id          | int     |
    | name        | varchar |
    | salary      | int     |
    | managerId   | int     |
    +-------------+---------+
    id is the primary key column for this table.
    Each row of this table indicates the ID of an employee, their name, salary, and the ID of their manager.

- Question:
    Write an SQL query to find the employees who earn more than their managers.

- Idea:
    The employee and the manager are rows of the same table, so join the table to itself:
    a is the employee and b is the manager of a.
    An employee without a manager has no match and drops out of the inner join.
*/

SELECT
    a.name AS Employee
FROM Employee AS a
JOIN Employee AS b
    ON a.managerId = b.id
    and a.salary > b.salary
