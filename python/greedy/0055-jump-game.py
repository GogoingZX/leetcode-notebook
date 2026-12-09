"""
- Title: Jump Game
- Link: https://leetcode.com/problems/jump-game/
- Difficulty: Medium

- Question:
    You are given an integer array nums.
    You are initially positioned at the array's first index,
    and each element in the array represents your maximum jump length at that position.
    Return true if you can reach the last index, or false otherwise.

    Constraints:
        1 <= nums.length <= 10^4
        0 <= nums[i] <= 10^5

- Example 1:
    Input: nums = [2,3,1,1,4]
    Output: true
    Explanation: Jump 1 step from index 0 to 1, then 3 steps to the last index.

- Example 2:
    Input: nums = [3,2,1,0,4]
    Output: false
    Explanation:
        You will always arrive at index 3 no matter what.
        Its maximum jump length is 0, which makes it impossible to reach the last index.
"""


# ==================================================================================================
# Solution 1 (mine): Greedy, treat the jump length as fuel
# ==================================================================================================
# Idea:
#     Treat the jump length as fuel: gas is the number of steps the car can still move forward.
#     At each index, refuel to the larger of the current gas and nums[i], then spend 1 to move to the next index.
#     Keeping the larger value is safe, because a longer remaining range can do everything a shorter one can.
#     If gas is already negative on arrival, the index cannot be reached.
# Time: O(n), where n is the length of nums.
#     The loop visits each element once, and each visit does one comparison and one subtraction.
# Space: O(1)
#     The solution stores one integer, whatever the input size.
# Review:
#     Approach: optimal. One greedy pass is the best possible, because every element must be read once.
#     Implementation: correct.
#         The fuel variable is the farthest reachable index in another form.
#         Tracking "farthest = max(farthest, i + nums[i])" and failing when i > farthest states the same rule more directly.
#     Style: gas and supply keep one metaphor throughout, which reads well; a signature with one parameter fits on one line.
# --------------------------------------------------------------------------------------------------

def can_jump(
    nums: list[int]
) -> bool:
    gas = 0
    for supply in nums:
        if gas < 0:
            # The previous step was taken without fuel, so this index is unreachable.
            return False
        elif supply > gas:
            gas = supply
        gas -= 1  # the cost of moving to the next index
    return True
