"""
- Title: Remove Duplicates from Sorted Array
- Link: https://leetcode.com/problems/remove-duplicates-from-sorted-array/
- Difficulty: Easy

- Question:
    Given an integer array nums sorted in non-decreasing order,
    remove the duplicates in-place such that each unique element appears only once.
    The relative order of the elements should be kept the same.

    Since it is impossible to change the length of the array in some languages,
    you must instead have the result be placed in the first part of the array nums. More formally,
    if there are k elements after removing the duplicates,
    then the first k elements of nums should hold the final result.
    It does not matter what you leave beyond the first k elements.

    Return k after placing the final result in the first k slots of nums.

    Do not allocate extra space for another array.
    You must do this by modifying the input array in-place with O(1) extra memory.

    Constraints:
        1 <= nums.length <= 3 * 10^4
        -100 <= nums[i] <= 100
        nums is sorted in non-decreasing order.

- Example 1:
    Input: nums = [1,1,2]
    Output: 2, nums = [1,2,_]
    Explanation:
        Your function should return k = 2, with the first two elements of nums being 1 and 2 respectively.
        It does not matter what you leave beyond the returned k (hence they are underscores).

- Example 2:
    Input: nums = [0,0,1,1,1,2,2,3,3,4]
    Output: 5, nums = [0,1,2,3,4,_,_,_,_,_]
    Explanation:
        Your function should return k = 5, with the first five elements of nums being 0, 1, 2, 3, and 4 respectively.
        It does not matter what you leave beyond the returned k (hence they are underscores).
"""


# ==================================================================================================
# Solution 1 (mine): Read pointer and write pointer
# ==================================================================================================
# Idea:
#     Because the array is sorted, equal values are adjacent, so a value is new exactly when it differs from its left neighbour.
#     Use a read pointer i that scans every element and a write pointer k that marks the next free slot of the result.
#     Copy each new value to slot k.
#     k never runs ahead of i, so a write never destroys a value that is still unread.
# Time: O(n), where n is the length of nums.
#     The loop visits each element once and does one comparison and at most one write.
# Space: O(1)
#     The array is changed in place, and only the two indexes i and k are stored.
# Review:
#     Approach: optimal.
#     Implementation: correct.
#         It returns 1 for an empty list, which the constraints exclude; "if not nums: return 0" would make the function safe outside this problem.
#     Style: put spaces around operators: "nums[i - 1]".
# --------------------------------------------------------------------------------------------------

def remove_duplicates(
    nums: list[int]
) -> int:
    k = 1  # the first element is always kept
    for i in range(1, len(nums)):
        if nums[i] != nums[i-1]:
            nums[k] = nums[i]
            k += 1
    return k
