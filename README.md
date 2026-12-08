# leetcode-notebook

This repository records my LeetCode solutions and what I learned from each problem.

## Structure

```
playground/                                       raw solutions waiting to be processed
<language>/<topic>/<number>-<problem-name>.<extension>   processed solutions
```

| Part | Rule | Example |
| --- | --- | --- |
| playground | A new solution file goes here first, with the problem link in its header comment. No subfolders. | `playground/3sum.py` |
| language | `python` or `sql`. A language folder has exactly one level of subfolders. | `python` |
| topic | The main technique of the best solution, in lowercase with hyphens. A problem goes into exactly one topic. | `two-pointers` |
| number | The LeetCode problem number, padded to four digits. A problem that is not from LeetCode has no number. | `0881` |
| problem-name | The last part of the problem's LeetCode link. | `boats-to-save-people` |

## Recurring issues

`recurring-issues.md` lists the issues that the reviews of my own solutions raise in two or more files, with the files that show each issue and the date it was last seen.

## Processing

The `leetcode-notes` skill turns a file in `playground/` into a finished note and moves it into its topic folder. The skill's `references/file-template.md` is the single definition of the file format (header, solution blocks, complexity and resource-cost items).
