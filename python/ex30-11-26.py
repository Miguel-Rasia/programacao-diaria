# LeetCode: Remove Duplicates From Array
# Dificuldade: Fácil
# Objetivo: Dado um array de números, remover os itens duplicados.
class Solution(object):
    def removeDuplicates(self, nums):
        index = 1
        for i in range(1, len(nums)):
            if nums[i] != nums[i-1]:
                nums[index] = nums[i]
                index += 1
        
        return index