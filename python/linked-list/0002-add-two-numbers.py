"""
- Title: Add Two Numbers
- Link: https://leetcode.com/problems/add-two-numbers/
- Difficulty: Medium

- Question:
    You are given two non-empty linked lists representing two non-negative integers.
    The digits are stored in reverse order, and each of their nodes contains a single digit.
    Add the two numbers and return the sum as a linked list.

    You may assume the two numbers do not contain any leading zero, except the number 0 itself.

    Constraints:
        The number of nodes in each linked list is in the range [1, 100].
        0 <= Node.val <= 9
        It is guaranteed that the list represents a number that does not have leading zeros.

- Example 1:
    Input: l1 = [2,4,3], l2 = [5,6,4]
    Output: [7,0,8]
    Explanation: 342 + 465 = 807.

- Example 2:
    Input: l1 = [0], l2 = [0]
    Output: [0]

- Example 3:
    Input: l1 = [9,9,9,9,9,9,9], l2 = [9,9,9,9]
    Output: [8,9,9,9,0,0,0,1]
"""

class ListNode():
    def __init__(self, x):
        self.val = x
        self.next = None


# ==================================================================================================
# Solution 1: Add digit by digit with a carry
# ==================================================================================================
# Idea:
#     The lists store the lowest digit first, which is the order in which addition by hand works.
#     Walk both lists together, add the two digits and the carry, write the last digit of the sum to a new node,
#     and pass the rest on as the next carry.
#     Keep going while either list has nodes left or a carry remains; the last carry can create one extra node (example 3).
#     A dummy head node removes the special case of creating the first node.
# Time: O(max(m, n)), where m and n are the lengths of the two lists.
#     Each loop iteration moves forward in at least one list or uses up the final carry,
#     so the loop runs at most max(m, n) + 1 times, with constant work per iteration.
# Space: O(max(m, n))
#     The result list has at most max(m, n) + 1 nodes.
#     Apart from the result, only a few variables are stored.
# --------------------------------------------------------------------------------------------------

def add_two_numbers_with_carry(l1: ListNode, l2: ListNode) -> ListNode:
    """Return the sum of two numbers stored as linked lists with the lowest digit first."""
    dummy = ListNode(0)
    tail = dummy
    carry = 0
    while l1 is not None or l2 is not None or carry > 0:
        total = carry
        if l1 is not None:
            total += l1.val
            l1 = l1.next
        if l2 is not None:
            total += l2.val
            l2 = l2.next

        carry, digit = divmod(total, 10)  # total is at most 9 + 9 + 1 = 19, so carry is 0 or 1
        tail.next = ListNode(digit)
        tail = tail.next

    return dummy.next