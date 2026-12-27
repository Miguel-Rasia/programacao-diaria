# LeetCode: Palindrome Number
# Dificuldade: Fácil
# Objetivo: Descobrir se um número é palíndromo
class Solution:
    def isPalindrome(self, x: int) -> bool:
        if x < 0:
            return False

        solution = []

        while x > 0:
            i = x % 10
            solution.append(i)
            x = x // 10

        i = 0
        
        while i < len(solution) / 2:
            if solution[i] != solution[len(solution) - 1 - i]:
                return False
            i += 1

        return True