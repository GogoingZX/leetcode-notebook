"""
- Title: Concatenation of Array
- Link: https://leetcode.com/problems/concatenation-of-array/
- Difficulty: Easy

- Question:
    Given an integer array nums of length n, you want to create an array ans of length 2n
    where ans[i] == nums[i] and ans[i + n] == nums[i] for 0 <= i < n (0-indexed).

    Specifically, ans is the concatenation of two nums arrays.

    Return the array ans.

    Constraints:
        n == nums.length
        1 <= n <= 1000
        1 <= nums[i] <= 1000

- Example 1:
    Input: nums = [1,2,1]
    Output: [1,2,1,1,2,1]
    Explanation:
        The array ans is formed as follows:
        - ans = [nums[0],nums[1],nums[2],nums[0],nums[1],nums[2]]
        - ans = [1,2,1,1,2,1]

- Example 2:
    Input: nums = [1,3,2,1]
    Output: [1,3,2,1,1,3,2,1]
    Explanation:
        The array ans is formed as follows:
        - ans = [nums[0],nums[1],nums[2],nums[3],nums[0],nums[1],nums[2],nums[3]]
        - ans = [1,3,2,1,1,3,2,1]
"""


# ==================================================================================================
# Solution 1 (mine): Copy the list, then extend the copy with the list
# ==================================================================================================
# Idea:
#     The answer is nums followed by nums.
#     Copy nums first, so that the caller's list stays unchanged, then append all elements of nums to the copy.
#     Extending nums itself with nums would also give the right values, but it would change the caller's list.
# Time: O(n), where n is the length of nums.
#     nums.copy() copies n elements, and result.extend(nums) appends n elements; each element costs constant work.
# Space: O(n)
#     The result holds 2n elements, and nothing else is allocated.
#     The output itself has 2n elements, so no solution can use less.
# Review:
#     Approach: optimal. Every element must be written twice, so O(n) is the least possible.
#     Implementation: correct.
#         Copying before extending is the right call: the input is not modified.
#         The same result fits in one expression: "nums + nums" or "nums * 2". Both build a new list and leave nums unchanged.
#     Style: clear.
# --------------------------------------------------------------------------------------------------

def get_concatenation(nums: list[int]) -> list[int]:
    result = nums.copy()  # a new list, so the caller's nums is not changed by the next line
    result.extend(nums)
    return result
