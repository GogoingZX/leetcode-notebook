"""
- Link: https://leetcode.com/problems/valid-triangle-number/
- Difficulty: Medium

- Question:
    Given an integer array nums,
    return the number of triplets chosen from the array that can make triangles if we take them as side lengths of a triangle.

- Constraints:
    1 <= nums.length <= 1000
    0 <= nums[i] <= 1000

- Idea:
    Theorem: In a triangle, the length of any side is less than the sum of the other two sides.
    i.e. a+b>c and a+c>b and b+c>a
    Simplified, let c presents the maximum side among 3 sides a, b, c, => c >= a & c >= b
    so that if a+b>c then it's must be a valid triangle

    Sort the array and fix the longest side nums[k].
    Search the two shorter sides with pointers i (left end) and j (right end) inside nums[0:k].
    If nums[i] + nums[j] > nums[k], every index between i and j also works with j, which gives j - i triplets at once.

- Complexity:
    - Time: O(n^2), where n is number of elements in the array nums.
    - Space: O(1), apart from the space the sort uses.
"""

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
