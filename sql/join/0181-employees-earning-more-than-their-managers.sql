/*
- Title: Employees Earning More Than Their Managers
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

- Example 1:
    Input:
        Employee table:
        +----+-------+--------+-----------+
        | id | name  | salary | managerId |
        +----+-------+--------+-----------+
        | 1  | Joe   | 70000  | 3         |
        | 2  | Henry | 80000  | 4         |
        | 3  | Sam   | 60000  | Null      |
        | 4  | Max   | 90000  | Null      |
        +----+-------+--------+-----------+
    Output:
        +----------+
        | Employee |
        +----------+
        | Joe      |
        +----------+
    Explanation: Joe is the only employee who earns more than his manager.
*/


/*
====================================================================================================
Solution 1 (mine): Self join from employee to manager
====================================================================================================
Idea:
    The employee and the manager are rows of the same table, so join the table to itself:
    a is the employee and b is the manager of a.
    The salary comparison is part of the join condition, so only the pairs that qualify are produced.
    An employee without a manager has a NULL managerId, matches nothing, and drops out of the inner join.
Resource cost:
    Table reads: Employee is read 2 times, once as the employee and once as the manager.
    Join: each employee matches at most 1 manager, because id is the primary key, so the join produces at most n rows.
Optimization:
    Room: no.
        Comparing two rows of the same table needs both rows, so two reads and one join are the least this problem needs.
Review:
    Approach: optimal.
    Implementation: correct.
        The salary test works in ON, but it is a filter and not a matching rule.
        In WHERE, the query separates "who is whose manager" (ON) from "which pairs to keep" (WHERE).
    Style: the aliases a and b say nothing; employee and manager would document the join.
        The keyword "and" is lowercase while the other keywords are uppercase.
*/

SELECT
    a.name AS Employee
FROM Employee AS a
JOIN Employee AS b
    ON a.managerId = b.id
    and a.salary > b.salary
