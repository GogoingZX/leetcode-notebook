"""
- Link: https://leetcode.com/problems/jump-game/
- Difficulty: Medium

- Question:
    You are given an integer array nums.
    You are initially positioned at the array's first index,
    and each element in the array represents your maximum jump length at that position.
    Return true if you can reach the last index, or false otherwise.

- Example 1:
    Input: nums = [2,3,1,1,4]
    Output: true
    Explanation:
        Jump 1 step from index 0 to 1, then 3 steps to the last index.

- Example 2:
    Input: nums = [3,2,1,0,4]
    Output: false
    Explanation:
        You will always arrive at index 3 no matter what. Its maximum jump length is 0, which makes it impossible to reach the last index.

- Idea:
    Treat the jump length as fuel: gas is the number of steps the car can still move forward.
    At each index, refuel to the larger of the current gas and nums[i], then spend 1 to move to the next index.
    If gas is already negative on arrival, the index cannot be reached.

- Complexity:
    - Time: O(n)
    - Space: O(1)
"""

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
        gas -= 1 # the cost of moving to the next index
    return True
