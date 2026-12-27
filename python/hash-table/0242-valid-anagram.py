"""
- Title: Valid Anagram
- Link: https://leetcode.com/problems/valid-anagram/
- Difficulty: Easy

- Question:
    Given two strings s and t, return true if t is an anagram of s, and false otherwise.

    Constraints:
        1 <= s.length, t.length <= 5 * 10^4
        s and t consist of lowercase English letters.

    Follow up: What if the inputs contain Unicode characters? How would you adapt your solution to such a case?

- Example 1:
    Input: s = "anagram", t = "nagaram"
    Output: true

- Example 2:
    Input: s = "rat", t = "car"
    Output: false
"""

import collections


# ==================================================================================================
# Solution 1: Count every character in both strings and compare the counts
# ==================================================================================================
# Idea:
#     Two strings are anagrams exactly when every character occurs the same number of times in both.
#     A Counter is a dictionary that maps each character to its number of occurrences.
#     Two Counters are equal exactly when they hold the same characters with the same counts, so one comparison answers the question.
#     Strings of different lengths cannot be anagrams, so the length test returns early without counting.
#     Follow up: the code needs no change for Unicode input, because a dictionary accepts any character as a key.
#     A fixed list of 26 counters would work only for lowercase English letters.
# Time: O(n), where n is the length of s (t has the same length once the length test has passed).
#     Each Counter is built in one pass over its string, with constant expected work per character.
#     The comparison looks at each distinct character once, and there are at most n of them.
# Space: O(k), where k is the number of distinct characters.
#     Each Counter holds one entry per distinct character.
#     For lowercase English letters k is at most 26, so the space is constant; for Unicode input k can grow up to n.
# --------------------------------------------------------------------------------------------------

def is_anagram_by_counting(s: str, t: str) -> bool:
    """Return True when t uses exactly the characters of s, each the same number of times."""
    if len(s) != len(t):
        return False
    return collections.Counter(s) == collections.Counter(t)


# ==================================================================================================
# Solution 2 (mine): Compare the sets of characters (wrong when a character repeats)
# ==================================================================================================
# Idea:
#     Strings of different lengths are not anagrams.
#     For equal lengths, build the set of characters of each string and compare the two sets.
#     A set keeps each character once, so it records which characters occur but not how often; see Review.
# Time: O(n), where n is the length of s.
#     set(s) and set(t) each make one pass over a string, with constant expected work per character.
#     Comparing the two sets costs at most one lookup per distinct character.
# Space: O(k), where k is the number of distinct characters.
#     Each set holds one entry per distinct character, at most 26 for lowercase English letters.
# Review:
#     Approach: not optimal, because the idea itself is incomplete. An anagram needs the same characters with the same counts.
#         The length test and the set test together are still not enough: two strings can share length and character set and differ in counts.
#         Ask "what must be equal": the count of every character. Count them (Solution 1), or sort both strings so that equal counts give equal lists.
#     Implementation: wrong, in one place (confirmed by running). Both official examples pass, so the examples do not show it.
#         Error 1: "set(s) == set(t)" ignores how often each character occurs.
#             Evidence: s = "aab", t = "abb" returns True instead of False; both sets are {"a", "b"}.
#             Fix: compare something that keeps the counts: "if sorted(s) == sorted(t):".
#         Corrected version (the fix applied to the code below; run on the examples, on the evidence input, and on 3000 random inputs):
#             def is_anagram(s: str, t: str) -> bool:
#                 if len(s) != len(t):
#                     return False
#                 else:
#                     if sorted(s) == sorted(t):       # fix 1
#                         return True
#                     else:
#                         return False
#         The corrected version costs O(n log n) time and O(n) space because of the two sorts; Solution 1 reaches O(n).
#         Simpler form: a comparison is already a bool, so the last four lines can be "return sorted(s) == sorted(t)".
#     Style: no "else" is needed after a branch that ends in "return"; dropping both removes two levels of indentation.
# --------------------------------------------------------------------------------------------------

def is_anagram(s: str, t: str) -> bool:
    # if len(s) != len(t):
    #     return False
    # else:
    #     if set(s) == set(t):  # a set drops repeated characters, so "aab" and "abb" compare equal
    #         return True
    #     else:
    #         return False
    if len(s) != len(t):
        return False
    else:
        if sorted(s) == sorted(t):
            return True
        else:
            return False
