# LeetCode: Best Time to Buy and Sell Stock
# Dificuldade: Fácil
# Objetivo: Dado um array de preços diários de um produto, descobrir quando comprar e vender o produto
class Solution:
    def maxProfit(self, prices: list[int]) -> int:
    
        buyDay = prices[0]
        sellDay = 0
        for i in range(1, len(prices)):
            if prices[i] < buyDay:
                buyDay = prices[i]
            elif prices[i] - buyDay > sellDay:
                sellDay = prices[i] - buyDay
        
        return sellDay