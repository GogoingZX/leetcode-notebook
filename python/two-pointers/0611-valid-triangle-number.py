"""
- Title: Valid Triangle Number
- Link: https://leetcode.com/problems/valid-triangle-number/
- Difficulty: Medium

- Question:
    Given an integer array nums,
    return the number of triplets chosen from the array that can make triangles if we take them as side lengths of a triangle.

    Constraints:
        1 <= nums.length <= 1000
        0 <= nums[i] <= 1000

- Example 1:
    Input: nums = [2,2,3,4]
    Output: 3
    Explanation:
        Valid combinations are:
        2,3,4 (using the first 2)
        2,3,4 (using the second 2)
        2,2,3

- Example 2:
    Input: nums = [4,2,3,4]
    Output: 4
"""


# ==================================================================================================
# Solution 1 (mine): Sort, fix the longest side, two pointers for the other two
# ==================================================================================================
# Idea:
#     Theorem: In a triangle, the length of any side is less than the sum of the other two sides.
#     i.e. a+b>c and a+c>b and b+c>a
#     Simplified, let c presents the maximum side among 3 sides a, b, c, => c >= a & c >= b
#     so that if a+b>c then it's must be a valid triangle
#
#     Sort the array and fix the longest side nums[k].
#     Search the two shorter sides with pointers i (left end) and j (right end) inside nums[0:k].
#     If nums[i] + nums[j] > nums[k], every index between i and j also works with j, which gives j - i triplets at once.
#     Otherwise the sum is too small, and only a larger nums[i] can raise it.
# Time: O(n^2), where n is the length of nums.
#     The sort is O(n log n).
#     For each of the n choices of k, every iteration of the inner loop moves i or j one step closer,
#     so the inner loop runs at most k times, and the total is 2 + 3 + ... + (n - 1), which is O(n^2).
#     O(n^2) is larger than O(n log n), so it is the bound.
# Space: O(n) in the worst case.
#     list.sort can use a temporary buffer of up to n / 2 elements.
#     The counting itself stores only a few integers.
# Review:
#     Approach: optimal. Sorting and fixing the longest side turns three conditions into one, and the two pointers count many triplets in one step.
#     Implementation: correct.
#         Zeros need no special case: a side of 0 can never make the sum larger than the longest side.
#     Style: put spaces around operators: "k - 1", "j - i".
# --------------------------------------------------------------------------------------------------

def get_valid_triangle_num(
    nums: list[int]
) -> int:
    nums.sort()
    n = len(nums)
    count = 0
    for k in range(2, n):
        i = 0
        j = k-1
        while i < j:
            if nums[i] + nums[j] > nums[k]:
                # nums[i..j-1] are all at least nums[i], so each of them forms a triangle with nums[j] and nums[k].
                count += j-i
                j -= 1
            else:
                # The sum is too small, and only a larger nums[i] can raise it.
                i += 1

    return count
