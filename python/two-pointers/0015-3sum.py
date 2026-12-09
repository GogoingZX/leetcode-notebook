"""
- Title: 3Sum
- Link: https://leetcode.com/problems/3sum/
- Difficulty: Medium

- Question:
    Given an integer array nums, return all the triplets [nums[i], nums[j], nums[k]]
    such that i != j, i != k, and j != k, and nums[i] + nums[j] + nums[k] == 0.

    Notice that the solution set must not contain duplicate triplets.

    Constraints:
        3 <= nums.length <= 3000
        -10^5 <= nums[i] <= 10^5

- Example 1:
    Input: nums = [-1,0,1,2,-1,-4]
    Output: [[-1,-1,2],[-1,0,1]]
    Explanation:
        nums[0] + nums[1] + nums[2] = (-1) + 0 + 1 = 0.
        nums[1] + nums[2] + nums[4] = 0 + 1 + (-1) = 0.
        nums[0] + nums[3] + nums[4] = (-1) + 2 + (-1) = 0.
        The distinct triplets are [-1,0,1] and [-1,-1,2].
        Notice that the order of the output and the order of the triplets does not matter.

- Example 2:
    Input: nums = [0,1,1]
    Output: []
    Explanation: The only possible triplet does not sum up to 0.

- Example 3:
    Input: nums = [0,0,0]
    Output: [[0,0,0]]
    Explanation: The only possible triplet sums up to 0.
"""


# ==================================================================================================
# Solution 1: Sort, fix the first number, two pointers for the other two
# ==================================================================================================
# Idea:
#     Sort the array, then fix the smallest number of the triplet, nums[i].
#     The other two numbers must sum to -nums[i], and they lie in the sorted part to the right of i.
#     Search them with a left pointer and a right pointer: a sum that is too small needs a larger left number,
#     and a sum that is too large needs a smaller right number, so each step can discard one position for certain.
#     Sorting also puts equal values next to each other, which makes duplicates easy to skip:
#     skip a first number equal to the previous first number, and after a hit skip the equal neighbours of both pointers.
#     So no triplet is produced twice, and no search in the results is needed.
#     If nums[i] is positive, all three numbers are positive and the sum cannot be 0, so the loop can stop.
# Time: O(n^2), where n is the length of nums.
#     The sort is O(n log n).
#     For each of the n choices of i, the two pointers together move at most n steps, because every iteration moves at least one of them inward.
#     That is n times n steps, and O(n^2) is larger than O(n log n), so it is the bound.
# Space: O(n) in the worst case, apart from the result list.
#     list.sort can use a temporary buffer of up to n / 2 elements.
#     The search itself stores only three indexes.
#     Note that the sort changes the order of the caller's list.
# --------------------------------------------------------------------------------------------------

def three_sum_two_pointers(nums: list[int]) -> list[list[int]]:
    """Return every distinct triplet of values in nums that sums to 0."""
    nums.sort()
    size = len(nums)
    results = []
    for i in range(size - 2):
        if nums[i] > 0:
            break  # the smallest of the three is positive, so no later triplet can sum to 0
        if i > 0 and nums[i] == nums[i - 1]:
            continue  # the same first number was already handled

        left = i + 1
        right = size - 1
        while left < right:
            total = nums[i] + nums[left] + nums[right]
            if total < 0:
                left += 1
            elif total > 0:
                right -= 1
            else:
                results.append([nums[i], nums[left], nums[right]])
                left += 1
                right -= 1
                # Skip the values equal to the ones just used, so that the same triplet is not found again.
                while left < right and nums[left] == nums[left - 1]:
                    left += 1
                while left < right and nums[right] == nums[right + 1]:
                    right -= 1

    return results


# ==================================================================================================
# Solution 2 (mine): Try every triplet
# ==================================================================================================
# Idea:
#     Pick the first number at index i, the second from the elements after i, and the third from the elements after the second.
#     Every combination of three positions is tested once.
#     A triplet that sums to 0 is sorted and added to the results only if the same sorted triplet is not there yet.
# Time: O(n^4), where n is the length of nums.
#     The three nested loops test about n^3 / 6 triplets.
#     Each test is not constant work: "nums[(i+1):][(j+1):][k]" builds two new lists of up to n elements just to read one element,
#     so one test costs O(n), which gives O(n^4).
#     In addition, "qualified not in results" compares with every stored triplet, once for each triplet that sums to 0.
#     With n up to 3000, even n^3 is about 2.7 * 10^10 steps, so this solution exceeds the time limit.
# Space: O(n), apart from the result list.
#     Each slice is a temporary list of up to n elements, and only a few exist at the same time.
# Review:
#     Approach: not optimal. Testing every triplet cannot be faster than O(n^3).
#         Sort first: then the third number no longer needs a loop, because two pointers find the pair for each first number in O(n).
#         Sorting also makes duplicates neighbours, so they can be skipped instead of searched for; see Solution 1.
#     Implementation: correct on the examples and on random inputs. Three points make it slower or longer than needed.
#         The slices: "nums[(i+1):]" creates a new list every time it is written, and it is written inside the loops.
#         Loop over index ranges instead: "for j in range(i + 1, size)" and "for k in range(j + 1, size)", then read nums[j] and nums[k].
#         The two "break" tests are not needed: a range over nothing already runs zero times.
#         "qualified not in results" scans a list; a set of tuples answers the same question in constant time.
#     Style: Python names functions in snake_case: three_sum. Put spaces around operators and drop the extra parentheses: nums[i + 1:].
# --------------------------------------------------------------------------------------------------

def threeSum(nums: list[int]) -> list[list[int]]:
    size = len(nums)
    results = []
    for i in range(size):
        first_element = nums[i]
        if i + 2 >= size:
            break
        for j in range(len(nums[(i+1):])):  # the slice is a new list of the elements after i
            second_element = nums[(i+1):][j]
            if j + 1 >= len(nums[(i+1):]):
                break
            for k in range(len(nums[(i+1):][(j+1):])):
                third_element = nums[(i+1):][(j+1):][k]  # two new lists are built here to read one element
                if first_element + second_element + third_element == 0:
                    qualified = [first_element, second_element, third_element]
                    qualified.sort()  # sorted form, so that the same three values always compare equal
                    if qualified not in results:
                        results.append(qualified)

    return results
