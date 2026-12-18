# LeetCode: Lenght of Last Word
# Dificuldade: Fácil
# Objetivo: Descobrir quantas letras possui a última palavra, desconsiderando espaços
class Solution:
    def lengthOfLastWord(self, s: str) -> int:
        count = 0
        for letter in range(0, len(s)):
            if letter+1 < len(s) and s[letter] == ' ' and s[letter + 1] != ' ':
                count = 0
            elif s[letter] != ' ':
                count += 1
    
        return count