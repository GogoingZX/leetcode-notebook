"""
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

- Example 1:
    Input: nums = [1,1,2]
    Output: 2, nums = [1,2,_]

- Example 2:
    Input: nums = [0,0,1,1,1,2,2,3,3,4]
    Output: 5, nums = [0,1,2,3,4,_,_,_,_,_]

- Idea:
    Because the array is sorted, equal values are adjacent, so a value is new exactly when it differs from its left neighbour.
    Use a read pointer i that scans every element and a write pointer k that marks the next free slot of the result.
    Copy each new value to slot k.

- Complexity:
    - Time: O(n)
    - Space: O(1)
"""

def remove_duplicates(
    nums: list[int]
) -> int:
    k = 1 # the first element is always kept
    for i in range(1, len(nums)):
        if nums[i] != nums[i-1]:
            nums[k] = nums[i]
            k += 1
    return k
