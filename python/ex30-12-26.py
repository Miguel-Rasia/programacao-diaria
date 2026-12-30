# LeetCode: Best Time to Buy and Sell Stock 2
# Dificuldade: Média
# Objetivo: Dada uma lista de valores diários, descobrir qual o máximo de lucro possível comprando e vendendo
class Solution:
    def maxProfit(self, prices: list[int]) -> int:

        profit = 0

        for value in range(1, len(prices)):

            if prices[value] > prices[value - 1]:
                profit += prices[value] - prices[value - 1]

        return profit