"""
- Link: https://leetcode.com/problems/minimum-remove-to-make-valid-parentheses/
- Difficulty: Medium

- Question:
    Given a string s of '(' , ')' and lowercase English characters,
    remove the minimum number of parentheses so that the resulting parentheses string is valid,
    and return any valid string.

- Example 1:
    - Input: s = "lee(t(c)o)de)"
    - Output: "lee(t(c)o)de"
    - Explanation: "lee(t(co)de)" , "lee(t(c)ode)" would also be accepted.
- Example 2:
    - Input: s = "a)b(c)d"
    - Output: "ab(c)d"
- Example 3:
    - Input: s = "))(("
    - Output: ""
    - Explanation: An empty string is also valid.

- Idea:
    A parenthesis is invalid in exactly two cases: a ')' with no unmatched '(' before it, or a '(' that is never closed.
    Keep a stack of the indexes of unmatched '('.
    A ')' pops the stack when the stack is not empty; otherwise that ')' is dropped immediately.
    After the scan, every index still in the stack is an unclosed '(' and is blanked out.

- Complexity:
    - Time: O(n)
    - Space: O(n), for the stack and the result list.
"""

def min_remove_to_make_valid(s: str) -> str:
    string_list = [i for i in s]
    left_bracket_index, results = [], []
    for index, value in enumerate(string_list):
        if value == ')':
            if len(left_bracket_index) > 0:
                # This ')' closes the most recent unmatched '('.
                left_bracket_index.pop()
                results.append(value)
            else:
                # No '(' is available: append an empty string so that results keeps the same indexes as s.
                results.append('')
                continue
        elif value == '(':
            left_bracket_index.append(index)
            results.append(value)
        else:
            results.append(value)

    # Whatever is left in the stack was never closed.
    if len(left_bracket_index) > 0:
        for i in left_bracket_index:
            results[i] = ''
    else:
        pass

    return ''.join(results)
