# LeetCode: Is Subsequence
# Dificuldade: Fácil
# Objetivo: Dada uma string menor e uma maior, descobrir se a menor existe dentro da maior
class Solution:
    def isSubsequence(self, s: str, t: str) -> bool:
        if len(s) > len(t):
            return False
        if len(s) == 0:
            return True

        isSubsequence = 0

        for letter in range(0, len(t)):
            if isSubsequence <= len(s) - 1:
                if s[isSubsequence] == t[letter]:
                    isSubsequence += 1  
        
        return isSubsequence == len(s)