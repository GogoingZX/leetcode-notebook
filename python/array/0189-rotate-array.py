"""
- Link: https://leetcode.com/problems/rotate-array/
- Difficulty: Medium

- Question:
    Given an integer array nums, rotate the array to the right by k steps, where k is non-negative.

- Example 1:
    - Input: nums = [1,2,3,4,5,6,7], k = 3
    - Output: [5,6,7,1,2,3,4]
    - Explanation:
        rotate 1 steps to the right: [7,1,2,3,4,5,6]
        rotate 2 steps to the right: [6,7,1,2,3,4,5]
        rotate 3 steps to the right: [5,6,7,1,2,3,4]
    - What if k = 10?

- Idea:
    Rotating by the array's length gives back the same array, so only k % size steps matter.
    Simulate each step: pop the last element and insert it at the front.
    A faster alternative is three reversals: reverse the whole array, then the first k elements, then the rest, which is O(n) time.

- Complexity:
    - Time: O(n * (k % n)), because each insert at index 0 shifts every element.
    - Space: O(1)
"""

def rotate(
    nums: list[int],
    k: int
) -> None:
    size = len(nums)
    new_k = k % size # a full cycle changes nothing, which answers "what if k = 10?"
    while new_k > 0:
        popup = nums.pop()
        nums.insert(0, popup)
        new_k -= 1
    return None
