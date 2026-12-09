"""
- Title: Best Time to Buy and Sell Stock
- Link: https://leetcode.com/problems/best-time-to-buy-and-sell-stock/
- Difficulty: Easy

- Question:
    You are given an array prices where prices[i] is the price of a given stock on the i^th day.

    You want to maximize your profit by choosing a single day to buy one stock
    and choosing a different day in the future to sell that stock.

    Return the maximum profit you can achieve from this transaction. If you cannot achieve any profit, return 0.

    Constraints:
        1 <= prices.length <= 10^5
        0 <= prices[i] <= 10^4

- Example 1:
    Input: prices = [7,1,5,3,6,4]
    Output: 5
    Explanation:
        Buy on day 2 (price = 1) and sell on day 5 (price = 6), profit = 6-1 = 5.
        Note that buying on day 2 and selling on day 1 is not allowed because you must buy before you sell.

- Example 2:
    Input: prices = [7,6,4,3,1]
    Output: 0
    Explanation: In this case, no transactions are done and the max profit = 0.
"""


# ==================================================================================================
# Solution 1: One pass, remember the lowest price so far
# ==================================================================================================
# Idea:
#     Look at each day as the day to sell.
#     The best day to buy for that sale is the day with the lowest price before it, and nothing else about the past matters.
#     So walk through the prices once and keep two numbers: the lowest price seen so far, and the best profit found so far.
#     On each day, either the price is a new lowest price, or selling today at "price - lowest" is a candidate for the best profit.
#     A day with a new lowest price cannot be a profitable day to sell, so the two cases never need to be checked together.
# Time: O(n), where n is the length of prices.
#     The loop visits each price once and does at most two comparisons and one subtraction.
# Space: O(1)
#     Only two integers are stored, whatever the input size.
# --------------------------------------------------------------------------------------------------

def max_profit_one_pass(prices: list[int]) -> int:
    """Return the largest profit from one buy followed by one later sell, or 0 when no profit is possible."""
    lowest = prices[0]
    best = 0
    for price in prices:
        if price < lowest:
            lowest = price  # a cheaper day to buy, for every sale after today
        elif price - lowest > best:
            best = price - lowest  # selling today beats every sale found so far
    return best


# ==================================================================================================
# Solution 2 (mine): For each buy day, search the rest of the array for the highest price
# ==================================================================================================
# Idea:
#     Look at each day as the day to buy, and sell at the highest price of all later days.
#     A day whose price is not lower than the next day's price is skipped:
#     buying one day later costs no more and has every later selling day still available, so such a day is never the best day to buy.
#     Collect the profit of every remaining buy day in a list, starting with 0 for "no transaction", and return the largest.
# Time: O(n^2) in the worst case, where n is the length of prices.
#     For each buy day that is not skipped, "prices[i+1:]" copies up to n elements and max scans them again.
#     When the prices rise every day, no day is skipped, so the work is (n - 1) + (n - 2) + ... + 1, which is O(n^2).
#     With n up to 10^5 that is about 5 * 10^9 element visits, so this solution exceeds the time limit.
#     When the prices never rise, every day is skipped and the solution runs in O(n).
# Space: O(n)
#     remain_prices is a copy of up to n elements, and profit_list holds up to n profits.
# Review:
#     Approach: not optimal. Searching the whole future for every buy day repeats the same scan again and again.
#         Turn the question around: fix the day to sell, and the best day to buy is simply the lowest price before it.
#         That lowest price can be carried along in one variable, so no search is needed; see Solution 1.
#     Implementation: correct on the examples and on random inputs.
#         The skip rule is a sound observation, but it does not help in the worst case, when prices keep rising.
#         "prices[i+1:]" builds a new list for every buy day; this copy inside the loop is what makes the solution quadratic.
#         profit_list is not needed: keep one running maximum instead of a list that is scanned at the end.
#         "if ...: continue / else:" can be one positive test: "if prices[i] < prices[i + 1]:".
#     Style: put spaces around operators: "size - 1", "i + 1". A leading underscore marks a name as internal to a module or class;
#         a local variable needs none, so write profit.
# --------------------------------------------------------------------------------------------------

def max_profit(prices: list[int]) -> int:
    size = len(prices)
    init_profit = 0
    if size <= 1:
        return init_profit

    profit_list = [init_profit]
    for i in range(size-1):
        if prices[i] >= prices[i+1]:
            continue  # buying tomorrow is at least as good as buying today
        else:
            remain_prices = prices[i+1:]  # a new list of up to n elements, built once per buy day
            _profit = max(remain_prices) - prices[i]
            profit_list.append(_profit)

    return max(profit_list)
