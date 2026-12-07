"""
- Link: https://leetcode.com/problems/merge-sorted-array/
- Difficulty: Easy

- Question:
    You are given two integer arrays nums1 and nums2, sorted in non-decreasing order,
    and two integers m and n, representing the number of elements in nums1 and nums2.
    Merge nums2 into nums1 in place.
    nums1 has a length of m + n, where the last n slots are placeholders set to 0.

- Example 1:
    Input: nums1 = [1,2,3,0,0,0], m = 3, nums2 = [2,5,6], n = 3
    Output: [1,2,2,3,5,6]
    Explanation:
        The arrays we are merging are [1,2,3] and [2,5,6].
        The result of the merge is [1,2,2,3,5,6] with the underlined elements coming from nums1.

- Idea:
    merge (first attempt): walk nums1 from the front and insert the smaller nums2 elements before the current element.
    This version is kept as a record only: it returns [1,2,2,3,0,0] for example 1, which is wrong.
    merge_v2 (follow-up): fill nums1 from the back.
    The free slots are at the end of nums1, so writing the largest remaining element there never overwrites an element that is still unread.
    Use one pointer at the end of each array's real elements and one write pointer at the end of nums1.

- Complexity (merge_v2):
    - Time: O(m + n), each element of nums1 and nums2 is processed exactly once.
    - Space: O(1), the merge is done in place.
"""

def merge(
    nums1: list[int],
    m: int,
    nums2: list[int],
    n: int
) -> None:
    count = 0
    nums1_index = 0
    for nums1_element in nums1[0:m]:
        nums2_index = 0
        for nums2_element in nums2:
            if nums1_element > nums2_element:
                nums1.insert(nums1_index, nums2_element)
                nums1.pop(-1)
                count += 1
                nums1_index = nums1_index + count

                nums2_index += 1
                nums2 = nums2[nums2_index:]
            else:
                break
        nums1_index += 1

    print(nums1, nums2)
    nums2_remaining = len(nums2)
    if nums2_remaining > 0:
        print(count, nums2_remaining)
        nums1 = nums1[0:m+count]
        nums1.extend(nums2)
    else:
        pass

    return None


# Follow up: Can you come up with an algorithm that runs in O(m + n) time?
def merge_v2(
    nums1: list[int],
    m: int,
    nums2: list[int],
    n: int
) -> None:
    nums1_index = m - 1 # note: here is the end of m instead of the end of nums1
    nums2_index = n - 1
    for i in range(m+n-1, -1, -1): # start from the end of the combined array
        if nums2_index < 0: # nums2 is used up, so the rest of nums1 is already in place
            break # break the loop and do not need compare nums1 with nums2

        if nums1_index >= 0 and nums1[nums1_index] > nums2[nums2_index]:
            nums1[i] = nums1[nums1_index] # put the largest element in the end
            nums1[nums1_index] = 0 # reset the pointer as 0
            nums1_index -= 1
        else:
            # Also covers the case where nums1 is used up and only nums2 elements remain.
            nums1[i] = nums2[nums2_index]
            nums2_index -= 1

    return None
