"""
- Title: Boats to Save People
- Link: https://leetcode.com/problems/boats-to-save-people/
- Difficulty: Medium

- Question:
    You are given an array people where people[i] is the weight of the ith person,
    and an infinite number of boats where each boat can carry a maximum weight of limit.
    Each boat carries at most two people at the same time,
    provided the sum of the weight of those people is at most limit.
    Return the minimum number of boats to carry every given person.

    Constraints:
        1 <= people.length <= 5 * 10^4
        1 <= people[i] <= limit <= 3 * 10^4

- Example 1:
    Input: people = [1,2], limit = 3
    Output: 1
    Explanation: 1 boat (1, 2)

- Example 2:
    Input: people = [3,2,2,1], limit = 3
    Output: 3
    Explanation: 3 boats (1, 2), (2) and (3)

- Example 3:
    Input: people = [3,5,3,4], limit = 5
    Output: 4
    Explanation: 4 boats (3), (3), (4), (5)
"""


# ==================================================================================================
# Solution 1 (mine): Sort, then pair the lightest with the heaviest
# ==================================================================================================
# Idea:
#     Sort the weights, then pair the lightest remaining person with the heaviest remaining person.
#     If even the lightest person cannot share a boat with the heaviest, nobody can, so the heaviest goes alone.
#     If they can share, pairing them wastes nothing: the heaviest needs a boat anyway, and the lightest is the easiest partner to fit.
#     Each loop iteration uses exactly one boat.
# Time: O(n log n), where n is the number of people.
#     The sort is O(n log n).
#     The loop is O(n): the right pointer moves one step left in every iteration, so there are at most n iterations.
#     O(n log n) is larger, so it is the bound.
# Space: O(n) in the worst case.
#     list.sort can use a temporary buffer of up to n / 2 elements.
#     The pairing itself stores only two pointers and a counter.
# Review:
#     Approach: optimal.
#     Implementation: correct.
#         The right pointer moves in both branches, so "right_side_pointer -= 1" can be written once after the if, with only the left move inside it.
#     Style: "rescure" is a typo of "rescue"; left and right are enough as pointer names.
# --------------------------------------------------------------------------------------------------

def num_rescure_boats(
    people: list[int],
    limit: int
) -> int:
    people.sort()
    people_num = len(people)

    count = 0
    left_side_pointer = 0
    right_side_pointer = people_num - 1
    while left_side_pointer <= right_side_pointer:
        if people[left_side_pointer] + people[right_side_pointer] <= limit:
            # The lightest and the heaviest share one boat.
            left_side_pointer += 1
            right_side_pointer -= 1
        else:
            # The heaviest person takes a boat alone.
            right_side_pointer -= 1

        count += 1

    return count
