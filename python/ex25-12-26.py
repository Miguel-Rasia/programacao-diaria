# Se alguém estiver lendo isso: Feliz Natal!
# LeetCode: Search Insert Position
# Dificuldade: Fácil
# Objetivo: Encontrar o índice de um elemento em uma lista. Caso esse elemento não exista, retornar a posição onde ele se encontraria
class Solution:
    def searchInsert(self, nums: list[int], target: int) -> int:
        j = 0
        for number in nums:
            if number == target:
                return j
            j += 1
        k = 0
        for number in nums:
            if target < number:
                return k
            k += 1
        return k