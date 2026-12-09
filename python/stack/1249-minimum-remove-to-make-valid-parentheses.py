"""
- Title: Minimum Remove to Make Valid Parentheses
- Link: https://leetcode.com/problems/minimum-remove-to-make-valid-parentheses/
- Difficulty: Medium

- Question:
    Given a string s of '(' , ')' and lowercase English characters.
    Your task is to remove the minimum number of parentheses ( '(' or ')', in any positions )
    so that the resulting parentheses string is valid and return any valid string.

    Formally, a parentheses string is valid if and only if:
        It is the empty string, contains only lowercase characters, or
        It can be written as AB (A concatenated with B), where A and B are valid strings, or
        It can be written as (A), where A is a valid string.

    Constraints:
        1 <= s.length <= 10^5
        s[i] is either '(' , ')', or lowercase English letter.

- Example 1:
    Input: s = "lee(t(c)o)de)"
    Output: "lee(t(c)o)de"
    Explanation: "lee(t(co)de)" , "lee(t(c)ode)" would also be accepted.

- Example 2:
    Input: s = "a)b(c)d"
    Output: "ab(c)d"

- Example 3:
    Input: s = "))(("
    Output: ""
    Explanation: An empty string is also valid.
"""


# ==================================================================================================
# Solution 1 (mine): Stack of unmatched '(' indexes
# ==================================================================================================
# Idea:
#     A parenthesis is invalid in exactly two cases: a ')' with no unmatched '(' before it, or a '(' that is never closed.
#     Keep a stack of the indexes of unmatched '('.
#     A ')' pops the stack when the stack is not empty; otherwise that ')' is dropped immediately.
#     After the scan, every index still in the stack is an unclosed '(' and is blanked out.
#     Only invalid parentheses are removed, so the number of removals is the minimum.
# Time: O(n), where n is the length of s.
#     The scan visits each character once, and each push, pop, and append is constant work.
#     Blanking the leftover indexes takes at most n steps, and the final join reads the n entries once.
# Space: O(n)
#     string_list and results each hold n entries, and the stack holds at most n indexes (when s is all '(').
# Review:
#     Approach: optimal. One pass with a stack of indexes is the standard solution.
#     Implementation: correct. Three parts do nothing and can be removed.
#         The copy string_list: enumerate(s) iterates over the string directly.
#         The "continue": nothing follows it inside the loop.
#         Both "else: pass" branches, and the length test before the final loop: a loop over an empty list already does nothing.
#     Style: test for an empty list with "if left_bracket_index:"; list(s) is the direct way to turn a string into a list.
# --------------------------------------------------------------------------------------------------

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
