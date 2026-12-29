# LeetCode: Reverse Words in a String
# Dificuldade: Média
# Objetivo: Inverter a ordem das palavras em uma string
class Solution:
    def reverseWords(self, s: str) -> str:
        words = s.split()
        reverseWords = words[::-1]
        reverseWords = ' '.join(reverseWords)
        return reverseWords