# leetcode-notebook

This repository records my LeetCode solutions and what I learned from each problem.

## Structure

```
<language>/<topic>/<number>-<problem-name>.<extension>
```

| Part | Rule | Example |
| --- | --- | --- |
| language | `python` or `sql` | `python` |
| topic | The main technique of the solution, in lowercase with hyphens. A problem goes into exactly one topic. | `two-pointers` |
| number | The LeetCode problem number, padded to four digits. A problem that is not from LeetCode has no number. | `0881` |
| problem-name | The last part of the problem's LeetCode link. | `boats-to-save-people` |

## File header

Every solution file starts with one comment block that holds these items in this order:

1. Link: the problem's LeetCode link, or `Source: not from LeetCode`.
2. Difficulty: Easy, Medium, or Hard, as LeetCode rates it.
3. Question: the problem statement. A SQL file also has a Schema item.
4. Example: optional.
5. Idea: why the solution works, written so that the solution can be recalled without reading the code.
6. Complexity: time and space, for Python files.

Comments inside the code explain the key steps only.
