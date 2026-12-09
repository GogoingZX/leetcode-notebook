"""
- Title: Gas Station
- Link: https://leetcode.com/problems/gas-station/
- Difficulty: Medium

- Question:
    There are n gas stations along a circular route, where the amount of gas at the ith station is gas[i].
    You have a car with an unlimited gas tank and it costs cost[i] of gas to travel from the ith station to its next (i + 1)th station.
    You begin the journey with an empty tank at one of the gas stations.

    Given two integer arrays gas and cost,
    return the starting gas station's index if you can travel around the circuit once in the clockwise direction,
    otherwise return -1.
    If there exists a solution, it is guaranteed to be unique

    Constraints:
        n == gas.length == cost.length
        1 <= n <= 10^5
        0 <= gas[i], cost[i] <= 10^4
        The input is generated such that the answer is unique.

- Example 1:
    Input: gas = [1,2,3,4,5], cost = [3,4,5,1,2]
    Output: 3
    Explanation:
        Start at station 3 (index 3) and fill up with 4 unit of gas. Your tank = 0 + 4 = 4
        Travel to station 4. Your tank = 4 - 1 + 5 = 8
        Travel to station 0. Your tank = 8 - 2 + 1 = 7
        Travel to station 1. Your tank = 7 - 3 + 2 = 6
        Travel to station 2. Your tank = 6 - 4 + 3 = 5
        Travel to station 3. The cost is 5. Your gas is just enough to travel back to station 3.
        Therefore, return 3 as the starting index.

- Example 2:
    Input: gas = [2,3,4], cost = [3,4,3]
    Output: -1
    Explanation:
        You can't start at station 0 or 1, as there is not enough gas to travel to the next station.
        Let's start at station 2 and fill up with 4 unit of gas. Your tank = 0 + 4 = 4
        Travel to station 0. Your tank = 4 - 3 + 2 = 3
        Travel to station 1. Your tank = 3 - 3 + 3 = 3
        You cannot travel back to station 2, as it requires 4 unit of gas but you only have 3.
        Therefore, you can't travel around the circuit once no matter where you start.
"""


# ==================================================================================================
# Solution 1: Greedy in one pass, without the extra list
# ==================================================================================================
# Idea:
#     Same greedy rule as Solution 2, with two changes that save memory and passes.
#     The net gain gas[i] - cost[i] is computed inside the loop, so no list of gains is stored.
#     The total gain is summed in the same loop, so the "is a full circuit possible" check needs no separate pass.
#     A full circuit is possible exactly when the total gain is not negative.
# Time: O(n), where n is the number of stations.
#     One loop visits each station once and does constant work per station.
# Space: O(1)
#     Only four integers are stored: total, tank, station, and gain.
# --------------------------------------------------------------------------------------------------

def find_station_one_pass(gas: list[int], cost: list[int]) -> int:
    """Return the index of the station to start from, or -1 when no full circuit is possible."""
    total = 0  # net gain over the whole circuit
    tank = 0  # net gain since the current candidate start
    station = 0
    for i in range(len(gas)):
        gain = gas[i] - cost[i]
        total += gain
        tank += gain
        if tank < 0:
            # The candidate fails at station i, and so does every station between the candidate and i.
            station = i + 1
            tank = 0

    return station if total >= 0 else -1


# ==================================================================================================
# Solution 2 (mine): Greedy with a list of net gains
# ==================================================================================================
# Idea:
#     If the total gas is less than the total cost, no start can work.
#     Otherwise a solution exists, and one pass finds it.
#     Drive from a candidate start and track the tank.
#     If the tank goes negative at station i, then no station between the candidate and i can be the start either,
#     because the car reached each of them with a tank of at least zero and still failed.
#     So the next candidate is i + 1.
# Time: O(n), where n is the number of stations.
#     sum(gas), sum(cost), the list of net gains, and the loop each visit the n stations once, which is 4n steps.
# Space: O(n)
#     The balance list holds one number per station.
#     Solution 1 removes this list.
# Review:
#     Approach: optimal. The greedy rule is the standard O(n) solution.
#     Implementation: correct.
#         The balance list and the two sum calls are three extra passes; compute the gain and the total inside the loop, see Solution 1.
#     Style: the return type is missing; add "-> int".
# --------------------------------------------------------------------------------------------------

def find_station(
    gas: list[int],
    cost: list[int]
):
    if sum(gas) < sum(cost):
        return -1

    size = len(gas)
    balance = [gas[i] - cost[i] for i in range(size)]  # net gain of leaving station i
    tank = 0
    station = 0
    for i in range(size):
        tank += balance[i]
        if tank < 0:
            # The current candidate fails here, so restart from the next station with an empty tank.
            station = i + 1
            tank = 0

    return station
