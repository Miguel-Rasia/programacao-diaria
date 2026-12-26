# LeetCode: Remove Duplicates from Sorted Array 2
# Dificuldade: Média
# Objetivo: Retirar um número repetido que já apareceu mais que 2 vezes numa lista.
class Solution:
    def removeDuplicates(self, nums: list[int]) -> int:
        k = len(nums)
        i = 2

        while i < k:
            if i >= 2 and nums[i - 2] == nums[i - 1] == nums[i]:
                for j in range(i, len(nums) - 1):
                    nums[j] = nums[j + 1]
                k -= 1
            else:
                i += 1
        
        return k