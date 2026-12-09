"""
- Title: Rotate Array
- Link: https://leetcode.com/problems/rotate-array/
- Difficulty: Medium

- Question:
    Given an integer array nums, rotate the array to the right by k steps, where k is non-negative.

    Constraints:
        1 <= nums.length <= 10^5
        -2^31 <= nums[i] <= 2^31 - 1
        0 <= k <= 10^5

    Follow up:
        Try to come up with as many solutions as you can. There are at least three different ways to solve this problem.
        Could you do it in-place with O(1) extra space?

- Example 1:
    Input: nums = [1,2,3,4,5,6,7], k = 3
    Output: [5,6,7,1,2,3,4]
    Explanation:
        rotate 1 steps to the right: [7,1,2,3,4,5,6]
        rotate 2 steps to the right: [6,7,1,2,3,4,5]
        rotate 3 steps to the right: [5,6,7,1,2,3,4]
    Note: What if k = 10?

- Example 2:
    Input: nums = [-1,-100,3,99], k = 2
    Output: [3,99,-1,-100]
    Explanation:
        rotate 1 steps to the right: [99,-1,-100,3]
        rotate 2 steps to the right: [3,99,-1,-100]
"""


# ==================================================================================================
# Solution 1: Three reversals
# ==================================================================================================
# Idea:
#     Rotating right by k moves the last k elements to the front and keeps the order inside both parts.
#     Reversing the whole array puts the last k elements at the front, but both parts are now backwards.
#     Reversing the first k elements and then the remaining n - k elements restores the order inside each part.
#     Example with k = 3: [1,2,3,4,5,6,7] -> [7,6,5,4,3,2,1] -> [5,6,7,4,3,2,1] -> [5,6,7,1,2,3,4].
# Time: O(n), where n is the length of nums.
#     The three reversals swap n / 2, k / 2, and (n - k) / 2 pairs, which is n pairs in total.
#     Each swap is constant work.
# Space: O(1)
#     Each reversal swaps in place and keeps only two indexes.
# --------------------------------------------------------------------------------------------------

def rotate_by_reversal(nums: list[int], k: int) -> None:
    """Rotate nums to the right by k steps in place, with three reversals."""

    def reverse(left: int, right: int) -> None:
        """Reverse nums[left..right] in place."""
        while left < right:
            nums[left], nums[right] = nums[right], nums[left]
            left += 1
            right -= 1

    size = len(nums)
    k %= size  # rotating by the array's length changes nothing
    reverse(0, size - 1)
    reverse(0, k - 1)
    reverse(k, size - 1)


# ==================================================================================================
# Solution 2: Slice and join
# ==================================================================================================
# Idea:
#     The result is the last k elements followed by the first n - k elements.
#     Build that list with two slices, then copy it back into nums, because the problem requires changing nums itself.
# Time: O(n), where n is the length of nums.
#     The two slices copy n elements in total, joining them copies n elements, and the assignment copies n elements.
# Space: O(n)
#     The slices and the joined list are new lists that together hold a constant multiple of n elements.
# --------------------------------------------------------------------------------------------------

def rotate_by_slicing(nums: list[int], k: int) -> None:
    """Rotate nums to the right by k steps, by joining two slices."""
    k %= len(nums)
    nums[:] = nums[-k:] + nums[:-k]  # nums[:] writes into the same list object instead of rebinding the name


# ==================================================================================================
# Solution 3 (mine): Pop from the end and insert at the front
# ==================================================================================================
# Idea:
#     Rotating by the array's length gives back the same array, so only k % n steps matter.
#     Simulate each step: pop the last element and insert it at the front.
# Time: O(n * (k % n)), where n is the length of nums.
#     The loop runs k % n times.
#     nums.pop() is constant work, but nums.insert(0, x) shifts all n elements one slot to the right, which is O(n).
#     In the worst case k % n is close to n, so the bound becomes O(n^2).
#     With n up to 10^5 this is about 10^10 element moves, so this solution can exceed the time limit.
# Space: O(1)
#     The list is changed in place and only one popped element is held at a time.
# Review:
#     Approach: not optimal. Simulating one step at a time makes the cost grow with k; reverse or slice instead, see Solution 1.
#     Implementation: correct.
#         "return None" is redundant, because a function without a return already returns None.
#     Style: popup is an unclear name; last says what the value is.
# --------------------------------------------------------------------------------------------------

def rotate(
    nums: list[int],
    k: int
) -> None:
    size = len(nums)
    new_k = k % size  # a full cycle changes nothing, which answers "what if k = 10?"
    while new_k > 0:
        popup = nums.pop()
        nums.insert(0, popup)  # the O(n) step: every element shifts right by one
        new_k -= 1
    return None
