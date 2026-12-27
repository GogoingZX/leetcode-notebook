# leetcode-notebook

This repository records my LeetCode solutions and what I learned from each problem.

## Structure

A solution file is in one of two places:

| Path | Content |
| --- | --- |
| `playground/<file>` | A raw solution that waits to be processed. |
| `<language>/<topic>/<number>-<problem-name>.<extension>` | A processed solution. |

The parts of a path follow these rules:

| Part | Rule | Example |
| --- | --- | --- |
| playground | A new solution file goes here first, with the problem link in its header comment. No subfolders. | `playground/3sum.py` |
| language | `python` or `sql`. A language folder has exactly one level of subfolders. | `python` |
| topic | The main technique of the best solution, in lowercase with hyphens. A problem goes into exactly one topic. | `two-pointers` |
| number | The LeetCode problem number, padded to four digits. A problem that is not from LeetCode has no number. | `0881` |
| problem-name | The last part of the problem's LeetCode link. | `boats-to-save-people` |

## Index

The `leetcode-notes` skill rebuilds this section from the files after every run. Do not edit it by hand.

### Python (15)

| No. | Problem | Difficulty | Topic | Solutions | LeetCode |
| --- | --- | --- | --- | --- | --- |
| 0002 | [Add Two Numbers](python/linked-list/0002-add-two-numbers.py) | Medium | linked-list | 1 (0 mine) | [link](https://leetcode.com/problems/add-two-numbers/) |
| 0011 | [Container With Most Water](python/two-pointers/0011-container-with-most-water.py) | Medium | two-pointers | 2 (1 mine) | [link](https://leetcode.com/problems/container-with-most-water/) |
| 0015 | [3Sum](python/two-pointers/0015-3sum.py) | Medium | two-pointers | 2 (1 mine) | [link](https://leetcode.com/problems/3sum/) |
| 0026 | [Remove Duplicates from Sorted Array](python/two-pointers/0026-remove-duplicates-from-sorted-array.py) | Easy | two-pointers | 1 (1 mine) | [link](https://leetcode.com/problems/remove-duplicates-from-sorted-array/) |
| 0055 | [Jump Game](python/greedy/0055-jump-game.py) | Medium | greedy | 1 (1 mine) | [link](https://leetcode.com/problems/jump-game/) |
| 0088 | [Merge Sorted Array](python/two-pointers/0088-merge-sorted-array.py) | Easy | two-pointers | 2 (2 mine) | [link](https://leetcode.com/problems/merge-sorted-array/) |
| 0121 | [Best Time to Buy and Sell Stock](python/greedy/0121-best-time-to-buy-and-sell-stock.py) | Easy | greedy | 2 (1 mine) | [link](https://leetcode.com/problems/best-time-to-buy-and-sell-stock/) |
| 0128 | [Longest Consecutive Sequence](python/hash-table/0128-longest-consecutive-sequence.py) | Medium | hash-table | 3 (1 mine) | [link](https://leetcode.com/problems/longest-consecutive-sequence/) |
| 0134 | [Gas Station](python/greedy/0134-gas-station.py) | Medium | greedy | 2 (1 mine) | [link](https://leetcode.com/problems/gas-station/) |
| 0189 | [Rotate Array](python/array/0189-rotate-array.py) | Medium | array | 3 (1 mine) | [link](https://leetcode.com/problems/rotate-array/) |
| 0242 | [Valid Anagram](python/hash-table/0242-valid-anagram.py) | Easy | hash-table | 2 (1 mine) | [link](https://leetcode.com/problems/valid-anagram/) |
| 0611 | [Valid Triangle Number](python/two-pointers/0611-valid-triangle-number.py) | Medium | two-pointers | 1 (1 mine) | [link](https://leetcode.com/problems/valid-triangle-number/) |
| 0881 | [Boats to Save People](python/two-pointers/0881-boats-to-save-people.py) | Medium | two-pointers | 1 (1 mine) | [link](https://leetcode.com/problems/boats-to-save-people/) |
| 1249 | [Minimum Remove to Make Valid Parentheses](python/stack/1249-minimum-remove-to-make-valid-parentheses.py) | Medium | stack | 1 (1 mine) | [link](https://leetcode.com/problems/minimum-remove-to-make-valid-parentheses/) |
| 1929 | [Concatenation of Array](python/array/1929-concatenation-of-array.py) | Easy | array | 1 (1 mine) | [link](https://leetcode.com/problems/concatenation-of-array/) |

### SQL (14)

| No. | Problem | Difficulty | Topic | Solutions | LeetCode |
| --- | --- | --- | --- | --- | --- |
| 0180 | [Consecutive Numbers](sql/window-function/0180-consecutive-numbers.sql) | Medium | window-function | 1 (1 mine) | [link](https://leetcode.com/problems/consecutive-numbers/) |
| 0181 | [Employees Earning More Than Their Managers](sql/join/0181-employees-earning-more-than-their-managers.sql) | Easy | join | 1 (1 mine) | [link](https://leetcode.com/problems/employees-earning-more-than-their-managers/) |
| 0182 | [Duplicate Emails](sql/aggregation/0182-duplicate-emails.sql) | Easy | aggregation | 2 (1 mine) | [link](https://leetcode.com/problems/duplicate-emails/) |
| 0183 | [Customers Who Never Order](sql/join/0183-customers-who-never-order.sql) | Easy | join | 2 (1 mine) | [link](https://leetcode.com/problems/customers-who-never-order/) |
| 0196 | [Delete Duplicate Emails](sql/aggregation/0196-delete-duplicate-emails.sql) | Easy | aggregation | 2 (1 mine) | [link](https://leetcode.com/problems/delete-duplicate-emails/) |
| 0197 | [Rising Temperature](sql/join/0197-rising-temperature.sql) | Easy | join | 3 (2 mine) | [link](https://leetcode.com/problems/rising-temperature/) |
| 0550 | [Game Play Analysis IV](sql/window-function/0550-game-play-analysis-iv.sql) | Medium | window-function | 2 (1 mine) | [link](https://leetcode.com/problems/game-play-analysis-iv/) |
| 0601 | [Human Traffic of Stadium](sql/window-function/0601-human-traffic-of-stadium.sql) | Hard | window-function | 2 (1 mine) | [link](https://leetcode.com/problems/human-traffic-of-stadium/) |
| 0626 | [Exchange Seats](sql/window-function/0626-exchange-seats.sql) | Medium | window-function | 3 (2 mine) | [link](https://leetcode.com/problems/exchange-seats/) |
| 1164 | [Product Price at a Given Date](sql/window-function/1164-product-price-at-a-given-date.sql) | Medium | window-function | 2 (1 mine) | [link](https://leetcode.com/problems/product-price-at-a-given-date/) |
| 1321 | [Restaurant Growth](sql/window-function/1321-restaurant-growth.sql) | Medium | window-function | 1 (1 mine) | [link](https://leetcode.com/problems/restaurant-growth/) |
| 1890 | [The Latest Login in 2020](sql/aggregation/1890-the-latest-login-in-2020.sql) | Easy | aggregation | 2 (1 mine) | [link](https://leetcode.com/problems/the-latest-login-in-2020/) |
|  | [Consecutive Login](sql/window-function/consecutive-login.sql) |  | window-function | 2 (1 mine) | not from LeetCode |
|  | [Peak Timestamp](sql/window-function/peak-timestamp.sql) |  | window-function | 1 (1 mine) | not from LeetCode |

## Recurring issues

`recurring-issues.md` lists the issues that the reviews of my own solutions raise in two or more files, with the files that show each issue and the date it was last seen.

## Processing

The `leetcode-notes` skill turns a file in `playground/` into a finished note and moves it into its topic folder. The skill's `references/file-template.md` is the single definition of the file format (header, solution blocks, complexity and resource-cost items).
