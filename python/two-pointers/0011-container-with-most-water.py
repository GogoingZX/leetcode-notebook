"""
- Title: Container With Most Water
- Link: https://leetcode.com/problems/container-with-most-water/
- Difficulty: Medium

- Question:
    You are given an integer array height of length n.
    There are n vertical lines drawn such that the two endpoints of the i^th line are (i, 0) and (i, height[i]).

    Find two lines that together with the x-axis form a container, such that the container contains the most water.

    Return the maximum amount of water a container can store.

    Notice that you may not slant the container.

    Constraints:
        n == height.length
        2 <= n <= 10^5
        0 <= height[i] <= 10^4

- Example 1:
    Input: height = [1,8,6,2,5,4,8,3,7]
    Output: 49
    Explanation:
        The above vertical lines are represented by array [1,8,6,2,5,4,8,3,7].
        In this case, the max area of water (blue section) the container can contain is 49.

- Example 2:
    Input: height = [1,1]
    Output: 1
"""


# ==================================================================================================
# Solution 1: Two pointers from both ends, always move the shorter line
# ==================================================================================================
# Idea:
#     The water between lines i and j is (j - i) * min(height[i], height[j]): the width times the shorter line.
#     Trying every pair costs O(n^2), which is too slow for n = 10^5, so most pairs must be ruled out without being tried.
#     Start with the widest container: left at the first line, right at the last line.
#     Suppose the left line is the shorter one. Pair it with any line closer than right:
#     the width is smaller, and the height is still at most height[left], so the area cannot be larger than the current one.
#     The current pair is therefore the best container that uses the left line, and the left line can be dropped: move left inwards.
#     The same argument drops the right line when it is the shorter one. When both are equal, either one can be dropped.
#     Each step records the current area and drops one line, so every pair that is skipped is one that could not win.
# Time: O(n), where n is the length of height.
#     Each iteration moves left or right one position inwards, and the loop ends when they meet,
#     so it runs n - 1 times with constant work per iteration.
# Space: O(1)
#     Only two positions and the best area are stored.
# --------------------------------------------------------------------------------------------------

def max_area_two_pointers(height: list[int]) -> int:
    """Return the largest amount of water that two of the lines can hold together with the x-axis."""
    left = 0
    right = len(height) - 1
    best = 0
    while left < right:
        area = (right - left) * min(height[left], height[right])
        best = max(best, area)
        if height[left] < height[right]:  # the shorter line limits the height, so no narrower container can use it better
            left += 1
        else:
            right -= 1
    return best 