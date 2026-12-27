"""
- Title: Longest Consecutive Sequence
- Link: https://leetcode.com/problems/longest-consecutive-sequence/
- Difficulty: Medium

- Question:
    Given an unsorted array of integers nums, return the length of the longest consecutive elements sequence.
    You must write an algorithm that runs in O(n) time.
    Constraints:
        0 <= nums.length <= 10^5
        -10^9 <= nums[i] <= 10^9

- Example 1:
    Input: nums = [100,4,200,1,3,2]
    Output: 4
    Explanation: The longest consecutive elements sequence is [1, 2, 3, 4]. Therefore its length is 4.

- Example 2:
    Input: nums = [0,3,7,2,5,8,4,6,0,1]
    Output: 9

- Example 3:
    Input: nums = [1,0,1,2]
    Output: 3
"""


# ==================================================================================================
# Solution 1: Hash set, count only from the first number of each run
# ==================================================================================================
# Idea:
#     Put all numbers into a set, so that "is x present" is answered in constant time and duplicates disappear.
#     A number starts a run exactly when the number before it (value - 1) is not in the set.
#     Only from such a start, count upwards (value + 1, value + 2, ...) while the next number is in the set.
#     Skipping every number that is not a start is what keeps the work linear: no run is counted from its middle.
# Time: O(n), where n is the length of nums.
#     Building the set is n insertions of constant expected cost.
#     The outer loop visits each distinct number once.
#     The inner while loop runs only from the start of a run and walks that run once,
#     so over the whole loop it visits each distinct number at most once more.
#     That is at most 2n set lookups in the loops, plus n for the start tests.
# Space: O(n)
#     The set holds up to n numbers.
# --------------------------------------------------------------------------------------------------

def longest_consecutive_with_set(nums: list[int]) -> int:
    """Return the length of the longest run of consecutive integers among the values of nums."""
    values = set(nums)
    longest = 0
    for value in values:
        if value - 1 not in values:  # value is the first number of a run
            end = value
            while end + 1 in values:
                end += 1
            longest = max(longest, end - value + 1)
    return longest


# ==================================================================================================
# Solution 2: Sort, then measure each run of neighbours
# ==================================================================================================
# Idea:
#     This is the approach of Solution 3, written so that it is correct.
#     After sorting, the numbers of a consecutive run are neighbours.
#     Walk through the sorted list and compare each number with the one before it. There are three cases:
#     one larger extends the current run, equal is a duplicate that neither extends nor breaks the run, anything else starts a new run.
#     The longest length is updated every time a run grows, so the last run needs no special handling after the loop.
#     An empty list has no run and returns 0.
#     This solution does not meet the O(n) requirement of the problem; it is here to show the sorting idea in a working form.
# Time: O(n log n), where n is the length of nums.
#     sorted costs O(n log n), and the loop that follows is one pass of constant work per element.
# Space: O(n)
#     sorted builds a new list of n elements, so the caller's list is left unchanged.
# --------------------------------------------------------------------------------------------------

def longest_consecutive_by_sorting(nums: list[int]) -> int:
    """Return the length of the longest run of consecutive integers among the values of nums."""
    if not nums:
        return 0

    ordered = sorted(nums)
    longest = 1
    current = 1
    for i in range(1, len(ordered)):
        if ordered[i] == ordered[i - 1] + 1:
            current += 1
            longest = max(longest, current)
        elif ordered[i] != ordered[i - 1]:  # a gap; an equal neighbour is a duplicate and changes nothing
            current = 1
    return longest


# ==================================================================================================
# Solution 3 (mine): Sort, then count neighbours that differ by one (raises an error)
# ==================================================================================================
# Idea:
#     Sort the numbers, walk through neighbours, and add 1 to the current run length when the next number is one larger.
#     When the run breaks, store its length in a list and start again from 1.
#     At the end, return the largest stored length.
#     The function raises an error for every input; see Review.
# Time: O(n log n), where n is the length of nums.
#     nums.sort() costs O(n log n), and the loop is one pass of constant work per element.
#     The problem requires O(n), so sorting is already too slow, whatever the rest of the code does.
# Space: O(n)
#     temp_results can hold up to n run lengths, and list.sort can use a temporary buffer of up to n / 2 elements.
# Review:
#     Approach: not optimal. Sorting costs O(n log n), and the problem asks for O(n).
#         The sorting idea itself is natural and can be made correct; see Solution 2.
#         To reach O(n), stop relying on order: a set answers "is the next number present" directly; see Solution 1.
#     Implementation: wrong, in four places (confirmed by running).
#         Error 1: "temp_results.max()" raises AttributeError for every input, because a list has no max method.
#             Fix: call the built-in function instead: "return max(temp_results)".
#         Error 2: the last run is never stored, because a run's length is appended only when the run breaks.
#             Evidence: with error 1 fixed, example 2 returns 1 instead of 9, and [1,2,3] raises ValueError because the list is empty.
#             Fix: add "temp_results.append(result)" after the loop, before the return.
#         Error 3: a duplicate breaks the run, because "else" treats an equal neighbour like a gap.
#             Evidence: example 3 sorts to [0,1,1,2] and returns 2 instead of 3.
#             Fix: change "else:" to "elif nums[i] != nums[i+1]:", so that an equal neighbour changes nothing.
#         Error 4: an empty list returns 1 once the errors above are fixed, but the answer is 0.
#             Fix: add "if size == 0: return 0" before the sort.
#         Corrected version (the four fixes applied to the code below; run on the examples and on 3000 random inputs):
#             def longest_consecutive(nums: list[int]) -> int:
#                 size = len(nums)
#                 if size == 0:                        # fix 4
#                     return 0
#                 nums.sort()
#                 temp_results = []
#                 result = 1
#                 for i in range(size-1):
#                     if nums[i] + 1 == nums[i+1]:
#                         result += 1
#                     elif nums[i] != nums[i+1]:       # fix 3
#                         temp_results.append(result)
#                         result = 1
#                 temp_results.append(result)          # fix 2
#                 return max(temp_results)             # fix 1
#         A running maximum instead of the list makes errors 1 and 2 impossible; see Solution 2.
#     Style: put spaces around operators: "size - 1", "i + 1". temp_results does not say what it holds; run_lengths does.
# --------------------------------------------------------------------------------------------------

def longest_consecutive(nums: list[int]) -> int:
    size = len(nums)
    nums.sort()
    temp_results = []
    result = 1
    for i in range(size-1):
        if nums[i] + 1 == nums[i+1]:
            result += 1
        else:
            temp_results.append(result)  # reached only when a run breaks, so the last run is never stored
            result = 1
    return temp_results.max()  # AttributeError: a list has no max method
