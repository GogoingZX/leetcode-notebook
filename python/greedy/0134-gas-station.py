"""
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

- Idea:
    If the total gas is less than the total cost, no start can work.
    Otherwise a solution exists, and one pass finds it.
    Drive from a candidate start and track the tank.
    If the tank goes negative at station i, then no station between the candidate and i can be the start either,
    because the car reached each of them with a tank of at least zero and still failed.
    So the next candidate is i + 1.

- Complexity:
    - Time: O(n)
    - Space: O(n), for the balance list.
"""

def find_station(
    gas: list[int],
    cost: list[int]
):
    if sum(gas) < sum(cost):
        return -1

    size = len(gas)
    balance = [gas[i] - cost[i] for i in range(size)] # net gain of leaving station i
    tank = 0
    station = 0
    for i in range(size):
        tank += balance[i]
        if tank < 0:
            # The current candidate fails here, so restart from the next station with an empty tank.
            station = i + 1
            tank = 0

    return station
