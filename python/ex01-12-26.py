# LeetCode: Majority Element
# Dificuldade: Fácil
# Objetivo: Encontrar o elemento que representa a maioria em uma lista
class Solution:
    def majorityElement(self, nums: list[int]) -> int:
        occurrences = {}

        for num in nums:
            occurrences[num] = occurrences.get(num, 0) + 1

            if occurrences[num] > len(nums) / 2:
                return num