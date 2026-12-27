"""
- Title: Merge Sorted Array
- Link: https://leetcode.com/problems/merge-sorted-array/
- Difficulty: Easy

- Question:
    You are given two integer arrays nums1 and nums2, sorted in non-decreasing order,
    and two integers m and n, representing the number of elements in nums1 and nums2 respectively.
    Merge nums1 and nums2 into a single array sorted in non-decreasing order.
    The final sorted array should not be returned by the function, but instead be stored inside the array nums1.
    To accommodate this, nums1 has a length of m + n, where the first m elements denote the elements that should be merged,
    and the last n elements are set to 0 and should be ignored. nums2 has a length of n.

    Constraints:
        nums1.length == m + n
        nums2.length == n
        0 <= m, n <= 200
        1 <= m + n <= 200
        -10^9 <= nums1[i], nums2[j] <= 10^9

    Follow up: Can you come up with an algorithm that runs in O(m + n) time?

- Example 1:
    Input: nums1 = [1,2,3,0,0,0], m = 3, nums2 = [2,5,6], n = 3
    Output: [1,2,2,3,5,6]
    Explanation:
        The arrays we are merging are [1,2,3] and [2,5,6].
        The result of the merge is [1,2,2,3,5,6] with the underlined elements coming from nums1.

- Example 2:
    Input: nums1 = [1], m = 1, nums2 = [], n = 0
    Output: [1]
    Explanation:
        The arrays we are merging are [1] and [].
        The result of the merge is [1].

- Example 3:
    Input: nums1 = [0], m = 0, nums2 = [1], n = 1
    Output: [1]
    Explanation:
        The arrays we are merging are [] and [1].
        The result of the merge is [1].
        Note that because m = 0, there are no elements in nums1. The 0 is only there to ensure the merge result can fit in nums1.
"""


# ==================================================================================================
# Solution 1 (mine): Fill nums1 from the back
# ==================================================================================================
# Idea:
#     The free slots are at the end of nums1.
#     So write the largest remaining element to the last free slot and move backwards.
#     A write never overwrites an element of nums1 that is still unread, because the write pointer stays at or behind the read pointer of nums1.
#     Use one pointer at the end of each array's real elements and one write pointer at the end of nums1.
#     When nums2 is used up, the elements left in nums1 are already in their final places.
# Time: O(m + n)
#     The write pointer moves from the last slot to the first, one slot per iteration, and each iteration is constant work.
# Space: O(1)
#     The merge is done inside nums1, and only three indexes are stored.
# Review:
#     Approach: optimal. Filling from the back is the O(m + n) time, O(1) space answer to the follow-up.
#     Implementation: correct.
#         "nums1[nums1_index] = 0" is not needed: a slot that was read is written again before the loop ends.
#         "return None" is redundant, because a function without a return already returns None.
#     Style: put spaces around operators: "m + n - 1".
# --------------------------------------------------------------------------------------------------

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
        if nums2_index < 0: # means nums2 is an empty list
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


# ==================================================================================================
# Solution 2 (mine): Insert from the front (first attempt, gives a wrong result)
# ==================================================================================================
# Idea:
#     Walk nums1 from the front and insert each smaller nums2 element before the current element.
#     After the walk, append the nums2 elements that are left.
#     The result is wrong; see Review.
# Time: O(n * (m + n))
#     Each nums1.insert shifts up to m + n elements, and there can be up to n inserts.
#     Each "nums2 = nums2[nums2_index:]" also copies up to n elements.
# Space: O(m + n)
#     nums1[0:m] copies m elements for the loop, and the slices of nums2 and nums1 copy up to m + n more.
# Review:
#     Approach: not optimal. Every insert shifts the elements behind it; merge from the back instead, see Solution 1.
#     Implementation: wrong, in two places (confirmed by running).
#         Error 1: the leftover elements of nums2 never reach the caller's list.
#             "nums1 = nums1[0:m+count]" creates a new list and binds the local name nums1 to it,
#             so the following extend changes that new list and not the list the caller passed in.
#             Evidence: example 1 ends as [1,2,2,3,0,0] instead of [1,2,2,3,5,6].
#             Fix: replace those two lines with one slice assignment, which writes into the caller's list: "nums1[m+count:] = nums2".
#         Error 2: the loop skips elements of nums2 and inserts at wrong positions.
#             "nums2 = nums2[nums2_index:]" cuts by a running index although nums2 was already shortened,
#             and "nums1_index = nums1_index + count" adds the total number of inserts on every insert instead of 1.
#             Evidence: with error 1 fixed, nums1 = [6,0,0,0,0], m = 1, nums2 = [0,2,6,6] ends with 4 elements instead of 5.
#             Fix: never shorten nums2. Let count be the position of the next unused element of nums2, and move nums1_index by exactly 1 per insert.
#         Corrected version (both fixes applied to the code below; run on the examples and on 3000 random inputs):
#             def merge(nums1: list[int], m: int, nums2: list[int], n: int) -> None:
#                 count = 0                                        # elements of nums2 already inserted
#                 nums1_index = 0                                  # position in nums1 of the current original element
#                 for nums1_element in nums1[0:m]:
#                     while count < n and nums2[count] < nums1_element:   # fix 2: index into nums2, do not slice it
#                         nums1.insert(nums1_index, nums2[count])
#                         nums1.pop(-1)
#                         count += 1
#                         nums1_index += 1                         # fix 2: one step per insert
#                     nums1_index += 1
#                 nums1[m+count:] = nums2[count:]                  # fix 1: write into the caller's list
#     Style: remove the two debugging print calls and the "else: pass" branch.
# --------------------------------------------------------------------------------------------------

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
        nums1 = nums1[0:m+count]  # rebinds the local name, so the caller's list is not changed from here on
        nums1.extend(nums2)
    else:
        pass

    return None
